#!/bin/bash

# Quick Schema Modifier for CyberCoffee
# Allows you to quickly modify your database schema without creating full migrations

set -e

# Colors for output
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

show_menu() {
    echo "CyberCoffee Quick Schema Modifier"
    echo "================================="
    echo ""
    echo "Choose an option:"
    echo "1) Add new column to articles table"
    echo "2) Create new table"
    echo "3) Modify existing data"
    echo "4) Add new article category"
    echo "5) Add new tags to articles"
    echo "6) View current schema"
    echo "7) Reset database with new schema"
    echo "8) Exit"
    echo ""
    read -p "Enter your choice (1-8): " choice
}

add_column() {
    echo ""
    read -p "Enter column name: " column_name
    read -p "Enter column type (e.g., TEXT, INTEGER, BOOLEAN): " column_type
    read -p "Enter default value (or press Enter for NULL): " default_value
    read -p "Enter column description: " description
    
    if [ -z "$default_value" ]; then
        default_clause=""
    else
        default_clause="DEFAULT '$default_value'"
    fi
    
    echo ""
    echo "SQL to execute:"
    echo "ALTER TABLE articles ADD COLUMN IF NOT EXISTS $column_name $column_type $default_clause;"
    echo "COMMENT ON COLUMN articles.$column_name IS '$description';"
    echo ""
    
    read -p "Execute this SQL? (y/N): " confirm
    if [[ $confirm =~ ^[Yy]$ ]]; then
        print_status "Adding column $column_name..."
        
        # Create temporary migration
        migration_file="supabase/migrations/$(date +%Y%m%d%H%M%S)_add_${column_name}_column.sql"
        
        cat > "$migration_file" << EOF
-- Add $column_name column to articles table
ALTER TABLE articles ADD COLUMN IF NOT EXISTS $column_name $column_type $default_clause;
COMMENT ON COLUMN articles.$column_name IS '$description';
EOF
        
        print_success "Migration file created: $migration_file"
        print_status "Run './supabase/db-manager.sh migrate' to apply changes"
    fi
}

create_table() {
    echo ""
    read -p "Enter table name: " table_name
    read -p "Enter table description: " description
    
    echo ""
    echo "Available column types:"
    echo "1) Basic (id, name, description, timestamps)"
    echo "2) With foreign key to articles"
    echo "3) Custom structure"
    echo ""
    read -p "Choose structure (1-3): " structure_choice
    
    case $structure_choice in
        1)
            create_basic_table "$table_name" "$description"
            ;;
        2)
            create_related_table "$table_name" "$description"
            ;;
        3)
            create_custom_table "$table_name" "$description"
            ;;
        *)
            echo "Invalid choice"
            return
            ;;
    esac
}

create_basic_table() {
    local table_name="$1"
    local description="$2"
    
    migration_file="supabase/migrations/$(date +%Y%m%d%H%M%S)_create_${table_name}_table.sql"
    
    cat > "$migration_file" << EOF
-- Create $table_name table
CREATE TABLE IF NOT EXISTS $table_name (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comments
COMMENT ON TABLE $table_name IS '$description';
COMMENT ON COLUMN $table_name.id IS 'Unique identifier';
COMMENT ON COLUMN $table_name.name IS 'Name of the item';
COMMENT ON COLUMN $table_name.description IS 'Optional description';
COMMENT ON COLUMN $table_name.created_at IS 'Creation timestamp';
COMMENT ON COLUMN $table_name.updated_at IS 'Last update timestamp';

-- Create indexes
CREATE INDEX IF NOT EXISTS idx_${table_name}_name ON $table_name(name);
CREATE INDEX IF NOT EXISTS idx_${table_name}_created_at ON $table_name(created_at DESC);
EOF
    
    print_success "Basic table migration created: $migration_file"
}

create_related_table() {
    local table_name="$1"
    local description="$2"
    
    migration_file="supabase/migrations/$(date +%Y%m%d%H%M%S)_create_${table_name}_table.sql"
    
    cat > "$migration_file" << EOF
-- Create $table_name table with article reference
CREATE TABLE IF NOT EXISTS $table_name (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    article_id UUID NOT NULL REFERENCES articles(id) ON DELETE CASCADE,
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comments
COMMENT ON TABLE $table_name IS '$description';
COMMENT ON COLUMN $table_name.id IS 'Unique identifier';
COMMENT ON COLUMN $table_name.article_id IS 'Reference to article';
COMMENT ON COLUMN $table_name.content IS 'Content of the item';
COMMENT ON COLUMN $table_name.created_at IS 'Creation timestamp';
COMMENT ON COLUMN $table_name.updated_at IS 'Last update timestamp';

-- Create indexes
CREATE INDEX IF NOT EXISTS idx_${table_name}_article_id ON $table_name(article_id);
CREATE INDEX IF NOT EXISTS idx_${table_name}_created_at ON $table_name(created_at DESC);
EOF
    
    print_success "Related table migration created: $migration_file"
}

create_custom_table() {
    local table_name="$1"
    local description="$2"
    
    echo ""
    echo "Enter column definitions (one per line, format: name:type:nullable:default)"
    echo "Example: title:TEXT:false:''"
    echo "Example: count:INTEGER:true:0"
    echo "Press Enter twice when done"
    echo ""
    
    columns=()
    while true; do
        read -p "Column (or Enter to finish): " column_input
        if [ -z "$column_input" ]; then
            break
        fi
        columns+=("$column_input")
    done
    
    migration_file="supabase/migrations/$(date +%Y%m%d%H%M%S)_create_${table_name}_table.sql"
    
    cat > "$migration_file" << EOF
-- Create $table_name table
CREATE TABLE IF NOT EXISTS $table_name (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
EOF
    
    for column in "${columns[@]}"; do
        IFS=':' read -r name type nullable default_value <<< "$column"
        if [ "$nullable" = "false" ]; then
            nullable_clause="NOT NULL"
        else
            nullable_clause=""
        fi
        
        if [ -n "$default_value" ]; then
            default_clause="DEFAULT '$default_value'"
        else
            default_clause=""
        fi
        
        echo "    $name $type $nullable_clause $default_clause," >> "$migration_file"
    done
    
    cat >> "$migration_file" << EOF
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comments
COMMENT ON TABLE $table_name IS '$description';
EOF
    
    print_success "Custom table migration created: $migration_file"
}

add_category() {
    echo ""
    read -p "Enter new category name: " category_name
    read -p "Enter category description: " description
    
    migration_file="supabase/migrations/$(date +%Y%m%d%H%M%S)_add_${category_name}_category.sql"
    
    cat > "$migration_file" << EOF
-- Add new category: $category_name
-- Update existing articles or add new ones with this category

-- Example: Update existing articles to use new category
-- UPDATE articles SET category = '$category_name' WHERE category = 'Old Category';

-- Example: Insert sample article with new category
-- INSERT INTO articles (title, content, image_url, author, category, tags, read_time, likes_count, bookmarks_count) VALUES
-- (
--     'Sample $category_name Article',
--     'This is a sample article for the $category_name category.',
--     'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=800&h=600&fit=crop',
--     'System',
--     '$category_name',
--     ARRAY['$category_name', 'sample'],
--     5,
--     0,
--     0
-- );
EOF
    
    print_success "Category migration created: $migration_file"
    print_status "Edit the file to add your specific logic"
}

add_tags() {
    echo ""
    read -p "Enter new tag name: " tag_name
    read -p "Enter tag description: " description
    
    migration_file="supabase/migrations/$(date +%Y%m%d%H%M%S)_add_${tag_name}_tag.sql"
    
    cat > "$migration_file" << EOF
-- Add new tag: $tag_name
-- Add this tag to existing articles or create new ones

-- Example: Add tag to existing articles
-- UPDATE articles SET tags = array_append(tags, '$tag_name') WHERE category = 'Specific Category';

-- Example: Add tag to articles with specific content
-- UPDATE articles SET tags = array_append(tags, '$tag_name') WHERE content ILIKE '%keyword%';

-- Example: Create new article with the tag
-- INSERT INTO articles (title, content, image_url, author, category, tags, read_time, likes_count, bookmarks_count) VALUES
-- (
--     'Article with $tag_name Tag',
--     'This article demonstrates the new $tag_name tag.',
--     'https://images.unsplash.com/photo-1550751827-4bd374c3f58b?w=800&h=600&fit=crop',
--     'System',
--     'General',
--     ARRAY['$tag_name', 'example'],
--     5,
--     0,
--     0
-- );
EOF
    
    print_success "Tag migration created: $migration_file"
    print_status "Edit the file to add your specific logic"
}

view_schema() {
    echo ""
    print_status "Current database schema:"
    echo "=============================="
    
    if command -v supabase &> /dev/null; then
        supabase db diff --schema public
    else
        echo "Supabase CLI not found. Install with: brew install supabase/tap/supabase"
    fi
}

reset_database() {
    echo ""
    print_warning "This will destroy ALL data and recreate the database!"
    read -p "Are you sure? (y/N): " confirm
    if [[ $confirm =~ ^[Yy]$ ]]; then
        print_status "Resetting database..."
        ./supabase/db-manager.sh reset --seed
        print_success "Database reset complete!"
    fi
}

main() {
    while true; do
        show_menu
        
        case $choice in
            1)
                add_column
                ;;
            2)
                create_table
                ;;
            3)
                print_status "Use the migration templates in supabase/migration-templates/"
                print_status "Copy and modify the modify_data.sql template"
                ;;
            4)
                add_category
                ;;
            5)
                add_tags
                ;;
            6)
                view_schema
                ;;
            7)
                reset_database
                ;;
            8)
                echo "Goodbye!"
                exit 0
                ;;
            *)
                echo "Invalid choice. Please try again."
                ;;
        esac
        
        echo ""
        read -p "Press Enter to continue..."
        echo ""
    done
}

main
