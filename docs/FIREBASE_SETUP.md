# WealthStats - Firebase Setup Instructions

## Setting up Firebase Authentication

To enable user authentication in WealthStats, follow these steps:

### 1. Create a Firebase Project

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click "Create a project"
3. Enter project name (e.g., "WealthStats")
4. Accept the terms and conditions
5. Click "Create project"

### 2. Register Your App

1. In the Firebase Console, click "Add app"
2. Select the platform you want to use (Web for web version)
3. Register your app with a nickname (e.g., "WealthStats Web")
4. Copy the Firebase configuration object

### 3. Configure Firebase in Your App

1. Open `lib/firebase_options.dart`
2. Replace the placeholder values with your actual Firebase configuration:
   ```dart
   static FirebaseOptions get currentPlatform {
     return const FirebaseOptions(
       apiKey: 'YOUR_ACTUAL_API_KEY',
       appId: 'YOUR_ACTUAL_APP_ID',
       messagingSenderId: 'YOUR_ACTUAL_MESSAGING_SENDER_ID',
       projectId: 'YOUR_ACTUAL_PROJECT_ID',
       storageBucket: 'YOUR_ACTUAL_STORAGE_BUCKET',
       authDomain: 'YOUR_ACTUAL_AUTH_DOMAIN',
       databaseURL: 'YOUR_ACTUAL_DATABASE_URL',
       measurementId: 'YOUR_ACTUAL_MEASUREMENT_ID',
     );
   }
   ```

### 4. Enable Authentication Methods

1. In Firebase Console, go to "Authentication" > "Sign-in method"
2. Enable the following sign-in providers:
   - Email/Password
   - Google

### 5. Configure Google Sign-In (for Web)

1. In Firebase Console, go to "Authentication" > "Sign-in method"
2. Click on "Google" and configure:
   - Project support email
   - Save

### 6. For Mobile Apps (Android/iOS)

#### Android:
1. Download `google-services.json` from Firebase Console
2. Place it in `android/app/` directory

#### iOS:
1. Download `GoogleService-Info.plist` from Firebase Console
2. Place it in `ios/Runner/` directory

### 7. Run the App

After completing the above steps, run the app:
```bash
flutter pub get
flutter run
```

## Testing Authentication

1. Open the app
2. Try to sign up with email and password
3. Try to sign in with Google (if configured)
4. Check Firebase Console to see if users are being created

## Troubleshooting

### Common Issues:

1. **Firebase not initialized**: Make sure you've added your Firebase config
2. **Google Sign-In not working**: Check Google Cloud Platform OAuth consent screen
3. **CORS errors (Web)**: Configure authorized domains in Firebase Console

### Getting Help:

- Firebase Documentation: https://firebase.google.com/docs
- FlutterFire GitHub: https://github.com/firebase/flutterfire