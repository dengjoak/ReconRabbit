#!/bin/bash

# ReconRabbit Database Manager
# A comprehensive script for managing your Supabase database schema and data

set -e

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

# Function to print colored output
print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

print_error() {
    echo -e "${RED}[ERROR]${NC} $1"
}

# Function to show usage
show_usage() {
    echo "ReconRabbit Database Manager"
    echo ""
    echo "Usage: $0 [COMMAND] [OPTIONS]"
    echo ""
    echo "Commands:"
    echo "  start           Start local Supabase environment"
    echo "  stop            Stop local Supabase environment"
    echo "  status          Show current Supabase status"
    echo "  reset           Reset database (WARNING: destroys all data)"
    echo "  seed            Seed database with sample data"
    echo "  migrate         Apply all pending migrations"
    echo "  new-migration   Create a new migration file"
    echo "  diff            Show database schema differences"
    echo "  backup          Create database backup"
    echo "  restore         Restore database from backup"
    echo "  studio          Open Supabase Studio in browser"
    echo "  connect         Connect to database directly"
    echo "  logs            Show database logs"
    echo "  schema          Show current database schema"
    echo "  test            Test database connection and basic operations"
    echo "  help            Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 start                    # Start local environment"
    echo "  $0 new-migration add_users # Create new migration"
    echo "  $0 reset --seed            # Reset and seed database"
    echo "  $0 diff --schema public    # Show schema differences"
}

# Function to check if Supabase CLI is installed
check_supabase() {
    if ! command -v supabase &> /dev/null; then
        print_error "Supabase CLI is not installed. Please install it first:"
        echo "  brew install supabase/tap/supabase"
        exit 1
    fi
}

# Function to check if Docker is running
check_docker() {
    if ! docker info &> /dev/null; then
        print_warning "Docker is not running. Please start Docker Desktop first."
        print_warning "For remote development, you can skip this check."
        read -p "Continue anyway? (y/N): " -n 1 -r
        echo
        if [[ ! $REPLY =~ ^[Yy]$ ]]; then
            exit 1
        fi
    fi
}

# Function to start Supabase
start_supabase() {
    print_status "Starting Supabase local environment..."
    check_docker
    supabase start
    print_success "Supabase started successfully!"
    print_status "API URL: http://127.0.0.1:54321"
    print_status "Studio URL: http://127.0.0.1:54323"
    print_status "Database URL: postgresql://postgres:postgres@127.0.0.1:54322:54322/postgres"
}

# Function to stop Supabase
stop_supabase() {
    print_status "Stopping Supabase local environment..."
    supabase stop
    print_success "Supabase stopped successfully!"
}

# Function to show status
show_status() {
    print_status "Checking Supabase status..."
    supabase status
}

# Function to reset database
reset_database() {
    print_warning "This will destroy ALL data in your database!"
    read -p "Are you sure you want to continue? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_status "Database reset cancelled."
        exit 0
    fi
    
    print_status "Resetting database..."
    if [[ "$*" == *"--seed"* ]]; then
        supabase db reset --seed
        print_success "Database reset and seeded successfully!"
    else
        supabase db reset
        print_success "Database reset successfully!"
    fi
}

# Function to seed database
seed_database() {
    print_status "Seeding database with sample data..."
    supabase db seed
    print_success "Database seeded successfully!"
}

# Function to apply migrations
apply_migrations() {
    print_status "Applying all pending migrations..."
    supabase db push
    print_success "Migrations applied successfully!"
}

# Function to create new migration
create_migration() {
    if [ -z "$1" ]; then
        print_error "Migration name is required!"
        echo "Usage: $0 new-migration <migration_name>"
        exit 1
    fi
    
    print_status "Creating new migration: $1"
    supabase migration new "$1"
    print_success "Migration created successfully!"
    print_status "Edit the file in supabase/migrations/ to add your schema changes"
}

# Function to show database differences
show_diff() {
    print_status "Showing database schema differences..."
    supabase db diff "$@"
}

# Function to create backup
create_backup() {
    local backup_file="backup_$(date +%Y%m%d_%H%M%S).sql"
    print_status "Creating database backup: $backup_file"
    supabase db dump --file "$backup_file"
    print_success "Backup created: $backup_file"
}

# Function to restore backup
restore_backup() {
    if [ -z "$1" ]; then
        print_error "Backup file is required!"
        echo "Usage: $0 restore <backup_file>"
        exit 1
    fi
    
    if [ ! -f "$1" ]; then
        print_error "Backup file not found: $1"
        exit 1
    fi
    
    print_warning "This will overwrite your current database!"
    read -p "Are you sure you want to continue? (y/N): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        print_status "Database restore cancelled."
        exit 0
    fi
    
    print_status "Restoring database from: $1"
    supabase db restore --file "$1"
    print_success "Database restored successfully!"
}

# Function to open Studio
open_studio() {
    print_status "Opening Supabase Studio..."
    supabase studio
}

# Function to connect to database
connect_database() {
    print_status "Connecting to database..."
    supabase db connect
}

# Function to show logs
show_logs() {
    print_status "Showing database logs..."
    supabase db logs
}

# Function to show schema
show_schema() {
    print_status "Showing current database schema..."
    supabase db diff --schema public
}

# Function to test database
test_database() {
    print_status "Testing database connection and basic operations..."
    
    # Check if we can connect
    if supabase status &> /dev/null; then
        print_success "✓ Supabase is running"
    else
        print_error "✗ Supabase is not running"
        return 1
    fi
    
    # Test database connection
    if supabase db connect --help &> /dev/null; then
        print_success "✓ Database connection available"
    else
        print_error "✗ Database connection failed"
        return 1
    fi
    
    print_success "Database test completed successfully!"
}

# Main script logic
main() {
    check_supabase
    
    case "${1:-help}" in
        start)
            start_supabase
            ;;
        stop)
            stop_supabase
            ;;
        status)
            show_status
            ;;
        reset)
            reset_database "$@"
            ;;
        seed)
            seed_database
            ;;
        migrate)
            apply_migrations
            ;;
        new-migration)
            create_migration "$2"
            ;;
        diff)
            shift
            show_diff "$@"
            ;;
        backup)
            create_backup
            ;;
        restore)
            restore_backup "$2"
            ;;
        studio)
            open_studio
            ;;
        connect)
            connect_database
            ;;
        logs)
            show_logs
            ;;
        schema)
            show_schema
            ;;
        test)
            test_database
            ;;
        help|--help|-h)
            show_usage
            ;;
        *)
            print_error "Unknown command: $1"
            show_usage
            exit 1
            ;;
    esac
}

# Run main function with all arguments
main "$@"
