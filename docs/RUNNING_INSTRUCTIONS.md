# WealthStats - Statistical Financial Analytics Platform

## About This Project

WealthStats is a comprehensive personal finance management application with advanced statistical analytics and AI-powered insights. This project contains the complete Flutter source code for the mobile and web application.

## Current Status

The project is ready for development but requires proper Flutter environment setup to run. The HTML demo (`wealthstats_demo.html`) provides a preview of the app's concept and features.

## Prerequisites for Running the Full App

1. **Flutter SDK** (3.0 or higher)
2. **Dart SDK** (3.0 or higher)
3. **Chrome Browser** (for web development)
4. **Android Studio or Xcode** (for mobile development)

## Setup Instructions

### 1. Install Flutter

If Flutter is not already installed on your system:

**On Ubuntu/Debian:**
```bash
sudo snap install flutter --classic
```

**On other systems:**
1. Download Flutter SDK from https://flutter.dev/docs/get-started/install
2. Extract the archive
3. Add the `flutter/bin` directory to your PATH

### 2. Verify Installation

```bash
flutter --version
```

### 3. Enable Web Support

```bash
flutter config --enable-web
```

### 4. Install Project Dependencies

```bash
cd /home/bhadiyakdraprinceashokbhai-l/Desktop/fintrack-india
flutter pub get
```

## Running the Application

### Web Development

```bash
# Navigate to project directory
cd /home/bhadiyakdraprinceashokbhai-l/Desktop/fintrack-india

# Run on Chrome
flutter run -d chrome
```

### Mobile Development

**For Android:**
1. Connect an Android device via USB or start an emulator
2. Run:
```bash
flutter run
```

**For iOS (Mac only):**
1. Connect an iOS device or start Simulator
2. Run:
```bash
flutter run
```

## Building for Production

### Web
```bash
flutter build web --release
```

### Android
```bash
flutter build apk --release
```

### iOS (Mac only)
```bash
flutter build ios --release
```

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── firebase_options.dart     # Firebase configuration
├── models/                   # Data models
├── providers/                # State management
├── services/                 # External services
├── utils/                    # Utility functions
├── screens/                  # UI screens
└── widgets/                  # Custom widgets
```

## Key Statistical Features

1. **Monte Carlo Simulations**: 10,000+ run simulations for risk assessment
2. **Portfolio Optimization**: Modern Portfolio Theory implementation
3. **Risk Analysis**: VaR, Sharpe Ratio, Max Drawdown calculations
4. **Predictive Modeling**: ARIMA and regression analysis
5. **Anomaly Detection**: Z-Score analysis for outlier detection

## Firebase Configuration (Required for Full Functionality)

1. Create a Firebase project at https://console.firebase.google.com/
2. Add web app to your Firebase project
3. Copy the Firebase config to `lib/firebase_options.dart`
4. Enable Authentication and Cloud Firestore

## Google Gemini API (For AI Features)

1. Get an API key at https://aistudio.google.com/
2. Add it to `lib/services/gemini_service.dart`

## Viewing the Demo

You can view a static HTML demo of the app concept:

1. Open `wealthstats_demo.html` in any web browser
2. This shows the key features and statistical focus of the application

## Troubleshooting

### Common Issues

1. **Flutter not found**: Ensure Flutter is in your PATH
2. **Web support not enabled**: Run `flutter config --enable-web`
3. **Dependencies not installed**: Run `flutter pub get`
4. **Permission errors**: Ensure proper permissions on the project directory

### Getting Help

- Check Flutter documentation: https://flutter.dev/docs
- Review Firebase documentation: https://firebase.google.com/docs
- Refer to Google Generative AI docs: https://developers.google.com/generative-ai

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a pull request

## License

This project is licensed under the MIT License.