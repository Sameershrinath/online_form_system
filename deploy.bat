@echo off
REM Dynamic Form App Deployment Script for Windows
REM This script helps you quickly deploy the application

setlocal EnableDelayedExpansion

echo 🚀 Dynamic Form App Deployment Script
echo ======================================

REM Check if Docker is installed
docker --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker is not installed. Please install Docker Desktop first.
    pause
    exit /b 1
)

REM Check if Docker Compose is installed
docker-compose --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Docker Compose is not installed. Please install Docker Compose first.
    pause
    exit /b 1
)

echo ✅ Prerequisites check passed!
echo.

echo Choose deployment type:
echo 1^) Development ^(with hot reload^)
echo 2^) Production ^(optimized build^)
echo 3^) Stop all containers
echo 4^) View logs
echo 5^) Clean up ^(remove containers and images^)
echo.

set /p choice="Enter your choice (1-5): "

if "%choice%"=="1" (
    echo 🔧 Starting development environment...
    echo Building and starting the full-stack application...
    docker-compose down >nul 2>&1
    docker-compose up --build
) else if "%choice%"=="2" (
    echo 🏭 Starting production environment...
    docker-compose down >nul 2>&1
    docker-compose up --build -d
    echo.
    echo ✅ Production deployment complete!
    echo 🌐 Application: http://localhost:5000
    echo 🔧 Backend API: http://localhost:5000/api
    echo 📊 Health check: http://localhost:5000/api/health
) else if "%choice%"=="3" (
    echo 🛑 Stopping all containers...
    docker-compose down >nul 2>&1
    echo ✅ All containers stopped!
) else if "%choice%"=="4" (
    echo 📝 Viewing logs...
    docker-compose logs -f
) else if "%choice%"=="5" (
    echo 🧹 Cleaning up...
    set /p confirm="This will remove all containers and images. Are you sure? (y/N): "
    if /i "!confirm!"=="y" (
        docker-compose down --rmi all --volumes --remove-orphans >nul 2>&1
        echo ✅ Cleanup complete!
    ) else (
        echo Cleanup cancelled.
    )
) else (
    echo ❌ Invalid choice. Please run the script again.
    pause
    exit /b 1
)

echo.
echo 🎉 Script execution completed!
pause