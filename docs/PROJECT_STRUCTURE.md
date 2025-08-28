# WealthStats - Project Structure Summary

This document provides a comprehensive overview of the organized project structure for WealthStats.

## Root Directory

```
wealthstats-flutter/
├── android/                 # Android platform specific code
├── assets/                  # Static assets (images, fonts, etc.)
├── demo/                    # Demo files and HTML prototypes
│   ├── index.html
│   └── wealthstats_demo.html
├── docs/                    # Documentation files
│   ├── GETTING_STARTED.md
│   ├── PROJECT_OVERVIEW.md
│   └── [Additional documentation files]
├── lib/                     # Main Dart source code
│   ├── main.dart           # App entry point
│   ├── models/             # Data models
│   ├── providers/          # State management
│   ├── screens/            # UI screens
│   ├── services/            # External services
│   ├── utils/              # Utility functions
│   └── widgets/            # Custom widgets
├── scripts/                # Utility scripts
│   ├── quick_start.sh
│   └── [Additional scripts]
├── test/                   # Unit tests
├── web/                    # Web platform specific code
├── .gitignore              # Git ignore file
├── analysis_options.yaml   # Dart analysis options
├── pubspec.lock            # Locked dependencies
├── pubspec.yaml            # Project dependencies
├── README.md               # Main project documentation
├── LICENSE                 # License file
└── wealthstats.iml         # IntelliJ IDEA module file
```

## Detailed Directory Structure

### `/android/`
Contains Android-specific configuration and native code:
- `app/` - Main application code
- `build.gradle` - Android build configuration
- Platform-specific resources and manifests

### `/assets/`
Static resources used throughout the application:
- Images (icons, logos, illustrations)
- Fonts (custom typography)
- Data files (JSON, CSV for initial data)

### `/demo/`
HTML prototypes and demonstration files:
- `index.html` - Main landing page prototype
- `wealthstats_demo.html` - Interactive demo showcase

### `/docs/`
Comprehensive project documentation:
- `GETTING_STARTED.md` - Quick start guide for new developers
- `PROJECT_OVERVIEW.md` - High-level project description and vision
- Technical specifications and implementation details
- User manuals and API documentation
- Design documents and architecture diagrams

### `/lib/` (Main Source Code)
Organized following Flutter best practices:

#### `/lib/models/`
Data models representing core entities:
- `user_profile.dart` - User information and preferences
- `transaction.dart` - Financial transactions (income/expense)
- `investment.dart` - Investment tracking records
- `financial_goal.dart` - Financial objectives and milestones
- `advice.dart` - AI-generated financial recommendations
- `user_data.dart` - Aggregate user financial data

#### `/lib/providers/`
State management using Provider pattern:
- `auth_provider.dart` - Authentication state and methods
- `finance_provider.dart` - Financial data management
- `theme_provider.dart` - UI theme switching

#### `/lib/screens/`
Complete UI screens for different functionalities:
- `splash_screen.dart` - Initial loading screen
- `onboarding_screen.dart` - User introduction flow
- `signin_screen.dart` - Authentication interface
- `signup_screen.dart` - User registration
- `home_screen.dart` - Main application navigator
- `dashboard_screen.dart` - Financial overview with statistical insights
- `transactions_screen.dart` - Income/expense tracking
- `investments_screen.dart` - Portfolio management
- `financial_goals_screen.dart` - Goal setting and tracking
- `advisor_screen.dart` - AI-powered statistical advisory
- `chatbot_screen.dart` - Conversational AI assistant
- `analytics_screen.dart` - Advanced statistical analysis
- `profile_screen.dart` - User settings and preferences

#### `/lib/services/`
External service integrations:
- `auth_service.dart` - Authentication implementation
- `gemini_service.dart` - Google Gemini AI integration
- `firebase_service.dart` - Firebase backend connectivity
- `local_storage_manager.dart` - Hive local database management
- `secure_data_manager.dart` - Encrypted data handling
- `biometric_auth.dart` - Biometric authentication support

#### `/lib/utils/`
Helper functions and utilities:
- `constants.dart` - Global constants and theme definitions
- `formatter.dart` - Data formatting functions
- `financial_calculations.dart` - Statistical and financial formulas

#### `/lib/widgets/`
Reusable custom UI components:
- `financial_card.dart` - Standard financial metric display
- `portfolio_pie_chart.dart` - Investment allocation visualization
- `progress_chart.dart` - Goal progress tracking

#### `/lib/main.dart`
Application entry point with:
- Provider setup
- Routing configuration
- Theme initialization
- Error boundary implementation

### `/scripts/`
Development and deployment automation:
- `quick_start.sh` - One-command setup and run
- Build scripts for different platforms
- Testing automation utilities
- Code generation helpers

### `/test/`
Unit and integration tests:
- `*_test.dart` - Individual component tests
- Mock data and fixtures
- Test utilities and helpers

### `/web/`
Web-specific configuration:
- `index.html` - Main web entry point
- Assets and manifest files
- Service workers for PWA support

## Configuration Files

### `pubspec.yaml`
Project dependencies and metadata:
- Flutter SDK requirements
- External package dependencies
- Asset and font declarations
- Build configuration

### `analysis_options.yaml`
Dart code analysis rules:
- Linting preferences
- Style guide enforcement
- Error prevention rules

### `.gitignore`
Version control exclusions:
- Build artifacts
- IDE configuration files
- Sensitive credentials
- Temporary files

## Best Practices Implemented

### Code Organization
1. **Separation of Concerns**: Clear division between UI, business logic, and data layers
2. **Consistent Naming**: Standardized file and variable naming conventions
3. **Modular Structure**: Feature-based organization for easy maintenance
4. **Scalable Architecture**: Designed to accommodate future enhancements

### Development Workflow
1. **Documentation First**: Comprehensive guides for all major components
2. **Automated Scripts**: Streamlined setup and deployment processes
3. **Testing Ready**: Structured for comprehensive test coverage
4. **Cross-Platform Ready**: Configured for Android, iOS, and Web deployment

### Security and Compliance
1. **Data Protection**: Encryption-ready architecture
2. **Privacy Focused**: Minimal data collection principles
3. **Secure Storage**: Encrypted local data management
4. **Authentication Ready**: Multiple sign-in options

## Getting Started Quickly

1. **Explore Documentation**: Start with `docs/GETTING_STARTED.md`
2. **Run Setup Script**: Execute `scripts/quick_start.sh`
3. **Review Source Code**: Examine `lib/main.dart` for entry point
4. **Check Dependencies**: Review `pubspec.yaml` for required packages
5. **Run Tests**: Validate installation with `flutter test`

This organized structure ensures the WealthStats project is maintainable, scalable, and developer-friendly while implementing advanced personal finance management features with statistical analytics and AI-powered insights.