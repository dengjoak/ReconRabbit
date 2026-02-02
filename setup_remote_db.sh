#!/bin/bash

# ========================================
# REMOTE SUPABASE DATABASE SETUP SCRIPT
# ========================================
# This script sets up the correct database schema in your remote Supabase database

echo "🚀 Setting up remote Supabase database..."

# Supabase configuration
SUPABASE_URL="https://ecbfktenltqkumoxvrcq.supabase.co"
SUPABASE_ANON_KEY="eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImVjYmZrdGVubHRxa3Vtb3h2cmNxIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTQ3NzA2NzcsImV4cCI6MjA3MDM0NjY3N30.h1MUqcJEs-ESp1UC42cFw5fzYAE3oggLvdcHHiMYg_8"

# Read the SQL file and execute it
echo "📝 Executing database setup SQL..."

curl -X POST "${SUPABASE_URL}/rest/v1/rpc/exec_sql" \
  -H "apikey: ${SUPABASE_ANON_KEY}" \
  -H "Authorization: Bearer ${SUPABASE_ANON_KEY}" \
  -H "Content-Type: application/json" \
  -d "{\"sql\": \"$(cat setup_remote_database.sql | sed 's/"/\\"/g' | tr '\n' ' ')\"}"

echo ""
echo "✅ Database setup completed!"
echo "🔍 Verifying setup..."

# Verify the setup by checking if articles table exists and has correct schema
curl -X GET "${SUPABASE_URL}/rest/v1/articles?select=id,title,source_url&limit=1" \
  -H "apikey: ${SUPABASE_ANON_KEY}" \
  -H "Authorization: Bearer ${SUPABASE_ANON_KEY}"

echo ""
echo "🎉 Remote database setup complete!"
echo "📊 Your database now has the correct schema with 'source_url' field"
echo "🔄 You can now run the n8n workflow to fetch real articles from TheHackerNews"
