#!/bin/bash
# Setup script for WealthStats Flutter project

echo "=== WealthStats Setup Script ==="
echo ""

# Check if Flutter is installed
if ! command -v flutter &> /dev/null
then
    echo "Flutter is not installed. Installing Flutter..."
    sudo snap install flutter --classic
else
    echo "Flutter is already installed."
fi

# Check Flutter version
echo ""
echo "Checking Flutter version..."
flutter --version

# Enable web support
echo ""
echo "Enabling web support..."
flutter config --enable-web

# Get dependencies
echo ""
echo "Installing project dependencies..."
cd /home/bhadiyakdraprinceashokbhai-l/Desktop/fintrack-india
flutter pub get

echo ""
echo "=== Setup Complete ==="
echo "You can now run the app with: flutter run -d chrome"
echo "View the HTML demo with: firefox wealthstats_demo.html"