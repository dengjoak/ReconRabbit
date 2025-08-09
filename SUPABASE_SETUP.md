# 🚀 Supabase Integration Setup for CyberCoffee

This guide will help you set up Supabase as your backend database for the CyberCoffee app.

## 📋 Prerequisites

- A Supabase account (free tier available)
- Xcode 14.0+ 
- iOS 16.0+ deployment target

## 🔧 Step 1: Create Supabase Project

1. Go to [supabase.com](https://supabase.com) and sign up/login
2. Click "New Project"
3. Choose your organization
4. Enter project details:
   - **Name**: `cybercoffee` (or your preferred name)
   - **Database Password**: Use the password you provided: `GNW7gjg6aef@ktp-auw`
   - **Region**: Choose closest to your users
5. Click "Create new project"
6. Wait for project setup to complete (2-3 minutes)

## 🗄️ Step 2: Set Up Database Schema

Once your project is ready, go to the **SQL Editor** and run this SQL:

```sql
-- Create articles table
CREATE TABLE articles (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    title TEXT NOT NULL,
    content TEXT NOT NULL,
    author TEXT NOT NULL,
    image_url TEXT,
    source_url TEXT,
    tags TEXT[] DEFAULT '{}',
    read_time INTEGER DEFAULT 5,
    likes INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create users table
CREATE TABLE users (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    email TEXT UNIQUE NOT NULL,
    username TEXT UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Create article_likes table
CREATE TABLE article_likes (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    article_id UUID REFERENCES articles(id) ON DELETE CASCADE,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(article_id, user_id)
);

-- Create article_bookmarks table
CREATE TABLE article_bookmarks (
    id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
    article_id UUID REFERENCES articles(id) ON DELETE CASCADE,
    user_id UUID REFERENCES users(id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
    UNIQUE(article_id, user_id)
);

-- Enable Row Level Security (RLS)
ALTER TABLE articles ENABLE ROW LEVEL SECURITY;
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE article_likes ENABLE ROW LEVEL SECURITY;
ALTER TABLE article_bookmarks ENABLE ROW LEVEL SECURITY;

-- Create policies for public read access to articles
CREATE POLICY "Articles are viewable by everyone" ON articles
    FOR SELECT USING (true);

-- Create policies for authenticated users to like/bookmark
CREATE POLICY "Users can like articles" ON article_likes
    FOR ALL USING (auth.uid() = user_id);

CREATE POLICY "Users can bookmark articles" ON article_bookmarks
    FOR ALL USING (auth.uid() = user_id);

-- Insert some sample data
INSERT INTO articles (title, content, author, tags, read_time) VALUES
(
    'Major Cybersecurity Breach Affects Millions',
    'A sophisticated cyber attack has compromised the personal data of millions of users worldwide. The breach, discovered by security researchers, exploited a zero-day vulnerability in widely-used software.',
    'CyberNews Team',
    ARRAY['Breaking', 'Data Breach', 'Zero-Day'],
    8
),
(
    'AI-Powered Threat Detection Revolution',
    'Artificial intelligence is transforming how organizations detect and respond to cyber threats. New machine learning algorithms can identify patterns invisible to human analysts.',
    'Tech Security Weekly',
    ARRAY['AI', 'Threat Detection', 'Machine Learning'],
    6
),
(
    'Ransomware Attack on Healthcare System',
    'A major healthcare provider has fallen victim to a ransomware attack, disrupting patient care and compromising sensitive medical records.',
    'HealthTech Security',
    ARRAY['Ransomware', 'Healthcare', 'Breaking'],
    7
);
```

## 🔑 Step 3: Get API Credentials

1. In your Supabase project dashboard, go to **Settings** → **API**
2. Copy the following values:
   - **Project URL** (looks like: `https://your-project-id.supabase.co`)
   - **anon public** key (starts with `eyJ...`)

## ⚙️ Step 4: Configure Your App

1. **Update Config.plist**:
   - Open `CyberCoffee/Config.plist`
   - Replace `YOUR_SUPABASE_PROJECT_URL_HERE` with your Project URL
   - Replace `YOUR_SUPABASE_ANON_KEY_HERE` with your anon public key

2. **Add Supabase Package**:
   - In Xcode, go to **File** → **Add Package Dependencies**
   - Enter: `https://github.com/supabase-community/supabase-swift.git`
   - Click **Add Package**

## 🧪 Step 5: Test the Integration

1. **Build and run** your app
2. The app will start with mock data (safe fallback)
3. Check the console for any connection errors
4. If successful, you'll see articles loaded from Supabase

## 🔒 Security Notes

- ✅ **anon public key** is safe to use in client apps
- ✅ **Row Level Security (RLS)** is enabled by default
- ✅ **Config.plist** is in .gitignore (won't be committed)
- ⚠️ **Never commit** your database password or service role key

## 🚨 Troubleshooting

### Common Issues:

1. **"SUPABASE_URL not found"**
   - Check that `Config.plist` is added to your Xcode project
   - Verify the file path and key names

2. **"Network request failed"**
   - Check your internet connection
   - Verify the Supabase URL is correct
   - Ensure your project is not paused (free tier)

3. **"Table doesn't exist"**
   - Run the SQL schema creation script
   - Check table names match exactly

4. **Build errors with Supabase package**
   - Ensure iOS deployment target is 16.0+
   - Clean build folder and rebuild

## 📱 Next Steps

Once Supabase is working:

1. **Add Authentication**: Implement user sign-up/login
2. **Real-time Features**: Enable live updates for likes/bookmarks
3. **File Storage**: Use Supabase Storage for article images
4. **Edge Functions**: Add server-side logic for complex operations

## 🆘 Need Help?

- [Supabase Documentation](https://supabase.com/docs)
- [Supabase Swift Guide](https://supabase.com/docs/reference/swift)
- [Community Discord](https://discord.supabase.com)

---

**Remember**: Keep your database password secure and never share it publicly!
