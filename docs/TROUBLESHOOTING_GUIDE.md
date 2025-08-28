# WealthStats - Troubleshooting Guide

This guide helps resolve common issues you might encounter while setting up and running the WealthStats application.

## Common Setup Issues

### 1. Missing Dependencies

**Problem**: Error messages about missing packages or dependencies.

**Solution**:
```bash
# Navigate to project directory
cd /path/to/wealthstats-flutter

# Clean previous builds
flutter clean

# Get all dependencies
flutter pub get

# If there are still issues, try upgrading Flutter
flutter upgrade
```

### 2. Firebase Configuration Issues

**Problem**: App crashes or fails to start due to Firebase configuration.

**Solution**:
1. Ensure you have a valid `firebase_options.dart` file in `lib/`
2. Create a Firebase project and add a web app
3. Copy the configuration to your `firebase_options.dart`:
```dart
import 'package:firebase_core/firebase_core.dart';

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: "YOUR_API_KEY",
      authDomain: "YOUR_PROJECT_ID.firebaseapp.com",
      projectId: "YOUR_PROJECT_ID",
      storageBucket: "YOUR_PROJECT_ID.appspot.com",
      messagingSenderId: "YOUR_SENDER_ID",
      appId: "YOUR_APP_ID",
    );
  }
}
```

### 3. Hive Adapter Generation Issues

**Problem**: Error messages about missing `.g.dart` files or adapter registration.

**Solution**:
1. Make sure `build_runner` is in your `dev_dependencies`:
```yaml
dev_dependencies:
  hive_generator: ^2.0.1
  build_runner: ^2.4.14
```

2. Run the build runner to generate adapters:
```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

3. If you still have issues, temporarily comment out the `part` directives in model files:
```dart
// part 'model_name.g.dart';
```

### 4. Google Generative AI Package Issues

**Problem**: Error about missing `google_generative_ai` package.

**Solution**:
```bash
# Add the package manually
flutter pub add google_generative_ai
```

Or add it to your `pubspec.yaml`:
```yaml
dependencies:
  google_generative_ai: ^0.8.1
```

Then run:
```bash
flutter pub get
```

## Runtime Issues

### 1. App Crashes on Startup

**Problem**: App closes immediately after launching.

**Troubleshooting Steps**:
1. Check the console output for error messages
2. Verify all required configuration files are present
3. Ensure Firebase is properly initialized in `main.dart`:
```dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize Hive
  await LocalStorageManager.getInstance();
  
  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  
  runApp(const WealthStatsApp());
}
```

### 2. Blank White Screen

**Problem**: App launches but shows only a blank white screen.

**Troubleshooting Steps**:
1. Check for JavaScript errors in browser console (for web)
2. Verify all required fields in forms have valid values
3. Ensure there are no infinite loops in widget builds
4. Check if there are any unhandled exceptions in async code

### 3. Data Not Loading/Saving

**Problem**: Existing data not showing or new data not saving.

**Troubleshooting Steps**:
1. Verify Hive is properly initialized:
```dart
// In main.dart
await LocalStorageManager.getInstance();
```

2. Check browser console for IndexedDB errors (web) or file system errors (mobile)

3. Ensure device has write permissions for local storage

### 4. AI Features Not Working

**Problem**: AI chatbot or statistical advisor not generating responses.

**Troubleshooting Steps**:
1. Verify Gemini API key is correctly configured in `lib/services/gemini_service.dart`:
```dart
static const String _apiKey = 'YOUR_ACTUAL_API_KEY_HERE';
```

2. Check internet connectivity

3. Verify API key has sufficient quotas and permissions

4. Check browser console for CORS or network errors

### 5. Theme Not Changing

**Problem**: Theme toggle doesn't switch between light and dark modes.

**Troubleshooting Steps**:
1. Verify `ThemeProvider` is properly set up in `main.dart`:
```dart
MultiProvider(
  providers: [
    ChangeNotifierProvider(create: (_) => ThemeProvider()),
    // other providers...
  ],
  // ...
)
```

2. Check that the theme toggle button is properly connected:
```dart
Consumer<ThemeProvider>(
  builder: (context, themeProvider, child) {
    return FloatingActionButton(
      onPressed: () {
        themeProvider.toggleTheme();
      },
      child: Icon(
        themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
      ),
    );
  },
)
```

## Platform-Specific Issues

### Web Development Issues

#### CORS Errors
**Problem**: Browser console shows CORS errors when calling AI services.

**Solution**:
1. Ensure you're using a valid API key
2. Check if the API service allows requests from localhost
3. Consider using a proxy server for development

#### IndexedDB Errors
**Problem**: Console shows IndexedDB-related errors.

**Solution**:
1. Clear browser cache and IndexedDB storage
2. Try in incognito/private browsing mode
3. Check browser compatibility with IndexedDB

### Mobile Development Issues

#### Emulator Performance
**Problem**: App runs slowly on emulator.

**Solution**:
1. Use a physical device for testing when possible
2. Close other resource-intensive applications
3. Increase emulator RAM allocation

#### Native Dependencies
**Problem**: Issues with platform-specific packages (Google Sign-In, etc.).

**Solution**:
1. Run `flutter pub get` after adding new dependencies
2. For iOS, run `cd ios && pod install` after adding packages
3. For Android, ensure all permissions are properly declared

## Testing Issues

### Unit Tests Failing
**Problem**: Tests failing or not running.

**Solution**:
1. Ensure all test files are in the `test/` directory
2. Run tests with verbose output to see detailed errors:
```bash
flutter test --verbose
```

3. Check if mocks or stubs are properly implemented

### Widget Tests Not Working
**Problem**: UI tests failing or hanging.

**Solution**:
1. Wrap tests in `tester.pumpWidget()` with proper widget hierarchy
2. Use `tester.pumpAndSettle()` to wait for animations
3. Ensure all required providers are available in test context

## Performance Issues

### Slow Startup Time
**Problem**: App takes too long to start.

**Solution**:
1. Minimize work in `main()` function
2. Defer non-critical initialization to after app launch
3. Use lazy loading for heavy components

### Memory Leaks
**Problem**: App memory usage keeps increasing.

**Solution**:
1. Ensure all `StreamSubscription`s are cancelled in `dispose()`
2. Close Hive boxes when no longer needed
3. Use weak references for large objects when appropriate

## Debugging Techniques

### Logging
Add logging to trace execution flow:
```dart
import 'package:flutter/foundation.dart';

debugPrint('Debug message: $variable');
```

### DevTools
Use Flutter DevTools for profiling:
```bash
flutter pub global activate devtools
flutter pub global run devtools
```

### Breakpoints
Set breakpoints in your IDE to inspect variable values and execution flow.

## Environment Issues

### Flutter Version Compatibility
**Problem**: Errors related to Flutter/Dart version incompatibilities.

**Solution**:
1. Check minimum required versions in `pubspec.yaml`:
```yaml
environment:
  sdk: '>=3.0.0 <4.0.0'
```

2. Upgrade Flutter if needed:
```bash
flutter upgrade
```

### IDE Integration Issues
**Problem**: IDE not recognizing Flutter project or showing incorrect errors.

**Solution**:
1. Restart IDE
2. Invalidate caches (in Android Studio/IntelliJ: File → Invalidate Caches)
3. Ensure Flutter plugin is properly installed and enabled
4. Check Flutter SDK path in IDE settings

## Best Practices for Issue Resolution

1. **Always check the console output first** - Most errors provide valuable clues
2. **Start with simple solutions** - Clean and rebuild before trying complex fixes
3. **Isolate the problem** - Create minimal reproduction examples
4. **Check documentation** - Official Flutter and package documentation often has solutions
5. **Search community forums** - Stack Overflow, GitHub issues, and Flutter Discord are valuable resources
6. **Update dependencies regularly** - Keep packages up to date to avoid compatibility issues
7. **Use version control** - Commit changes frequently so you can revert if something breaks

## Emergency Solutions

### Quick Reset
If nothing else works, try this complete reset:
```bash
# Delete build artifacts
flutter clean

# Delete pub cache for this project
rm -rf .dart_tool/

# For web development, clear browser storage
# (Manually in browser dev tools)

# Get fresh dependencies
flutter pub get

# Regenerate code
flutter pub run build_runner build --delete-conflicting-outputs
```

### Minimal Working Version
If you need to get something running quickly:
1. Temporarily comment out problematic features
2. Use mock data instead of real API calls
3. Simplify complex UI components
4. Disable non-critical functionality

This troubleshooting guide should help you resolve most common issues with the WealthStats application. Remember that patience and systematic debugging are key to resolving development issues.