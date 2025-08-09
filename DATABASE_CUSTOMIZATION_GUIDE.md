# Database Customization Guide for CyberCoffee

This guide shows you how to easily modify your database schema to fit exactly how you want it, all through the CLI without touching the app code.

## 🚀 Quick Start - Modify Your Database

### 1. Use the Interactive Schema Modifier
```bash
# Run the interactive schema modifier
./supabase/quick-schema-modifier.sh

# This gives you a menu to:
# - Add new columns to articles
# - Create new tables
# - Add new categories
# - Add new tags
# - View current schema
# - Reset database
```

### 2. Use the Database Manager
```bash
# Start/stop Supabase
./supabase/db-manager.sh start
./supabase/db-manager.sh stop

# Create new migrations
./supabase/db-manager.sh new-migration add_new_feature

# Apply changes
./supabase/db-manager.sh migrate

# Reset database
./supabase/db-manager.sh reset --seed
```

## 🎯 Common Customizations

### Add New Article Properties
```bash
# Example: Add a summary column
./supabase/quick-schema-modifier.sh
# Choose option 1: Add new column
# Column name: summary
# Type: TEXT
# Default: (leave empty)
# Description: Brief summary of the article
```

### Create New Tables
```bash
# Example: Create a comments table
./supabase/quick-schema-modifier.sh
# Choose option 2: Create new table
# Table name: comments
# Description: User comments on articles
# Choose structure 2: With foreign key to articles
```

### Add New Categories
```bash
# Example: Add "IoT Security" category
./supabase/quick-schema-modifier.sh
# Choose option 4: Add new article category
# Category name: IoT Security
# Description: Internet of Things security articles
```

## 🔧 Advanced Customizations

### 1. Custom Migration Files
Create your own migration files in `supabase/migrations/`:

```sql
-- Example: Add multiple columns at once
ALTER TABLE articles 
ADD COLUMN IF NOT EXISTS summary TEXT,
ADD COLUMN IF NOT EXISTS difficulty_level TEXT DEFAULT 'Beginner',
ADD COLUMN IF NOT EXISTS estimated_cost DECIMAL(10,2);

-- Add comments
COMMENT ON COLUMN articles.summary IS 'Brief article summary';
COMMENT ON COLUMN articles.difficulty_level IS 'Beginner, Intermediate, Advanced';
COMMENT ON COLUMN articles.estimated_cost IS 'Estimated cost to implement solutions';
```

### 2. Data Modifications
Use the templates in `supabase/migration-templates/`:

```sql
-- Example: Update existing articles
UPDATE articles 
SET category = 'Advanced Security' 
WHERE category = 'AI & ML' AND read_time > 15;

-- Example: Add tags to specific articles
UPDATE articles 
SET tags = array_append(tags, 'advanced') 
WHERE read_time > 15;
```

### 3. Complex Table Structures
Create sophisticated table relationships:

```sql
-- Example: Create a tags table with metadata
CREATE TABLE IF NOT EXISTS tags (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL UNIQUE,
    description TEXT,
    color TEXT DEFAULT '#3B82F6',
    usage_count INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create a junction table for many-to-many relationships
CREATE TABLE IF NOT EXISTS article_tags (
    article_id UUID NOT NULL REFERENCES articles(id) ON DELETE CASCADE,
    tag_id UUID NOT NULL REFERENCES tags(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    PRIMARY KEY (article_id, tag_id)
);
```

## 📊 Schema Evolution Examples

### Phase 1: Basic Articles
```sql
-- Initial schema (already exists)
CREATE TABLE articles (
    id UUID PRIMARY KEY,
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    -- ... basic fields
);
```

### Phase 2: Enhanced Articles
```sql
-- Add new features
ALTER TABLE articles 
ADD COLUMN summary TEXT,
ADD COLUMN difficulty_level TEXT DEFAULT 'Beginner',
ADD COLUMN estimated_cost DECIMAL(10,2);
```

### Phase 3: Advanced Features
```sql
-- Add user interactions
CREATE TABLE user_progress (
    user_id UUID NOT NULL,
    article_id UUID NOT NULL REFERENCES articles(id),
    completed_at TIMESTAMP WITH TIME ZONE,
    quiz_score INTEGER,
    PRIMARY KEY (user_id, article_id)
);
```

## 🎨 Customize for Your Use Case

### For Educational Content
```sql
-- Add learning path support
ALTER TABLE articles 
ADD COLUMN learning_path TEXT,
ADD COLUMN prerequisites TEXT[],
ADD COLUMN learning_objectives TEXT[];

-- Create learning paths table
CREATE TABLE learning_paths (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    description TEXT,
    difficulty_level TEXT,
    estimated_duration INTEGER, -- in hours
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

### For Professional Development
```sql
-- Add certification support
ALTER TABLE articles 
ADD COLUMN certification_related BOOLEAN DEFAULT FALSE,
ADD COLUMN certification_name TEXT,
ADD COLUMN cpe_credits INTEGER;

-- Create certifications table
CREATE TABLE certifications (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    provider TEXT NOT NULL,
    description TEXT,
    cpe_credits INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

### For Research and Analysis
```sql
-- Add research metadata
ALTER TABLE articles 
ADD COLUMN research_methodology TEXT,
ADD COLUMN data_sources TEXT[],
ADD COLUMN limitations TEXT,
ADD COLUMN future_work TEXT;

-- Create research categories
CREATE TABLE research_categories (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    description TEXT,
    parent_id UUID REFERENCES research_categories(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);
```

## 🔄 Workflow for Making Changes

### 1. Plan Your Changes
```bash
# View current schema
./supabase/quick-schema-modifier.sh
# Choose option 6: View current schema
```

### 2. Create Migration
```bash
# Create new migration
./supabase/db-manager.sh new-migration add_new_feature
```

### 3. Edit Migration File
Edit the created file in `supabase/migrations/` with your SQL changes.

### 4. Test Changes
```bash
# Apply migrations
./supabase/db-manager.sh migrate

# Test your app
# If something goes wrong, reset and try again
./supabase/db-manager.sh reset --seed
```

### 5. Deploy Changes
```bash
# For remote projects
supabase db push --db-url "your-remote-url"
```

## 🚨 Best Practices

### 1. Always Backup Before Major Changes
```bash
./supabase/db-manager.sh backup
```

### 2. Test Changes Locally First
```bash
# Use local environment for testing
./supabase/db-manager.sh start
./supabase/db-manager.sh migrate
# Test your app
./supabase/db-manager.sh stop
```

### 3. Use Descriptive Migration Names
```bash
# Good names
supabase migration new add_user_authentication
supabase migration new enhance_article_metadata
supabase migration new create_learning_paths

# Bad names
supabase migration new fix
supabase migration new update
```

### 4. Document Your Changes
```sql
-- Always add comments to new columns
COMMENT ON COLUMN articles.new_feature IS 'Description of what this stores';

-- Document table purposes
COMMENT ON TABLE new_table IS 'Purpose and usage of this table';
```

## 🎯 Quick Reference Commands

```bash
# Start development
./supabase/db-manager.sh start

# Make schema changes
./supabase/quick-schema-modifier.sh

# Apply changes
./supabase/db-manager.sh migrate

# View changes
./supabase/db-manager.sh diff

# Reset if needed
./supabase/db-manager.sh reset --seed

# Stop development
./supabase/db-manager.sh stop
```

## 🌟 Pro Tips

1. **Use the interactive tools** - They're faster than writing SQL from scratch
2. **Test incrementally** - Make small changes and test often
3. **Keep migrations atomic** - Each migration should do one logical thing
4. **Use meaningful defaults** - Set sensible default values for new columns
5. **Plan for growth** - Design your schema to handle future requirements

Now you have complete control over your database schema! You can mold it exactly how you want it without touching any app code. 🎉
