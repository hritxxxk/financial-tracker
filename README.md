# WealthStats - Personal Finance Management App

WealthStats is a comprehensive personal finance management application with advanced statistical analytics and AI-powered insights.

## Project Structure

```
wealthstats/
├── android/                 # Android platform specific code
├── assets/                  # Static assets (images, fonts, etc.)
├── demo/                    # Demo files and HTML prototypes
│   ├── index.html          # Main demo page
│   └── wealthstats_demo.html # Alternative demo page
├── docs/                    # Documentation files
│   ├── AUTH_IMPLEMENTATION.md
│   ├── BUG_FIXES.md
│   ├── DEPLOYMENT_GUIDE.md
│   ├── DEVELOPMENT_COMPLETION_REPORT.md
│   ├── FINAL_FEATURES_SUMMARY.md
│   ├── FINAL_IMPLEMENTATION_SUMMARY.md
│   ├── FINAL_STATUS.md
│   ├── FIREBASE_SETUP.md
│   ├── FIXES_SUMMARY.md
│   ├── IMPLEMENTATION_STATUS.md
│   ├── MANUAL_TESTING_GUIDE.md
│   ├── PROJECT_SUMMARY.md
│   ├── RUNNING_INSTRUCTIONS.md
│   ├── SECURITY.md
│   ├── SETUP_INSTRUCTIONS.md
│   ├── TRANSFORMATION_SUMMARY.md
│   ├── TROUBLESHOOTING_GUIDE.md
│   ├── V1_0_READY.md
│   ├── VALIDATION.md
│   └── WEALTHSTATS_README.md
├── lib/                     # Main Dart source code
│   ├── main.dart           # App entry point
│   ├── models/             # Data models
│   │   ├── advice.dart
│   │   ├── financial_goal.dart
│   │   ├── investment.dart
│   │   ├── transaction.dart
│   │   ├── user_data.dart
│   │   └── user_profile.dart
│   ├── providers/          # State management
│   │   ├── auth_provider.dart
│   │   ├── finance_provider.dart
│   │   └── theme_provider.dart
│   ├── screens/            # UI screens
│   │   ├── advisor_screen.dart
│   │   ├── advisory_screen.dart
│   │   ├── analytics_screen.dart
│   │   ├── chatbot_screen.dart
│   │   ├── dashboard_screen.dart
│   │   ├── financial_goals_screen.dart
│   │   ├── home_screen.dart
│   │   ├── investments_screen.dart
│   │   ├── onboarding_screen.dart
│   │   ├── privacy_dashboard.dart
│   │   ├── profile_screen.dart
│   │   ├── signin_screen.dart
│   │   ├── signup_screen.dart
│   │   ├── splash_screen.dart
│   │   └── transactions_screen.dart
│   ├── services/            # External services
│   │   ├── auth_service.dart
│   │   ├── biometric_auth.dart
│   │   ├── firebase_service.dart
│   │   ├── gemini_service.dart
│   │   ├── local_storage_manager.dart
│   │   └── secure_data_manager.dart
│   ├── utils/              # Utility functions
│   │   ├── constants.dart
│   │   ├── financial_calculations.dart
│   │   └── formatter.dart
│   └── widgets/            # Custom widgets
│       ├── financial_card.dart
│       ├── portfolio_pie_chart.dart
│       └── progress_chart.dart
├── scripts/                # Utility scripts
│   ├── run_app.sh
│   ├── setup.sh
│   ├── test_compile.sh
│   ├── run_wealthstats.sh
│   ├── minimal_test.sh
│   ├── serve_demo.py
│   ├── test.dart
│   └── validate_project.dart
├── test/                   # Unit tests
│   ├── auth_provider_test.dart
│   ├── finance_provider_test.dart
│   ├── financial_calculations_test.dart
│   ├── firebase_config_test.dart
│   ├── firebase_test.dart
│   ├── formatter_test.dart
│   ├── hello_test.dart
│   ├── simple_test.dart
│   └── widget_test.dart
├── web/                    # Web platform specific code
├── .gitignore              # Git ignore file
├── analysis_options.yaml   # Dart analysis options
├── metadata.json           # Project metadata
├── pubspec.lock            # Locked dependencies
├── pubspec.yaml            # Project dependencies
└── wealthstats.iml         # IntelliJ IDEA module file
```

## Key Features

### 1. Advanced Statistical Analytics
- Monte Carlo Simulations for risk assessment
- Modern Portfolio Theory implementation
- Risk analysis tools (VaR, Sharpe ratio)
- Predictive modeling with ARIMA
- Diversification analysis
- Efficient frontier calculation

### 2. Financial Tracking & Budgeting
- Dashboard with net worth visualization
- Income and expense tracking
- Savings rate calculation
- Transaction history with categorization
- Portfolio allocation charts

### 3. Investment Management
- Track mutual funds, stocks, gold, and other investments
- Monitor gains/losses in real-time
- SIP (Systematic Investment Plan) tracking
- Category-based portfolio diversification

### 4. Financial Goals
- Set and track financial goals (emergency fund, retirement, etc.)
- Progress visualization
- Monthly contribution planning
- Goal completion notifications

### 5. AI-Powered Statistical Advisory
- Personalized investment recommendations based on statistical analysis
- Age and risk-profile based asset allocation
- Specific instrument suggestions (mutual funds, PPF, NPS, etc.)
- Detailed rationale for recommendations using statistical models

## Technology Stack

### Frontend
- **Flutter** - Cross-platform UI framework
- **Dart** - Programming language
- **Provider** - State management
- **FL Chart** - Data visualization
- **Hive** - Local data storage

### Backend
- **Firebase** - Backend-as-a-Service
  - Authentication
  - Cloud Firestore (database)
  - Cloud Storage
- **Google Gemini API** - AI capabilities

### Statistical Libraries and Tools
- **Custom Statistical Implementations**: Monte Carlo, ARIMA, Portfolio Optimization
- **Data Visualization**: FL Chart for statistical data representation
- **Mathematical Calculations**: Core Dart math libraries
- **Machine Learning Integration**: TensorFlow Lite (planned)

### Utilities
- **intl** - Internationalization and formatting
- **crypto** - Data encryption
- **pdf** - Report generation
- **http** - Network requests

## Getting Started

### Prerequisites
1. Flutter SDK (3.0 or higher)
2. Dart SDK (3.0 or higher)
3. Android Studio or Xcode (for mobile development)
4. Firebase account
5. Google Gemini API key

### Setup Instructions
1. Clone the repository
2. Run `flutter pub get` to install dependencies
3. Configure Firebase in `lib/firebase_options.dart`
4. Add your Gemini API key in `lib/services/gemini_service.dart`
5. Run the app with `flutter run`

### Running Tests
```bash
# Run all tests
flutter test

# Run tests with coverage
flutter test --coverage
```

## Documentation

For detailed documentation, please refer to the files in the `docs/` directory:
- [Project Summary](docs/PROJECT_SUMMARY.md)
- [Implementation Status](docs/IMPLEMENTATION_STATUS.md)
- [Manual Testing Guide](docs/MANUAL_TESTING_GUIDE.md)
- [Troubleshooting Guide](docs/TROUBLESHOOTING_GUIDE.md)
- [Security Documentation](docs/SECURITY.md)

## Contributing

1. Fork the repository
2. Create a feature branch
3. Commit your changes
4. Push to the branch
5. Create a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Contact

For support or inquiries, please open an issue on the GitHub repository.