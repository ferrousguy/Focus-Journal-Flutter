# Focus Journal for Flutter - Complete with Adapty Integration

**Focus Journal** is a simple journaling app that demonstrates how to implement subscription management with Adapty. Users can create journal entries for free, but premium features like viewing entry history are protected behind a subscription paywall powered by Adapty.

## Table of Contents

1. [Project Overview](#project-overview)
2. [Prerequisites](#prerequisites)
3. [Getting Started](#getting-started)
4. [Project Structure](#project-structure)
5. [Adapty Integration](#adapty-integration)
6. [Building for iOS](#building-for-ios)
7. [Running the Example](#running-the-example)
8. [Features](#features)

### Key Features

- **Free functionality**: Users can create and save journal entries
- **Premium features**: Entry history viewing requires subscription
- **Real subscription processing**: Powered by Adapty SDK
- **Production-ready paywall**: Native Adapty paywall integration
- **Cross-platform**: Supports both iOS and Android

## Prerequisites

- **Flutter SDK** (3.8.1 or later)
- **Dart** (compatible with Flutter version)
- **Xcode** (for iOS development)
- **Android Studio** (for Android development)
- **Adapty account** with configured products and paywalls

## Getting Started

1. **Clone or download this project**

2. **Configure Adapty SDK Key**

   Open `lib/Constants.dart` and replace the placeholder with your actual Adapty SDK key:

   ```dart
   class AppConstants {
     static const String apiKey = "API key goes here";
     static const String accessLevelId = "premium";
     static const String placementId = "on_tap_history";
   }
   ```

3. **Install Flutter dependencies**

   ```bash
   flutter pub get
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

**Important**: The app will not function properly until you add your Adapty SDK key in `Constants.dart`.

## Project Structure

```
lib/
├── constants.dart              # Adapty configuration (API key, placement ID, access level)
├── main.dart                  # App entry point with Adapty SDK initialization
├── models/
│   └── journal_entry.dart     # Journal entry data model
├── providers/
│   └── profile_manager.dart   # State management for premium status and entries
└── views/
    ├── home_view.dart         # Main journal entry screen
    ├── history_view.dart      # Premium feature - entry history
    └── paywall_view.dart      # Adapty-powered subscription paywall
```

## Adapty Integration

This app demonstrates several key Adapty SDK features:

### 1. SDK Initialization

- Adapty SDK is initialized in `main.dart` using your API key
- Profile update listeners are configured for real-time subscription status

### 2. Premium Access Control

- Uses Adapty access levels to control premium feature access
- Profile manager automatically updates when subscription status changes

### 3. Native Paywall

- `PaywallView` implements a complete Adapty paywall
- Fetches products from your Adapty dashboard configuration
- Handles purchase flow and restoration

### 4. Purchase Processing

- Real purchase transactions through App Store/Google Play
- Automatic receipt validation via Adapty
- Proper error handling and user feedback

## Building for iOS

Quick steps:

1. Install Xcode and Flutter
2. Connect your iOS device
3. Open `ios/Runner.xcworkspace` in Xcode
4. Configure code signing with your Apple Developer account
5. Build and run on device

## Running the Example

### Development

```bash
# Run on connected device or simulator
flutter run

# Run with specific device
flutter run -d [device-id]

# Hot reload during development
# Press 'r' in terminal while app is running
```

### Testing the Subscription Flow

1. **Launch the app** - Ensure your Adapty SDK key is configured
2. **Add journal entries** - Basic functionality available to all users
3. **Tap "View History"** - Triggers the premium access check
4. **Complete subscription flow**:
   - Non-premium users see the Adapty paywall
   - Choose a subscription plan and complete purchase
   - Premium access is granted automatically
   - History view becomes accessible
5. **Test purchase restoration**:
   - Use "Restore Purchases" button in paywall
   - Previous purchases are restored automatically

### Debugging

- Use `flutter doctor` to verify development environment
- Check Flutter console for Adapty SDK logs
- Verify your Adapty dashboard configuration matches the app constants
- For iOS issues, check Xcode console output

## Features

### ✅ Production-Ready Features

- **Real subscription processing** via Adapty SDK
- **Native paywall implementation** with product fetching
- **Premium access control** using Adapty access levels
- **Purchase restoration** functionality
- **Cross-platform support** (iOS/Android)
- **Error handling** for network and purchase failures
- **Clean architecture** following Flutter best practices

### Adapty Dashboard Requirements

This app expects your Adapty dashboard to have:

- A placement with ID `"on_tap_history"`
- An access level with ID `"premium"`
- Configured subscription products
- Active paywall configuration

## Learn More

- [Adapty Documentation](https://adapty.io/docs)
- [Adapty Flutter SDK Guide](https://adapty.io/docs/sdk-installation-flutter)
- [Flutter Documentation](https://docs.flutter.dev/)
- [App Store Connect Help](https://developer.apple.com/help/app-store-connect/)
