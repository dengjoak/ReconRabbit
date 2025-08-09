-- Template: Modify Existing Data
-- Usage: Copy this template and modify for your specific needs

-- Update existing records
UPDATE articles 
SET category = 'New Category Name'
WHERE category = 'Old Category Name';

-- Update multiple columns at once
UPDATE articles 
SET 
    read_time = read_time + 2,
    updated_at = NOW()
WHERE category = 'AI & ML';

-- Update with conditional logic
UPDATE articles 
SET likes_count = CASE 
    WHEN likes_count < 10 THEN likes_count * 2
    WHEN likes_count < 50 THEN likes_count + 10
    ELSE likes_count + 5
END
WHERE published_date > NOW() - INTERVAL '30 days';

-- Example: Update article categories to be more specific
-- UPDATE articles 
-- SET category = 'Machine Learning'
-- WHERE category = 'AI & ML' AND tags @> ARRAY['machine-learning'];

-- Example: Update read times based on content length
-- UPDATE articles 
-- SET read_time = GREATEST(1, LENGTH(content) / 200)
-- WHERE read_time IS NULL OR read_time = 0;

-- Example: Update tags to be more consistent
-- UPDATE articles 
-- SET tags = ARRAY_REPLACE(tags, 'ai', 'artificial-intelligence')
-- WHERE 'ai' = ANY(tags);

-- Example: Set default values for missing data
-- UPDATE articles 
-- SET likes_count = 0
-- WHERE likes_count IS NULL;

-- Example: Archive old articles
-- UPDATE articles 
-- SET category = 'Archived'
-- WHERE published_date < NOW() - INTERVAL '1 year';
