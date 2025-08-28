#!/bin/bash
# WealthStats Startup Script

# Print welcome message
echo "==================================="
echo "   WealthStats - Startup Script    "
echo "==================================="
echo ""

# Function to print section headers
print_header() {
    echo ""
    echo "-----------------------------------"
    echo "  $1"
    echo "-----------------------------------"
}

# Function to check if a command exists
command_exists() {
    command -v "$1" >/dev/null 2>&1
}

# Check prerequisites
print_header "Checking Prerequisites"

# Check if Flutter is installed
if command_exists flutter; then
    echo "✅ Flutter: Installed"
    FLUTTER_VERSION=$(flutter --version | head -n 1)
    echo "   Version: $FLUTTER_VERSION"
else
    echo "❌ Flutter: Not found"
    echo "   Please install Flutter from https://flutter.dev/docs/get-started/install"
    exit 1
fi

# Check if Dart is installed
if command_exists dart; then
    echo "✅ Dart: Installed"
else
    echo "⚠️  Dart: Not found (but should be included with Flutter)"
fi

# Navigate to project directory
cd "$(dirname "$0")"

# Get project dependencies
print_header "Installing Dependencies"
echo "Running: flutter pub get"
flutter pub get

if [ $? -eq 0 ]; then
    echo "✅ Dependencies installed successfully"
else
    echo "❌ Failed to install dependencies"
    exit 1
fi

# Check Flutter doctor
print_header "Flutter Doctor Check"
echo "Running: flutter doctor"
flutter doctor

# Show next steps
print_header "Next Steps"

echo "To run WealthStats, use one of these commands:"
echo ""
echo "  Web Development:"
echo "    flutter run -d chrome"
echo "    flutter run -d web-server --web-port 8080"
echo ""
echo "  Mobile Development:"
echo "    flutter run -d <device-name>"
echo "    flutter run -d emulator"
echo ""
echo "Before running, make sure to:"
echo "1. Configure Firebase in lib/firebase_options.dart"
echo "2. Add your Gemini API key in lib/services/gemini_service.dart"
echo ""
echo "For detailed instructions, see docs/GETTING_STARTED.md"

# Offer to run the app
echo ""
read -p "Would you like to run the app on Chrome now? (y/N): " -n 1 -r
echo
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "Starting WealthStats on Chrome..."
    flutter run -d chrome
else
    echo "You can run the app later with: flutter run -d chrome"
fi