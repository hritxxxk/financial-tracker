# WealthStats Manual Testing Guide

This guide will help you manually test all the features of the WealthStats application.

## Prerequisites

1. **Flutter SDK** installed (version 3.0 or higher)
2. **Dart SDK** installed (version 3.0 or higher)
3. **IDE** (Android Studio, VS Code, or IntelliJ IDEA with Flutter plugin)
4. **Device/Emulator** for testing (Android/iOS simulator, physical device, or Chrome browser)

## Setup Instructions

### 1. Project Setup
```bash
# Clone or navigate to the project directory
cd /path/to/wealthstats-flutter

# Get dependencies
flutter pub get

# Enable web support (if testing on web)
flutter config --enable-web
```

### 2. Firebase Configuration
1. Create a Firebase project at https://console.firebase.google.com/
2. Add web app to your Firebase project
3. Copy the Firebase config to `lib/firebase_options.dart`
4. Enable Authentication and Cloud Firestore

### 3. Google Gemini API Setup
1. Get an API key at https://aistudio.google.com/
2. Add it to `lib/services/gemini_service.dart`:
   ```dart
   static const String _apiKey = 'YOUR_ACTUAL_API_KEY_HERE';
   ```

## Manual Testing Procedures

### 1. Authentication System

#### Sign Up
1. Launch the app
2. Tap on "Don't have an account? Sign Up"
3. Enter valid email and password (min 6 characters)
4. Tap "Sign Up"
5. ✅ Verify: Should navigate to Home screen

#### Sign In
1. Log out or restart app
2. Enter registered email and password
3. Tap "Sign In"
4. ✅ Verify: Should navigate to Home screen

#### Google Sign In
1. On Sign In screen, tap "Sign in with Google"
2. ✅ Verify: Should authenticate and navigate to Home screen

#### Sign Out
1. From Home screen, tap menu icon (three dots)
2. Select "Sign Out"
3. ✅ Verify: Should return to Sign In screen

### 2. Dashboard Features

#### Financial Overview
1. After signing in, observe the Home screen
2. ✅ Verify: 
   - Net worth displayed in blue card
   - Income vs Expenses comparison
   - Savings rate progress bar
   - Recent transactions list
   - Portfolio allocation pie chart

#### Theme Switching
1. Tap the floating action button (FAB) in bottom right
2. ✅ Verify: Theme toggles between light and dark mode

### 3. Transaction Management

#### View Transactions
1. Tap "Transactions" in bottom navigation
2. ✅ Verify: List of sample transactions displayed

#### Add New Transaction
1. Tap "+" icon in top right
2. Fill in:
   - Title (e.g., "Groceries")
   - Amount (e.g., "1500")
   - Type (Income or Expense)
   - Category (select from dropdown)
   - Sub-category (optional)
   - Account Type (Savings, Credit Card, Cash)
   - Date (use calendar picker)
   - Recurring checkbox (if applicable)
3. Tap "Save" icon
4. ✅ Verify: Success message and return to transactions list

#### Transaction Details
1. Tap any transaction in the list
2. ✅ Verify: Detailed view with all transaction information

### 4. Investment Tracking

#### View Investments
1. Tap "Investments" in bottom navigation
2. ✅ Verify: List of sample investments with performance metrics

#### Add New Investment
1. Tap "+" icon in top right
2. Fill in:
   - Investment Name (e.g., "Mutual Fund XYZ")
   - Investment Type (select from dropdown)
   - Category (Equity, Debt, Gold, etc.)
   - Units (e.g., "100")
   - Average Price (e.g., "150")
   - Current Price (e.g., "165")
   - Invested Amount (e.g., "15000")
   - Current Value (e.g., "16500")
   - SIP Amount (if applicable)
   - SIP checkbox
   - Purchase Date (use calendar picker)
3. Tap "Save" icon
4. ✅ Verify: Success message and return to investments list

### 5. Financial Goals

#### View Goals
1. Tap "Goals" in bottom navigation
2. ✅ Verify: List of sample financial goals with progress

#### Add New Goal
1. Tap "+" icon in top right
2. Fill in:
   - Goal Title (e.g., "Emergency Fund")
   - Description (optional)
   - Target Amount (e.g., "200000")
   - Current Amount (e.g., "50000")
   - Category (select from dropdown)
   - Monthly Contribution (e.g., "5000")
   - Target Date (use calendar picker)
3. Tap "Save" icon
4. ✅ Verify: Success message and return to goals list

### 6. AI Features

#### Statistical Advisor
1. Tap "Advisor" in bottom navigation
2. Tap "Get Statistical Advice" button
3. ✅ Verify: 
   - Loading indicator appears
   - AI-generated investment advice displayed
   - Asset allocation recommendations
   - Specific instrument suggestions
   - Rationale and disclaimer

#### AI Chatbot
1. Tap "AI Assistant" in bottom navigation
2. Type a financial question (e.g., "How should I invest for retirement?")
3. Tap send button
4. ✅ Verify:
   - Message appears in chat
   - AI response appears after processing
   - Conversation history maintained

### 7. Offline Functionality

#### Offline Data Access
1. Turn off internet connection
2. Navigate through all screens
3. ✅ Verify: 
   - App continues to function
   - Previously loaded data still visible
   - UI remains responsive

#### Add Data Offline
1. While offline, add a new transaction/investment/goal
2. ✅ Verify: 
   - Data saved locally
   - Success message displayed
   - New item visible in list

### 8. Error Handling

#### Invalid Inputs
1. Try to submit forms with:
   - Empty required fields
   - Invalid email format
   - Password less than 6 characters
   - Non-numeric amounts
2. ✅ Verify:
   - Appropriate error messages displayed
   - Forms not submitted
   - Fields highlighted with errors

#### Network Errors
1. Turn off internet and try AI features
2. ✅ Verify:
   - Error message displayed
   - App doesn't crash
   - UI remains functional

### 9. UI/UX Features

#### Responsive Design
1. Rotate device to landscape
2. Test on different screen sizes
3. ✅ Verify:
   - Layout adapts appropriately
   - All elements visible and accessible
   - No overlapping or clipping

#### Theme Consistency
1. Switch between light and dark themes
2. Navigate through all screens
3. ✅ Verify:
   - All screens respect theme choice
   - Colors and contrast appropriate
   - No visual artifacts

## Testing Checklist

### Core Functionality
- [ ] User can sign up and sign in
- [ ] User can sign out
- [ ] Dashboard displays correctly
- [ ] Theme switching works
- [ ] All data lists display properly

### Transaction Features
- [ ] View transactions list
- [ ] Add new transaction
- [ ] View transaction details
- [ ] Form validation works

### Investment Features
- [ ] View investments list
- [ ] Add new investment
- [ ] Portfolio chart displays
- [ ] Form validation works

### Goal Features
- [ ] View goals list
- [ ] Add new goal
- [ ] Progress indicators work
- [ ] Form validation works

### AI Features
- [ ] Statistical advisor generates advice
- [ ] Chatbot responds to queries
- [ ] Error handling for AI services

### Offline Features
- [ ] App functions without internet
- [ ] Data persists locally
- [ ] UI remains responsive

### Error Handling
- [ ] Form validation works correctly
- [ ] Network errors handled gracefully
- [ ] User feedback provided for all actions

## Troubleshooting Common Issues

### App Won't Start
1. Run `flutter clean` and `flutter pub get`
2. Check Flutter installation with `flutter doctor`
3. Ensure all dependencies are properly installed

### Blank Screen
1. Check console for error messages
2. Verify all required fields in forms
3. Ensure device has sufficient resources

### Data Not Saving
1. Verify Hive initialization in main.dart
2. Check for any error messages in console
3. Ensure device has write permissions

### AI Features Not Working
1. Verify Gemini API key is properly configured
2. Check internet connectivity
3. Review API usage limits

## Testing on Different Platforms

### Mobile Testing
1. Test on both Android and iOS simulators
2. Verify native UI components work correctly
3. Check performance on different device sizes

### Web Testing
1. Test in different browsers (Chrome, Firefox, Safari)
2. Verify responsive design works
3. Check keyboard navigation

### Performance Testing
1. Monitor app startup time
2. Check scroll performance with large datasets
3. Verify memory usage remains stable

## Expected Behaviors

### Successful Operations
- All CRUD operations should complete without errors
- UI should provide visual feedback for all user actions
- Data should be persisted locally and synced when online
- Forms should validate input and provide helpful error messages

### Error Conditions
- Network failures should be handled gracefully
- Invalid input should be rejected with clear error messages
- App should never crash under normal usage
- Offline mode should seamlessly transition to online mode

### Performance Benchmarks
- App startup should be under 3 seconds
- Screen transitions should be smooth and responsive
- Data loading should show progress indicators
- Memory usage should remain stable during extended use

This guide should help you thoroughly test all aspects of the WealthStats application.