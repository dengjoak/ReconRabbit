# Supabase CLI Guide for CyberCoffee

This guide shows you how to use the Supabase CLI to manage your database directly from the terminal, without needing the test UI in your app.

## 🚀 Quick Start

### 1. Start Local Development Environment
```bash
# Start Supabase locally (database, API, Studio)
supabase start

# This will output your local credentials:
# API URL: http://127.0.0.1:54321
# DB URL: postgresql://postgres:postgres@127.0.0.1:54322:54322/postgres
# Studio URL: http://127.0.0.1:54323
# Inbucket URL: http://127.0.0.1:54324
```

### 2. Stop Local Environment
```bash
supabase stop
```

### 3. Reset Database (Clear all data)
```bash
supabase db reset
```

## 📊 Database Management

### View Database Schema
```bash
# Open Supabase Studio in browser
supabase studio

# Or view schema directly
supabase db diff --schema public
```

### Run Migrations
```bash
# Apply all pending migrations
supabase db push

# Reset and apply all migrations
supabase db reset
```

### Create New Migration
```bash
# Create a new migration file
supabase migration new add_new_feature

# This creates: supabase/migrations/YYYYMMDDHHMMSS_add_new_feature.sql
```

### Seed Database
```bash
# Seed with initial data
supabase db reset --seed
```

## 🔧 Common Commands

### Database Operations
```bash
# Connect to database directly
supabase db connect

# View database logs
supabase db logs

# Backup database
supabase db dump --file backup.sql

# Restore from backup
supabase db restore --file backup.sql
```

### API Management
```bash
# View API logs
supabase api logs

# Check API status
supabase status
```

### Project Management
```bash
# Link to remote project
supabase link --project-ref YOUR_PROJECT_ID

# Push local changes to remote
supabase db push --db-url "postgresql://..."

# Pull remote changes
supabase db pull --db-url "postgresql://..."
```

## 📱 Update Your App Configuration

After starting Supabase locally, update your `Config.plist` with local URLs:

```xml
<key>SUPABASE_URL</key>
<string>http://127.0.0.1:54321</string>
<key>SUPABASE_ANON_KEY</key>
<string>eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...</string>
```

## 🗄️ Database Schema

### Articles Table
- `id` - UUID primary key
- `title` - Article title
- `content` - Article body text
- `image_url` - Featured image URL
- `author` - Author name
- `category` - Article category
- `tags` - Array of tags
- `read_time` - Estimated reading time in minutes
- `likes_count` - Number of likes
- `bookmarks_count` - Number of bookmarks
- `published_date` - Publication timestamp
- `created_at` - Record creation timestamp
- `updated_at` - Last update timestamp

### User Interactions
- `user_likes` - Tracks which users liked which articles
- `user_bookmarks` - Tracks which users bookmarked which articles

## 🔄 Workflow Examples

### Adding a New Article Category
```bash
# 1. Create migration
supabase migration new add_iot_security_category

# 2. Edit the migration file
# 3. Apply migration
supabase db push
```

### Updating Article Schema
```bash
# 1. Create migration
supabase migration new add_article_summary

# 2. Edit migration file to add summary column
# 3. Apply changes
supabase db push
```

### Testing with Real Data
```bash
# 1. Reset database
supabase db reset

# 2. Add test data
supabase db seed

# 3. Test your app
# 4. Make changes as needed
```

## 🚨 Troubleshooting

### Port Already in Use
```bash
# Check what's using the ports
lsof -i :54321
lsof -i :54322

# Kill processes if needed
kill -9 <PID>
```

### Database Connection Issues
```bash
# Check Supabase status
supabase status

# Restart services
supabase stop
supabase start
```

### Migration Errors
```bash
# Reset database completely
supabase db reset

# Check migration files for syntax errors
supabase db diff
```

## 📚 Useful Resources

- [Supabase CLI Documentation](https://supabase.com/docs/guides/cli)
- [Local Development Guide](https://supabase.com/docs/guides/local-development)
- [Database Migrations](https://supabase.com/docs/guides/database/migrations)
- [PostgreSQL Reference](https://www.postgresql.org/docs/)

## 🎯 Next Steps

1. **Start local environment**: `supabase start`
2. **Update app config** with local URLs
3. **Test your app** with real database
4. **Make schema changes** as needed
5. **Deploy to production** when ready

Now you can manage your database entirely through the CLI without any test UI cluttering your app! 🎉
