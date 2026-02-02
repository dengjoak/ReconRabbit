-- ========================================
-- REMOTE SUPABASE DATABASE SETUP
-- ========================================
-- This script sets up the correct database schema in your remote Supabase database
-- to match the local database structure

-- First, let's check what we have and clean up
-- Drop existing tables if they exist
DROP TABLE IF EXISTS user_bookmarks CASCADE;
DROP TABLE IF EXISTS user_likes CASCADE;
DROP TABLE IF EXISTS articles CASCADE;

-- Create the unified articles table with the correct schema
CREATE TABLE articles (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    content TEXT,
    source_url TEXT, -- This is the correct field name for URLs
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

-- Create indexes for better performance
CREATE INDEX idx_articles_published_at ON articles(published_at DESC);
CREATE INDEX idx_articles_created_at ON articles(created_at DESC);
CREATE INDEX idx_articles_tags ON articles USING GIN(tags);
CREATE INDEX idx_articles_category ON articles(category);
CREATE INDEX idx_articles_source ON articles(source);
CREATE INDEX idx_articles_source_url ON articles(source_url);
CREATE INDEX idx_user_likes_user_id ON user_likes(user_id);
CREATE INDEX idx_user_likes_article_id ON user_likes(article_id);
CREATE INDEX idx_user_bookmarks_user_id ON user_bookmarks(user_id);
CREATE INDEX idx_user_bookmarks_article_id ON user_bookmarks(article_id);

-- Create function to update updated_at timestamp
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- Create trigger to automatically update updated_at
CREATE TRIGGER update_articles_updated_at 
    BEFORE UPDATE ON articles 
    FOR EACH ROW 
    EXECUTE FUNCTION update_updated_at_column();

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
        UPDATE articles SET bookmarks_count = bookmarks_count - 1 WHERE id = OLD.article_id;
        RETURN OLD;
    END IF;
    RETURN NULL;
END;
$$ language 'plpgsql';

-- Create triggers for automatic count updates
CREATE TRIGGER update_article_likes_count_trigger
    AFTER INSERT OR DELETE ON user_likes
    FOR EACH ROW
    EXECUTE FUNCTION update_article_likes_count();

CREATE TRIGGER update_article_bookmarks_count_trigger
    AFTER INSERT OR DELETE ON user_bookmarks
    FOR EACH ROW
    EXECUTE FUNCTION update_article_bookmarks_count();

-- Enable Row Level Security (RLS) for better security
ALTER TABLE articles ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_likes ENABLE ROW LEVEL SECURITY;
ALTER TABLE user_bookmarks ENABLE ROW LEVEL SECURITY;

-- Create policies for public read access to articles
CREATE POLICY "Articles are viewable by everyone" ON articles
    FOR SELECT USING (true);

-- Create policies for user-specific data
CREATE POLICY "Users can manage their own likes" ON user_likes
    FOR ALL USING (auth.uid() = user_id);

CREATE POLICY "Users can manage their own bookmarks" ON user_bookmarks
    FOR ALL USING (auth.uid() = user_id);

-- Insert a test article to verify everything works
INSERT INTO articles (title, content, source_url, source, published_at, author, category, tags, read_time)
VALUES (
    'CISA Orders Immediate Patch of Critical Sitecore Vulnerability',
    'Federal Civilian Executive Branch (FCEB) agencies are being advised to update their Sitecore instances by September 25, 2025, following the discovery of a security flaw that has come under active exploitation in the wild.',
    'https://thehackernews.com/2025/09/cisa-orders-immediate-patch-of-critical.html',
    'TheHackersNews',
    '2025-09-05T21:38:00+05:30',
    'The Hacker News',
    'cybersecurity',
    ARRAY['vulnerability', 'security', 'patch', 'critical'],
    3
);

-- Verify the setup
SELECT 'Database setup completed successfully!' as status;
SELECT COUNT(*) as article_count FROM articles;
SELECT column_name, data_type FROM information_schema.columns WHERE table_name = 'articles' ORDER BY ordinal_position;
