#!/bin/bash

# Environment Switcher for ReconRabbit
# Easily switch between local and remote Supabase environments

set -e

# Colors for output
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

print_status() {
    echo -e "${BLUE}[INFO]${NC} $1"
}

print_success() {
    echo -e "${GREEN}[SUCCESS]${NC} $1"
}

print_warning() {
    echo -e "${YELLOW}[WARNING]${NC} $1"
}

show_usage() {
    echo "ReconRabbit Environment Switcher"
    echo ""
    echo "Usage: $0 [COMMAND]"
    echo ""
    echo "Commands:"
    echo "  local     Switch to local Supabase environment"
    echo "  remote    Switch to remote Supabase environment"
    echo "  status    Show current environment status"
    echo "  help      Show this help message"
    echo ""
    echo "Examples:"
    echo "  $0 local     # Switch to local development"
    echo "  $0 remote    # Switch to remote production"
    echo "  $0 status    # Check current environment"
}

switch_to_local() {
    print_status "Switching to LOCAL Supabase environment..."
    
    # Update the SupabaseConfig.swift file
    sed -i '' 's/private var currentEnvironment: Environment = Environment = .remote/private var currentEnvironment: Environment = .local/' ReconRabbit/Services/SupabaseConfig.swift
    
    print_success "Switched to LOCAL environment!"
    print_status "Your app will now connect to: http://127.0.0.1:54321"
    print_status "Make sure to run: ./supabase/db-manager.sh start"
}

switch_to_remote() {
    print_status "Switching to REMOTE Supabase environment..."
    
    # Update the SupabaseConfig.swift file
    sed -i '' 's/private var currentEnvironment: Environment = .local/private var currentEnvironment: Environment = .remote/' ReconRabbit/Services/SupabaseConfig.swift
    
    print_success "Switched to REMOTE environment!"
    print_status "Your app will now connect to: https://ecbfktenltqkumoxvrcq.supabase.co"
    print_status "Make sure your remote database is set up correctly"
}

show_status() {
    print_status "Current environment configuration:"
    echo ""
    
    # Check the current environment setting in the code
    if grep -q "currentEnvironment: Environment = .local" ReconRabbit/Services/SupabaseConfig.swift; then
        echo "🟢 Environment: LOCAL"
        echo "   URL: http://127.0.0.1:54321"
        echo "   Status: Development mode"
    elif grep -q "currentEnvironment: Environment = .remote" ReconRabbit/Services/SupabaseConfig.swift; then
        echo "🔵 Environment: REMOTE"
        echo "   URL: https://ecbfktenltqkumoxvrcq.supabase.co"
        echo "   Status: Production mode"
    else
        echo "❓ Environment: UNKNOWN"
        echo "   Please check your configuration"
    fi
    
    echo ""
    print_status "To change environment, use:"
    echo "  $0 local   # Switch to local"
    echo "  $0 remote  # Switch to remote"
}

# Main script logic
case "${1:-help}" in
    local)
        switch_to_local
        ;;
    remote)
        switch_to_remote
        ;;
    status)
        show_status
        ;;
    help|--help|-h)
        show_usage
        ;;
    *)
        print_warning "Unknown command: $1"
        show_usage
        exit 1
        ;;
esac
