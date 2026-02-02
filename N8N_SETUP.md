# n8n Workflow Setup for CyberCoffee

## Overview
This guide explains how to set up the automated RSS article fetching workflow for CyberCoffee using n8n and the remote Supabase database.

## Prerequisites
- n8n running in Docker or locally
- Access to the remote Supabase database
- TheHackerNews RSS feed access

## Setup Steps

### 1. Import the Workflow
1. Open your n8n instance (running in Docker)
2. Click "Import from file" or "Import from URL"
3. Select the `n8n_workflow.json` file from this repository
4. The workflow will be imported with all nodes configured

### 2. No Additional Configuration Needed!
This workflow is designed to work with Docker-hosted n8n without requiring external credentials. All authentication is built directly into the HTTP request nodes.

### 3. Workflow Configuration
The workflow is pre-configured with:
- **Cron Trigger**: Runs every 4 hours automatically
- **RSS Source**: TheHackerNews feed
- **Database**: Remote Supabase instance using HTTP requests
- **Authentication**: Built-in API keys (no external credentials needed)

### 4. Workflow Features
- ✅ Fetches articles from TheHackerNews RSS feed
- ✅ Parses and formats article data
- ✅ Checks for existing articles to prevent duplicates
- ✅ Inserts only new articles into the database
- ✅ Runs automatically every 4 hours
- ✅ Provides detailed logging and summaries

### 4. Database Schema
The workflow expects the following Supabase table structure:
```sql
CREATE TABLE articles (
  id SERIAL PRIMARY KEY,
  title TEXT NOT NULL,
  content TEXT,
  source_url TEXT,
  source TEXT,
  published_at TIMESTAMPTZ,
  tags TEXT[],
  author TEXT,
  category TEXT,
  read_time INTEGER,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  updated_at TIMESTAMPTZ DEFAULT NOW()
);
```

### 5. Testing the Workflow
1. Activate the workflow in n8n
2. Manually trigger it to test
3. Check the Supabase database for new articles
4. Verify the iOS app displays the articles correctly

## Troubleshooting
- **Connection Issues**: Ensure the remote Supabase instance is accessible
- **Authentication Errors**: Verify the API keys are correct
- **RSS Parsing Errors**: Check if TheHackerNews feed is accessible
- **Duplicate Articles**: The workflow automatically handles deduplication

## Workflow Nodes
1. **Every 4 Hours** - Cron trigger for scheduled execution
2. **Fetch RSS Feed** - Downloads articles from TheHackerNews
3. **Format RSS Data** - Parses XML and formats article data
4. **Check Existing Articles** - HTTP request that queries database for existing articles
5. **Remove Duplicates** - Filters out already existing articles
6. **Check if New Articles** - Conditional logic for insertion
7. **Insert New Articles** - HTTP request that adds new articles to database
8. **Success Summary** - Provides execution summary

## Support
If you encounter issues, check the n8n execution logs for detailed error messages.
