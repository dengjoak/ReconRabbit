-- Template: Create New Table
-- Usage: Copy this template and modify for your specific needs

-- Create a new table
CREATE TABLE IF NOT EXISTS table_name (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name TEXT NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Add comments to document the table
COMMENT ON TABLE table_name IS 'Description of what this table stores';
COMMENT ON COLUMN table_name.id IS 'Unique identifier for the record';
COMMENT ON COLUMN table_name.name IS 'Name of the item';
COMMENT ON COLUMN table_name.description IS 'Optional description';
COMMENT ON COLUMN table_name.created_at IS 'When the record was created';
COMMENT ON COLUMN table_name.updated_at IS 'When the record was last updated';

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_table_name_name ON table_name(name);
CREATE INDEX IF NOT EXISTS idx_table_name_created_at ON table_name(created_at DESC);

-- Example: Create a categories table
-- CREATE TABLE IF NOT EXISTS categories (
--     id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
--     name TEXT NOT NULL UNIQUE,
--     description TEXT,
--     color TEXT DEFAULT '#3B82F6',
--     created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
--     updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
-- );

-- Example: Create a comments table
-- CREATE TABLE IF NOT EXISTS comments (
--     id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
--     article_id UUID NOT NULL REFERENCES articles(id) ON DELETE CASCADE,
--     user_id UUID NOT NULL,
--     content TEXT NOT NULL,
--     created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
--     updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
-- );
