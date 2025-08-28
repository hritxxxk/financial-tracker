#!/bin/bash
# Simple test script to check if basic Flutter app works

echo "Testing minimal Flutter app..."

# Backup original main.dart
cp lib/main.dart lib/main.dart.backup

# Replace with minimal main.dart
cp lib/minimal_main.dart lib/main.dart

echo "Running minimal app..."
flutter run -d chrome --release

# Restore original main.dart
mv lib/main.dart.backup lib/main.dart

echo "Test completed."