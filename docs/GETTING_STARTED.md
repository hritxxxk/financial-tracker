# WealthStats - Getting Started Guide

This guide will help you set up and run the WealthStats application on your local machine.

## Prerequisites

Before you begin, ensure you have the following installed:

1. **Flutter SDK** (3.0 or higher)
2. **Dart SDK** (3.0 or higher)
3. **Android Studio** or **Xcode** (for mobile development)
4. **Visual Studio Code** or **Android Studio** (recommended IDE)
5. **Git** (for version control)

## Installation

### 1. Clone the Repository

```bash
git clone <repository-url>
cd wealthstats-flutter
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Verify Installation

```bash
flutter doctor
```

This command will show you if there are any missing dependencies or configuration issues.

## Firebase Setup

WealthStats uses Firebase for authentication and data storage.

### 1. Create Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a Project"
3. Enter project name "WealthStats"
4. Follow the setup wizard

### 2. Add Apps to Firebase
1. In Firebase Console, click "Add app"
2. Add Android, iOS, and Web apps
3. Download configuration files:
   - Android: `android/app/google-services.json`
   - iOS: `ios/Runner/GoogleService-Info.plist`
   - Web: Update config in `lib/firebase_options.dart`

### 3. Enable Firebase Services
1. Authentication → Sign-in method → Enable Email/Password
2. Cloud Firestore → Create database
3. Cloud Storage → Enable

## Google Gemini API Setup

WealthStats uses Google Gemini AI for statistical advisory features.

### 1. Get API Key
1. Go to [Google AI Studio](https://aistudio.google.com/)
2. Create account and get free API key
3. Copy the API key

### 2. Add API Key to App
1. Open `lib/services/gemini_service.dart`
2. Replace `'YOUR_GEMINI_API_KEY'` with your actual API key

## Running the Application

### Web Development
```bash
# Run on Chrome
flutter run -d chrome

# Run on specific port
flutter run -d web-server --web-port 8080
```

### Mobile Development
```bash
# Run on Android emulator
flutter run -d emulator

# Run on connected Android device
flutter run -d <device-name>

# Run on iOS simulator (Mac only)
flutter run -d iPhone
```

### Production Builds
```bash
# Web build
flutter build web --release

# Android APK
flutter build apk --release

# Android App Bundle
flutter build appbundle --release

# iOS (Mac only)
flutter build ios --release
```

## Project Structure Overview

```
lib/
├── main.dart              # App entry point
├── models/                # Data models
├── providers/             # State management
├── screens/              # UI screens
├── services/              # External services
├── utils/                 # Utility functions
└── widgets/              # Custom widgets
```

## Key Screens

1. **Dashboard** - Financial overview with net worth, income vs expenses
2. **Transactions** - Income and expense tracking
3. **Investments** - Portfolio tracking and performance
4. **Financial Goals** - Goal setting and progress tracking
5. **Advisor** - AI-powered statistical investment advice
6. **AI Assistant** - Conversational financial assistant

## Adding Financial Data

### Transactions
1. Navigate to "Transactions" screen
2. Tap "+" icon
3. Enter transaction details:
   - Title (e.g., "Salary", "Groceries")
   - Amount (e.g., 50000)
   - Type (Income/Expense)
   - Category (Salary, Food, Housing, etc.)
   - Date
4. Tap save

### Investments
1. Navigate to "Investments" screen
2. Tap "+" icon
3. Enter investment details:
   - Name (e.g., "Mutual Fund XYZ")
   - Type (Mutual Fund, Stock, Gold, etc.)
   - Units and prices
   - Invested and current values
4. Tap save

### Financial Goals
1. Navigate to "Goals" screen
2. Tap "+" icon
3. Enter goal details:
   - Title (e.g., "Emergency Fund")
   - Target amount (e.g., 500000)
   - Current amount (e.g., 100000)
   - Target date
   - Monthly contribution
4. Tap save

## Testing

### Running Unit Tests
```bash
flutter test
```

### Running Specific Tests
```bash
# Run a specific test file
flutter test test/auth_provider_test.dart

# Run tests with verbose output
flutter test --verbose
```

## Troubleshooting

### Common Issues

1. **Flutter not found**: Ensure Flutter is in your PATH
2. **Android license status unknown**: Run `flutter doctor --android-licenses`
3. **CocoaPods not installed** (iOS): Install CocoaPods with `sudo gem install cocoapods`
4. **Firebase configuration errors**: Double-check your Firebase config files
5. **Gemini API errors**: Verify your API key and quota

### Getting Help

1. Check the [Troubleshooting Guide](docs/TROUBLESHOOTING_GUIDE.md)
2. Review Flutter documentation: https://flutter.dev/docs
3. Check Firebase documentation: https://firebase.google.com/docs
4. Review Google Generative AI docs: https://developers.google.com/generative-ai

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.