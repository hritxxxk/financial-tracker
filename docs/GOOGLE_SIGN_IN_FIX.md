# Google Sign-In Fix for WealthStats

## Issue Description

The WealthStats application was encountering the following error when trying to compile:

```
lib/services/auth_service.dart:6:38: Error: Couldn't find constructor 'GoogleSignIn'.
  final GoogleSignIn _googleSignIn = GoogleSignIn(
                                     ^^^^^^^^^^^^
```

This error was caused by breaking changes introduced in version 7.0+ of the `google_sign_in` package for Flutter.

## Root Cause

In `google_sign_in` version 7.0+, the `GoogleSignIn` class no longer supports the unnamed constructor (`GoogleSignIn()`). Instead, it is implemented as a singleton, requiring the use of `GoogleSignIn.instance`.

## Solution Implemented

### 1. Updated Auth Service Implementation

Modified `lib/services/auth_service.dart` to use the singleton pattern:

```dart
final GoogleSignIn _googleSignIn = GoogleSignIn.instance;
```

### 2. Platform-Specific Handling

Added platform-specific handling for web and mobile:

```dart
if (kIsWeb) {
  // Web-specific sign-in flow using signInWithPopup
  final GoogleAuthProvider authProvider = GoogleAuthProvider();
  final UserCredential userCredential = await _auth.signInWithPopup(authProvider);
} else {
  // Mobile sign-in flow
  await _googleSignIn.signOut();
  googleUser = await _googleSignIn.signIn();
}
```

### 3. Proper Sign-Out Handling

Updated sign-out method to handle platform differences:

```dart
Future<void> signOut() async {
  try {
    await _auth.signOut();
    if (!kIsWeb) {
      await _googleSignIn.signOut();
    }
  } catch (e) {
    print('Sign-out error: $e');
  }
}
```

## Additional Configuration Required

### Firebase Setup

1. Enable Google Sign-In in Firebase Console (Authentication > Sign-in method)
2. Download `google-services.json` for Android and add to `android/app/`
3. For iOS, add `GoogleService-Info.plist` to `ios/Runner/`

### SHA-1/SHA-256 Keys

Ensure your app's SHA-1 and SHA-256 keys are added to the Firebase Console:
```bash
./gradlew signingReport  # On macOS/Linux
gradlew signingReport    # On Windows
```

### Google APIs

Enable Google Sign-In API in the Google Cloud Console for your project.

## Testing

After implementing these changes, the application should compile successfully and Google Sign-In should work on both web and mobile platforms.

## References

- [google_sign_in package documentation](https://pub.dev/packages/google_sign_in)
- [Firebase Authentication with Google Sign-In](https://firebase.google.com/docs/auth/flutter/federated-auth)
- [Migration guide for google_sign_in 7.0+](https://pub.dev/packages/google_sign_in/changelog)