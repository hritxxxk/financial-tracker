#!/bin/bash
# Script to run WealthStats app

echo "🚀 Starting WealthStats App..."

# Clean previous builds
echo "🧹 Cleaning previous builds..."
flutter clean

# Get dependencies
echo "📦 Getting dependencies..."
flutter pub get

# Enable web if not already enabled
echo "🌐 Ensuring web is enabled..."
flutter config --enable-web

# Run on web server
echo "💻 Starting web server..."
echo "💡 Once running, open http://localhost:8080 in your browser"
flutter run -d web-server --release