-- =============================================
-- COMPLETE LOCAL TO REMOTE DATABASE MIGRATION
-- =============================================
-- This script will completely replace your remote database
-- with your local database structure and data
-- 
-- ⚠️  WARNING: This will DELETE ALL existing data in your remote database!
-- ⚠️  Make sure to backup your remote database first if needed
-- =============================================

-- =============================================
-- STEP 1: Clean slate - Drop all existing tables
-- =============================================
DROP TABLE IF EXISTS user_bookmarks CASCADE;
DROP TABLE IF EXISTS user_likes CASCADE;
DROP TABLE IF EXISTS articles CASCADE;

-- Drop all functions and triggers
DROP FUNCTION IF EXISTS update_updated_at_column() CASCADE;
DROP FUNCTION IF EXISTS update_article_likes_count() CASCADE;
DROP FUNCTION IF EXISTS update_article_bookmarks_count() CASCADE;

-- =============================================
-- STEP 2: Create the unified articles table
-- =============================================
CREATE TABLE articles (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    content TEXT,
    source_url TEXT,
    source TEXT, -- RSS feed source name
    published_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    tags TEXT[] DEFAULT '{}',
    -- Additional fields for enhanced functionality
    author TEXT,
    category TEXT DEFAULT 'cybersecurity',
    read_time INTEGER DEFAULT 5,
    likes_count INTEGER DEFAULT 0,
    bookmarks_count INTEGER DEFAULT 0
);

-- =============================================
-- STEP 3: Create user interaction tables
-- =============================================
-- Create user_likes table for tracking user likes
CREATE TABLE user_likes (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    article_id INTEGER NOT NULL REFERENCES articles(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, article_id)
);

-- Create user_bookmarks table for tracking user bookmarks
CREATE TABLE user_bookmarks (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL,
    article_id INTEGER NOT NULL REFERENCES articles(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(user_id, article_id)
);

-- =============================================
-- STEP 4: Create indexes for better performance
-- =============================================
CREATE INDEX idx_articles_published_at ON articles(published_at DESC);
CREATE INDEX idx_articles_created_at ON articles(created_at DESC);
CREATE INDEX idx_articles_tags ON articles USING GIN(tags);
CREATE INDEX idx_articles_category ON articles(category);
CREATE INDEX idx_articles_source ON articles(source);
CREATE INDEX idx_user_likes_user_id ON user_likes(user_id);
CREATE INDEX idx_user_likes_article_id ON user_likes(article_id);
CREATE INDEX idx_user_bookmarks_user_id ON user_bookmarks(user_id);
CREATE INDEX idx_user_bookmarks_article_id ON user_bookmarks(article_id);

-- =============================================
-- STEP 5: Create functions for automatic updates
-- =============================================
-- Create function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create function to update likes_count
CREATE OR REPLACE FUNCTION update_article_likes_count()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        UPDATE articles SET likes_count = likes_count + 1 WHERE id = NEW.article_id;
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        UPDATE articles SET likes_count = likes_count - 1 WHERE id = OLD.article_id;
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$ language 'plpgsql';

-- Create function to update bookmarks_count
CREATE OR REPLACE FUNCTION update_article_bookmarks_count()
RETURNS TRIGGER AS $$
BEGIN
    IF TG_OP = 'INSERT' THEN
        UPDATE articles SET bookmarks_count = bookmarks_count + 1 WHERE id = NEW.article_id;
        RETURN NEW;
    ELSIF TG_OP = 'DELETE' THEN
        UPDATE articles SET bookmarks_count = bookmarks_count - 1 WHERE id = NEW.article_id;
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$ language 'plpgsql';

-- =============================================
-- STEP 6: Create triggers for automatic updates
-- =============================================
-- Create trigger to automatically update updated_at
CREATE TRIGGER update_articles_updated_at 
    BEFORE UPDATE ON articles 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

-- Create triggers for automatic count updates
CREATE TRIGGER update_article_likes_count_trigger
    AFTER INSERT OR DELETE ON user_likes
    FOR EACH ROW
    EXECUTE FUNCTION update_article_likes_count();

CREATE TRIGGER update_article_bookmarks_count_trigger
    AFTER INSERT OR DELETE ON user_bookmarks
    FOR EACH ROW
    EXECUTE FUNCTION update_article_bookmarks_count();

-- =============================================
-- STEP 7: Enable Row Level Security (RLS) for Supabase
-- =============================================
-- Enable RLS on all tables
ALTER TABLE articles ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_likes ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_bookmarks ENABLE ROW LEVEL SECURITY;

-- Create policies for articles table (public read access)
CREATE POLICY "Articles are viewable by everyone" ON articles
    FOR SELECT USING (true);

-- Create policies for user_likes table (users can only see their own likes)
CREATE POLICY "Users can view their own likes" ON user_likes
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own likes" ON user_likes
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own likes" ON user_likes
    FOR DELETE USING (auth.uid() = user_id);

-- Create policies for user_bookmarks table (users can only see their own bookmarks)
CREATE POLICY "Users can view their own bookmarks" ON user_bookmarks
    FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own bookmarks" ON user_bookmarks
    FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can delete their own bookmarks" ON user_bookmarks
    FOR DELETE USING (auth.uid() = user_id);

-- =============================================
-- STEP 8: Insert sample data (replace with your actual local data)
-- =============================================
-- Insert sample articles (replace these with your actual local data)
INSERT INTO articles (title, content, source_url, source, published_at, author, category, tags, read_time) VALUES
('Sample Cybersecurity Article 1', 'This is a sample article about cybersecurity trends and best practices. It covers various aspects of information security including network security, application security, and data protection strategies.', 'https://example.com/article1', 'Sample Source', '2024-01-15T10:00:00Z', 'Security Expert', 'cybersecurity', ARRAY['security', 'cybersecurity', 'best-practices'], 3),
('Sample Cybersecurity Article 2', 'Another sample article discussing the latest threats and vulnerabilities in the cybersecurity landscape. This article provides insights into emerging attack vectors and defensive strategies.', 'https://example.com/article2', 'Sample Source', '2024-01-16T14:30:00Z', 'Threat Analyst', 'cybersecurity', ARRAY['threats', 'vulnerabilities', 'defense'], 4),
('Sample Cybersecurity Article 3', 'A comprehensive guide to implementing security measures in modern applications. This article covers everything from secure coding practices to deployment security.', 'https://example.com/article3', 'Sample Source', '2024-01-17T09:15:00Z', 'Security Developer', 'cybersecurity', ARRAY['secure-coding', 'deployment', 'applications'], 5);

-- =============================================
-- STEP 9: Verification queries
-- =============================================
-- Check if tables exist
SELECT 
    'Tables Created' as status,
    table_name 
FROM information_schema.tables 
WHERE table_schema = 'public' 
AND table_name IN ('articles', 'user_likes', 'user_bookmarks')
ORDER BY table_name;

-- Check articles table structure
SELECT 
    'Articles Table Structure' as info,
    column_name, 
    data_type, 
    is_nullable, 
    column_default
FROM information_schema.columns 
WHERE table_name = 'articles' 
AND table_schema = 'public'
ORDER BY ordinal_position;

-- Check if indexes exist
SELECT 
    'Indexes Created' as status,
    indexname, 
    tablename 
FROM pg_indexes 
WHERE schemaname = 'public' 
AND tablename IN ('articles', 'user_likes', 'user_bookmarks');

-- Check if triggers exist
SELECT 
    'Triggers Created' as status,
    trigger_name, 
    event_object_table, 
    action_timing, 
    event_manipulation
FROM information_schema.triggers 
WHERE trigger_schema = 'public';

-- Check if RLS is enabled
SELECT 
    'RLS Status' as info,
    schemaname, 
    tablename, 
    rowsecurity as rls_enabled
FROM pg_tables 
WHERE schemaname = 'public' 
AND tablename IN ('articles', 'user_likes', 'user_bookmarks');

-- Check sample data
SELECT 
    'Sample Data' as info,
    id, 
    title, 
    source_url, 
    created_at 
FROM articles 
ORDER BY created_at DESC 
LIMIT 5;

-- =============================================
-- STEP 10: Final verification
-- =============================================
-- Test insert to verify everything works
INSERT INTO articles (title, content, source_url, source, published_at, author, category)
VALUES (
    'Migration Test Article',
    'This article was inserted to verify the migration worked correctly',
    'https://example.com/migration-test',
    'Migration Test',
    NOW(),
    'Migration Script',
    'cybersecurity'
);

-- Verify the test insert worked
SELECT 
    'Migration Test' as status,
    id, 
    title, 
    source_url, 
    created_at 
FROM articles 
WHERE title = 'Migration Test Article';

-- Clean up test article
DELETE FROM articles 
WHERE title = 'Migration Test Article';

-- Final count
SELECT 
    'Final Article Count' as info,
    COUNT(*) as total_articles
FROM articles;

-- =============================================
-- MIGRATION COMPLETE!
-- =============================================
-- Your remote database now has:
-- ✅ Complete table structure matching your local setup
-- ✅ All indexes for optimal performance
-- ✅ All functions and triggers for automatic updates
-- ✅ Proper RLS policies for Supabase security
-- ✅ Sample data to verify everything works
-- 
-- Next steps:
-- 1. Test your n8n workflow - it should now work!
-- 2. Replace the sample data with your actual local data if needed
-- 3. Verify your iOS app can connect and fetch articles
-- =============================================

