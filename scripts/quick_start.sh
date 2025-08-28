#!/bin/bash
# WealthStats Quick Start Script

echo "🚀 Welcome to WealthStats Quick Start!"
echo "======================================="
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null
then
    echo "❌ Flutter is not installed!"
    echo "Please install Flutter first: https://flutter.dev/docs/get-started/install"
    exit 1
fi

echo "✅ Flutter is installed"
echo ""

# Check Flutter version
echo "Flutter version:"
flutter --version
echo ""

# Navigate to project directory
cd "$(dirname "$0")/.."

# Get dependencies
echo "📦 Installing dependencies..."
flutter pub get
echo ""

# Check for common issues
echo "🔍 Checking for issues..."
flutter doctor
echo ""

# Offer to run the app
echo "🎉 Setup complete!"
echo ""
echo "You can now run the app with one of these commands:"
echo "  flutter run -d chrome              # Run on web"
echo "  flutter run -d <device-name>        # Run on connected device"
echo "  flutter run -d emulator            # Run on Android emulator"
echo ""
echo "Before running, make sure to:"
echo "1. Configure Firebase in lib/firebase_options.dart"
echo "2. Add your Gemini API key in lib/services/gemini_service.dart"
echo ""
echo "For detailed instructions, see docs/GETTING_STARTED.md"