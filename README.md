# 🚀 CyberCoffee - Supabase Integration Guide

## 📋 Prerequisites
- Xcode 15.0+
- iOS 17.0+
- Supabase account (free tier available)

## 🔑 Your Supabase Configuration
Your app is configured with these credentials:
- **Project URL**: `https://ecbfktenltqkumoxvrcq.supabase.co`
- **Anon Key**: `eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVjYmZrdGVubHRxa3Vtb3h2cmNxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQ3NzA2NzcsImV4cCI6MjA3MDM0NjY3N30.h1MUqcJEs-ESp1UC42cFw5fzYAE3oggLvdcHHiMYg_8`

## 🗄️ Database Setup

### 1. Create Tables in Supabase

#### Articles Table
```sql
CREATE TABLE articles (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    author_id UUID REFERENCES users(id),
    tags TEXT[] DEFAULT '{}',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    likes_count INTEGER DEFAULT 0,
    bookmarks_count INTEGER DEFAULT 0
);

-- Enable Row Level Security
ALTER TABLE articles ENABLE ROW LEVEL SECURITY;

-- Create policy for public read access
CREATE POLICY "Articles are viewable by everyone" ON articles
    FOR SELECT USING (true);

-- Create policy for authenticated users to insert
CREATE POLICY "Users can insert articles" ON articles
    FOR INSERT WITH CHECK (auth.uid() IS NOT NULL);

-- Create policy for users to update their own articles
CREATE POLICY "Users can update own articles" ON articles
    FOR UPDATE USING (auth.uid() = author_id);

-- Create policy for users to delete their own articles
CREATE POLICY "Users can delete own articles" ON articles
    FOR DELETE USING (auth.uid() = author_id);
```

#### Users Table
```sql
CREATE TABLE users (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    avatar_url TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Enable Row Level Security
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

-- Create policy for public read access
CREATE POLICY "Users are viewable by everyone" ON users
    FOR SELECT USING (true);

-- Create policy for users to insert their own profile
CREATE POLICY "Users can insert own profile" ON users
    FOR INSERT WITH CHECK (auth.uid() = id);

-- Create policy for users to update their own profile
CREATE POLICY "Users can update own profile" ON users
    FOR UPDATE USING (auth.uid() = id);
```

#### Article Likes Table
```sql
CREATE TABLE article_likes (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    article_id UUID REFERENCES articles(id) ON DELETE CASCADE,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(article_id, user_id)
);

-- Enable Row Level Security
ALTER TABLE article_likes ENABLE ROW LEVEL SECURITY;

-- Create policy for users to view all likes
CREATE POLICY "Likes are viewable by everyone" ON article_likes
    FOR SELECT USING (true);

-- Create policy for users to insert their own likes
CREATE POLICY "Users can insert own likes" ON article_likes
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Create policy for users to delete their own likes
CREATE POLICY "Users can delete own likes" ON article_likes
    FOR DELETE USING (auth.uid() = user_id);
```

#### Article Bookmarks Table
```sql
CREATE TABLE article_bookmarks (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    article_id UUID REFERENCES articles(id) ON DELETE CASCADE,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(article_id, user_id)
);

-- Enable Row Level Security
ALTER TABLE article_bookmarks ENABLE ROW LEVEL SECURITY;

-- Create policy for users to view their own bookmarks
CREATE POLICY "Users can view own bookmarks" ON article_bookmarks
    FOR SELECT USING (auth.uid() = user_id);

-- Create policy for users to insert their own bookmarks
CREATE POLICY "Users can insert own bookmarks" ON article_bookmarks
    FOR INSERT WITH CHECK (auth.uid() = user_id);

-- Create policy for users to delete their own bookmarks
CREATE POLICY "Users can delete own bookmarks" ON article_bookmarks
    FOR DELETE USING (auth.uid() = user_id);
```

### 2. Create Functions for Count Updates

#### Update Likes Count Function
```sql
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
$$ LANGUAGE plpgsql;

-- Create trigger
CREATE TRIGGER trigger_update_article_likes_count
    AFTER INSERT OR DELETE ON article_likes
    FOR EACH ROW EXECUTE FUNCTION update_article_likes_count();
```

#### Update Bookmarks Count Function
```sql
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
$$ LANGUAGE plpgsql;

-- Create trigger
CREATE TRIGGER trigger_update_article_bookmarks_count
    AFTER INSERT OR DELETE ON article_bookmarks
    FOR EACH ROW EXECUTE FUNCTION update_article_bookmarks_count();
```

### 3. Insert Sample Data

#### Sample Users
```sql
INSERT INTO users (username, email, avatar_url) VALUES
('cyberpunk_dev', 'dev@cybercoffee.com', 'https://example.com/avatar1.jpg'),
('security_expert', 'security@cybercoffee.com', 'https://example.com/avatar2.jpg'),
('code_master', 'code@cybercoffee.com', 'https://example.com/avatar3.jpg');
```

#### Sample Articles
```sql
INSERT INTO articles (title, content, author_id, tags) VALUES
(
    'The Future of Cybersecurity in 2025',
    'As we approach 2025, the cybersecurity landscape is evolving rapidly...',
    (SELECT id FROM users WHERE username = 'cyberpunk_dev'),
    ARRAY['cybersecurity', 'future', 'technology']
),
(
    'Building Secure iOS Apps with SwiftUI',
    'Security should be a top priority when developing iOS applications...',
    (SELECT id FROM users WHERE username = 'security_expert'),
    ARRAY['ios', 'swiftui', 'security', 'development']
),
(
    'Quantum Computing and Cryptography',
    'The advent of quantum computing poses both opportunities and threats...',
    (SELECT id FROM users WHERE username = 'code_master'),
    ARRAY['quantum', 'cryptography', 'computing', 'security']
);
```

## 🏗️ Xcode Setup

### 1. Add Supabase Package
1. In Xcode, go to `File` → `Add Package Dependencies`
2. Enter URL: `https://github.com/supabase-community/supabase-swift.git`
3. Click `Add Package`
4. Select your CyberCoffee target

### 2. Verify Configuration
- Ensure `Config.plist` is in your project
- Verify `.gitignore` excludes `Config.plist`
- Check that `SupabaseConfig.swift` is included in your target

## 🧪 Testing Your Integration

### 1. Build and Run
- Clean build: `Product` → `Clean Build Folder`
- Build and run on simulator or device

### 2. Check Connection Status
- App will show connection status in the top bar
- Green ✅ = Connected to Supabase
- Red ❌ = Connection failed

### 3. Use Debug Interface
- Tap the 🧪 Debug button to open test interface
- Run all tests to verify connectivity
- Check configuration details

## 🔒 Security Features

### Row Level Security (RLS)
- All tables have RLS enabled
- Users can only access their own data
- Public read access for articles and users
- Authenticated users can create content

### API Key Security
- Anon key is for public operations only
- Sensitive operations require user authentication
- Keys are stored in `Config.plist` (excluded from git)

## 🚀 Next Steps

### 1. Test Basic Connectivity
- Run the app and check connection status
- Use the debug interface to run tests
- Verify sample data appears

### 2. Add Authentication
- Implement user sign-up/sign-in
- Add user profile management
- Enable user-specific features

### 3. Real-time Features
- Add real-time article updates
- Implement live like/bookmark counters
- Add push notifications

### 4. Advanced Features
- Article search and filtering
- User following system
- Content moderation tools

## 🐛 Troubleshooting

### Common Issues

#### "No such module 'Supabase'"
- Ensure Supabase package is added to your target
- Clean build folder and rebuild
- Check package dependencies in project settings

#### Connection Failed
- Verify your Supabase URL and anon key
- Check internet connectivity
- Ensure database tables exist and RLS is configured

#### Build Errors
- Clean build folder
- Check for duplicate file references
- Verify all files are included in target

## 📱 App Features

### Current Implementation
- ✅ Supabase integration
- ✅ Article feed with TikTok-style scrolling
- ✅ Like and bookmark functionality
- ✅ Search capabilities
- ✅ Connection testing interface
- ✅ Mock data fallback

### Planned Features
- 🔄 User authentication
- 🔄 Real-time updates
- 🔄 Push notifications
- 🔄 Advanced search
- 🔄 User profiles

## 🤝 Support

If you encounter issues:
1. Check the debug interface in the app
2. Verify your Supabase configuration
3. Check Xcode console for error messages
4. Ensure all database tables are created

---

**Happy coding! 🎉**
Your CyberCoffee app is now fully integrated with Supabase!
