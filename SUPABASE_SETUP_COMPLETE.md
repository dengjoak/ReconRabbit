# Complete Supabase Setup Guide for CyberCoffee

This guide covers setting up both local and remote Supabase environments for your CyberCoffee app.

## 🚀 Quick Start

### 1. Choose Your Environment
```bash
# Check current environment
./supabase/switch-environment.sh status

# Switch to local development
./supabase/switch-environment.sh local

# Switch to remote production
./supabase/switch-environment.sh remote
```

### 2. Start Development
```bash
# For local development
./supabase/db-manager.sh start

# For remote development (no start needed)
# Just run your app
```

## 🔧 Local Development Setup

### Prerequisites
- Docker Desktop installed and running
- Supabase CLI installed: `brew install supabase/tap/supabase`

### Start Local Environment
```bash
# Start local Supabase
./supabase/db-manager.sh start

# This will:
# - Start PostgreSQL database
# - Start Supabase API
# - Start Supabase Studio (web interface)
# - Apply all migrations
# - Seed with sample data
```

### Access Local Services
- **Database**: `postgresql://postgres:postgres@127.0.0.1:54322:54322/postgres`
- **API**: `http://127.0.0.1:54321`
- **Studio**: `http://127.0.0.1:54323`

### Stop Local Environment
```bash
./supabase/db-manager.sh stop
```

## 🌐 Remote Production Setup

### 1. Get Your Supabase Project Details
- Go to [supabase.com](https://supabase.com)
- Create or select your project
- Go to Settings → API
- Copy your project URL and anon key

### 2. Update Configuration
Edit `CyberCoffee/Config.plist`:
```xml
<key>SUPABASE_URL</key>
<string>https://your-project.supabase.co</string>
<key>SUPABASE_ANON_KEY</key>
<string>your-anon-key-here</string>
```

### 3. Switch to Remote
```bash
./supabase/switch-environment.sh remote
```

### 4. Set Up Remote Database
You'll need to create your database schema on the remote Supabase project:

#### Option A: Use Supabase Dashboard
1. Go to your project's SQL Editor
2. Copy and paste the SQL from `supabase/migrations/001_create_articles_table.sql`
3. Run the SQL to create your tables

#### Option B: Use Supabase CLI (if you have access)
```bash
# Link to your remote project
supabase link --project-ref your-project-ref

# Push your local schema to remote
supabase db push
```

## 🗄️ Database Schema Management

### View Current Schema
```bash
# For local
./supabase/db-manager.sh schema

# For remote (if linked)
supabase db diff --schema public
```

### Make Schema Changes
```bash
# Interactive schema modifier
./supabase/quick-schema-modifier.sh

# Or create custom migrations
./supabase/db-manager.sh new-migration add_new_feature
```

### Apply Changes
```bash
# For local
./supabase/db-manager.sh migrate

# For remote (if linked)
supabase db push
```

## 🔄 Environment Switching Workflow

### Development Workflow
```bash
# 1. Start local development
./supabase/switch-environment.sh local
./supabase/db-manager.sh start

# 2. Make schema changes
./supabase/quick-schema-modifier.sh

# 3. Test changes locally
# Run your app and test

# 4. When ready, deploy to remote
./supabase/switch-environment.sh remote
# Set up remote schema manually or via CLI
```

### Production Workflow
```bash
# 1. Switch to remote
./supabase/switch-environment.sh remote

# 2. Test your app with remote database

# 3. Make any needed schema changes via Supabase Dashboard
```

## 📱 App Configuration

### Environment Detection
Your app automatically detects the current environment and shows:
- 🟢 Local Development (http://127.0.0.1:54321)
- 🔵 Remote Production (https://your-project.supabase.co)

### Connection Status
The app shows real-time connection status:
- 🟡 Testing connection...
- 🟢 Connected to Supabase
- 🔴 Connection failed

## 🛠️ Troubleshooting

### Local Issues
```bash
# Check Docker status
docker info

# Check Supabase status
./supabase/db-manager.sh status

# Reset local database
./supabase/db-manager.sh reset --seed

# View logs
./supabase/db-manager.sh logs
```

### Remote Issues
1. Verify your project URL and anon key
2. Check if your project is active
3. Verify Row Level Security (RLS) policies
4. Check API rate limits

### Common Errors
- **"Connection failed"**: Check your internet connection and Supabase project status
- **"Unauthorized"**: Verify your anon key is correct
- **"Table not found"**: Make sure your schema is set up correctly

## 🔐 Security Considerations

### Local Development
- Uses default development keys (safe for local use)
- No data leaves your machine
- Perfect for testing and development

### Remote Production
- Use environment variables for sensitive keys
- Enable Row Level Security (RLS) on all tables
- Set up proper authentication policies
- Monitor API usage and rate limits

## 📊 Database Operations

### Backup and Restore
```bash
# Create backup
./supabase/db-manager.sh backup

# Restore from backup
./supabase/db-manager.sh restore backup_file.sql
```

### Data Seeding
```bash
# Seed with sample data
./supabase/db-manager.sh seed

# Reset and seed
./supabase/db-manager.sh reset --seed
```

### Migration Management
```bash
# View pending migrations
./supabase/db-manager.sh diff

# Apply migrations
./supabase/db-manager.sh migrate

# Create new migration
./supabase/db-manager.sh new-migration feature_name
```

## 🎯 Best Practices

1. **Always test locally first** before deploying to remote
2. **Use descriptive migration names** for better tracking
3. **Backup before major changes** to avoid data loss
4. **Keep migrations atomic** - one logical change per migration
5. **Document your schema** with comments and descriptions
6. **Monitor your remote database** for performance and usage

## 🚀 Next Steps

1. **Choose your environment**: Local for development, Remote for production
2. **Set up your database schema** using the provided tools
3. **Test your app** with both environments
4. **Customize your schema** to fit your exact needs
5. **Deploy to production** when ready

## 📚 Additional Resources

- [Supabase Documentation](https://supabase.com/docs)
- [Supabase CLI Reference](https://supabase.com/docs/reference/cli)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)

---

**Happy coding! 🎉** Your CyberCoffee app now has full Supabase integration with easy environment switching and comprehensive database management tools.
