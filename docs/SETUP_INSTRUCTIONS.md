# FinTrack India - Setup and Running Instructions

## Prerequisites

Before you can run FinTrack India, ensure you have the following installed:

1. **Flutter SDK** (3.0 or higher)
2. **Dart SDK** (3.0 or higher)
3. **Firebase Account**
4. **Google Gemini API Key**

## Setup Instructions

### 1. Clone or Navigate to the Project Directory

```bash
cd /path/to/fintrack-india
```

### 2. Install Dependencies

```bash
flutter pub get
```

### 3. Firebase Configuration

1. Create a new Firebase project at https://console.firebase.google.com/
2. Add Android, iOS, and Web apps to your Firebase project
3. Download the configuration files:
   - Android: `android/app/google-services.json`
   - iOS: `ios/Runner/GoogleService-Info.plist`
   - Web: Update the config in `lib/firebase_options.dart`

4. Enable Firebase services:
   - Authentication (Email/Password)
   - Cloud Firestore
   - Cloud Storage

### 4. Google Gemini API Setup

1. Get an API key from Google AI Studio: https://aistudio.google.com/
2. Add your API key to `lib/services/gemini_service.dart`:
   ```dart
   static const String _apiKey = 'YOUR_ACTUAL_API_KEY_HERE';
   ```

### 5. Asset Preparation

Add the following assets to your project:
- Fonts: `assets/fonts/Roboto-Regular.ttf`, `assets/fonts/Roboto-Bold.ttf`, `assets/fonts/Roboto-Medium.ttf`
- Images: Add any images to `assets/images/`
- Icons: Add any icons to `assets/icons/`

### 6. Generate Hive Adapters (if needed)

If you make changes to Hive models, run:

```bash
dart run build_runner build
```

## Running the Application

### For Development

```bash
# Run on default device/emulator
flutter run

# Run on specific device
flutter run -d <device_name>

# Run on web
flutter run -d chrome
```

### For Production Builds

### Android

```bash
# Build APK
flutter build apk --release

# Build appbundle
flutter build appbundle --release
```

### iOS

```bash
# Build for iOS
flutter build ios --release
```

Note: iOS builds require a Mac with Xcode installed.

### Web

```bash
# Build for web
flutter build web --release
```

## Project Structure

```
lib/
├── main.dart                 # Entry point
├── firebase_options.dart     # Firebase configuration
├── models/                   # Data models
├── providers/                # State management
├── services/                 # External services (AI, APIs)
├── utils/                    # Utility functions
└── screens/                  # UI screens
```

## Testing

Run the existing tests:

```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage
```

## Troubleshooting

### Common Issues

1. **Firebase configuration errors**
   - Ensure all config files are in the correct locations
   - Check that you've enabled the required Firebase services

2. **Gemini API errors**
   - Verify your API key is correct and has sufficient quota
   - Check that you haven't exceeded rate limits

3. **Build errors**
   - Run `flutter clean` and then `flutter pub get`
   - Ensure all dependencies are correctly installed

### Getting Help

If you encounter issues:
1. Check the Flutter documentation: https://flutter.dev/docs
2. Review the Firebase documentation: https://firebase.google.com/docs
3. Refer to the Google Generative AI documentation: https://developers.google.com/generative-ai

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.