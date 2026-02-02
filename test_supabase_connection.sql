-- Test Supabase Connection and Database Structure
-- Run this in your Supabase SQL Editor to verify everything is working

-- 1. Check if tables exist
SELECT 
    table_name,
    table_type
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_name IN ('articles', 'user_likes', 'user_bookmarks')
ORDER BY table_name;

-- 2. Check articles table structure
SELECT 
    column_name, 
    data_type, 
    is_nullable, 
    column_default
FROM information_schema.columns 
WHERE table_name = 'articles' 
AND table_schema = 'public'
ORDER BY ordinal_position;

-- 3. Check if RLS is enabled
SELECT 
    schemaname, 
    tablename, 
    rowsecurity as rls_enabled
FROM pg_tables 
WHERE schemaname = 'public' 
AND tablename IN ('articles', 'user_likes', 'user_bookmarks');

-- 4. Check existing policies
SELECT 
    schemaname,
    tablename,
    policyname,
    permissive,
    roles,
    cmd,
    qual
FROM pg_policies 
WHERE schemaname = 'public'
AND tablename = 'articles';

-- 5. Test inserting a sample article (this will help verify permissions)
INSERT INTO articles (title, content, source_url, source, published_at, author, category)
VALUES (
    'Test Article from n8n Debug',
    'This is a test article to verify database connection',
    'https://example.com/test-article',
    'Test Source',
    NOW(),
    'Test Author',
    'cybersecurity'
);

-- 6. Check if the test article was inserted
SELECT id, title, source_url, created_at 
FROM articles 
WHERE title = 'Test Article from n8n Debug'
ORDER BY created_at DESC;

-- 7. Clean up test article
DELETE FROM articles 
WHERE title = 'Test Article from n8n Debug';

