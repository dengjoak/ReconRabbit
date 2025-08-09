-- Template: Add Column to Table
-- Usage: Copy this template and modify for your specific needs

-- Add a new column to the articles table
ALTER TABLE articles 
ADD COLUMN IF NOT EXISTS new_column_name TEXT;

-- Add a comment to document the column
COMMENT ON COLUMN articles.new_column_name IS 'Description of what this column stores';

-- Example: Add a summary column
-- ALTER TABLE articles ADD COLUMN IF NOT EXISTS summary TEXT;
-- COMMENT ON COLUMN articles.summary IS 'Brief summary of the article content';

-- Example: Add a featured flag
-- ALTER TABLE articles ADD COLUMN IF NOT EXISTS is_featured BOOLEAN DEFAULT FALSE;
-- COMMENT ON COLUMN articles.is_featured IS 'Whether this article should be featured prominently';

-- Example: Add a view count
-- ALTER TABLE articles ADD COLUMN IF NOT EXISTS view_count INTEGER DEFAULT 0;
-- COMMENT ON COLUMN articles.view_count IS 'Number of times this article has been viewed';
