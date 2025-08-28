#!/bin/bash
# Test script to check if the app compiles

echo "Testing WealthStats app compilation..."

# Clean previous builds
echo "Cleaning previous builds..."
flutter clean

# Get dependencies
echo "Getting dependencies..."
flutter pub get

# Try to build for web
echo "Building for web..."
flutter build web --release

if [ $? -eq 0 ]; then
    echo "✅ App compiles successfully!"
else
    echo "❌ App failed to compile"
fi