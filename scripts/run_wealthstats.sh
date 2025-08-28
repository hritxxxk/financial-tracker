#!/bin/bash
# Script to set up and run WealthStats

echo "=== WealthStats v1.0 Setup and Run Script ==="
echo ""

echo "1. Cleaning previous builds..."
flutter clean

echo ""
echo "2. Getting dependencies..."
flutter pub get

echo ""
echo "3. Enabling web support..."
flutter config --enable-web

echo ""
echo "4. Creating web support files..."
flutter create --platforms=web .

echo ""
echo "5. Running on Chrome..."
flutter run -d chrome

echo ""
echo "=== If the above fails, try these manual steps ==="
echo "1. Run: flutter clean"
echo "2. Run: flutter pub get"
echo "3. Run: flutter config --enable-web" 
echo "4. Run: flutter create ."
echo "5. Run: flutter run -d chrome"