#!/usr/bin/env dart
// Simple Dart script to validate the project structure

import 'dart:io';

void main() {
  print('Validating FinTrack India project structure...\n');
  
  // Check if required directories exist
  final requiredDirs = [
    'lib',
    'lib/models',
    'lib/providers',
    'lib/services',
    'lib/utils',
    'lib/screens',
  ];
  
  for (final dir in requiredDirs) {
    final directory = Directory(dir);
    if (directory.existsSync()) {
      print('✓ $dir exists');
    } else {
      print('✗ $dir missing');
    }
  }
  
  print('\nChecking for main files...\n');
  
  // Check if required files exist
  final requiredFiles = [
    'lib/main.dart',
    'lib/firebase_options.dart',
    'lib/models/user_profile.dart',
    'lib/models/transaction.dart',
    'lib/models/investment.dart',
    'lib/models/financial_goal.dart',
    'lib/models/advice.dart',
    'lib/providers/auth_provider.dart',
    'lib/providers/finance_provider.dart',
    'lib/providers/theme_provider.dart',
    'lib/services/gemini_service.dart',
    'lib/utils/constants.dart',
    'lib/utils/formatter.dart',
    'lib/utils/financial_calculations.dart',
    'lib/screens/splash_screen.dart',
    'lib/screens/onboarding_screen.dart',
    'lib/screens/signup_screen.dart',
    'lib/screens/signin_screen.dart',
    'lib/screens/home_screen.dart',
    'lib/screens/dashboard_screen.dart',
    'lib/screens/transactions_screen.dart',
    'lib/screens/investments_screen.dart',
    'lib/screens/advisor_screen.dart',
    'lib/screens/profile_screen.dart',
    'pubspec.yaml',
    'README.md',
    'IMPLEMENTATION_STATUS.md',
  ];
  
  int filesFound = 0;
  int filesMissing = 0;
  
  for (final file in requiredFiles) {
    final filePath = File(file);
    if (filePath.existsSync()) {
      print('✓ $file exists');
      filesFound++;
    } else {
      print('✗ $file missing');
      filesMissing++;
    }
  }
  
  print('\n--- Summary ---');
  print('Files found: $filesFound');
  print('Files missing: $filesMissing');
  
  if (filesMissing == 0) {
    print('\n✓ Project structure validation passed!');
    print('The project is ready for Flutter pub get and further development.');
  } else {
    print('\n✗ Project structure validation failed.');
    print('Please check the missing files and fix the issues.');
  }
}