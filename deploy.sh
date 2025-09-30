#!/bin/bash

# Dynamic Form App Deployment Script
# This script helps you quickly deploy the application

set -e

echo "🚀 Dynamic Form App Deployment Script"
echo "======================================"

# Function to check if command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check prerequisites
echo "📋 Checking prerequisites..."

if ! command_exists docker; then
    echo "❌ Docker is not installed. Please install Docker first."
    exit 1
fi

if ! command_exists docker-compose; then
    echo "❌ Docker Compose is not installed. Please install Docker Compose first."
    exit 1
fi

echo "✅ Prerequisites check passed!"

# Ask user for deployment type
echo ""
echo "Choose deployment type:"
echo "1) Development (with hot reload)"
echo "2) Production (optimized build)"
echo "3) Stop all containers"
echo "4) View logs"
echo "5) Clean up (remove containers and images)"

read -p "Enter your choice (1-5): " choice

case $choice in
    1)
        echo "🔧 Starting development environment..."
        echo "Building and starting the full-stack application..."
        docker-compose down 2>/dev/null || true
        docker-compose up --build
        ;;
    2)
        echo "🏭 Starting production environment..."
        docker-compose down 2>/dev/null || true
        docker-compose up --build -d
        echo ""
        echo "✅ Production deployment complete!"
        echo "🌐 Application: http://localhost:5000"
        echo "🔧 Backend API: http://localhost:5000/api"
        echo "📊 Health check: http://localhost:5000/api/health"
        ;;
    3)
        echo "🛑 Stopping all containers..."
        docker-compose down 2>/dev/null || true
        echo "✅ All containers stopped!"
        ;;
    4)
        echo "📝 Viewing logs..."
        docker-compose logs -f
        ;;
    5)
        echo "🧹 Cleaning up..."
        read -p "This will remove all containers and images. Are you sure? (y/N): " confirm
        if [[ $confirm == [yY] || $confirm == [yY][eE][sS] ]]; then
            docker-compose down --rmi all --volumes --remove-orphans 2>/dev/null || true
            echo "✅ Cleanup complete!"
        else
            echo "Cleanup cancelled."
        fi
        ;;
    *)
        echo "❌ Invalid choice. Please run the script again."
        exit 1
        ;;
esac

echo ""
echo "🎉 Script execution completed!"