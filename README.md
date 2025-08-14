# Focus Journal for Flutter - Starter Version

This is the starter version of the Focus Journal app, designed for developers who want to learn how to integrate subscription management into their Flutter apps. This version contains **no subscription management SDK** and uses a simple mock purchase flow to demonstrate the app structure and user experience.

## Table of Contents
1. [Project Overview](#project-overview)
2. [Prerequisites](#prerequisites)
3. [Getting Started](#getting-started)
4. [Project Structure](#project-structure)
5. [Mock Purchase Flow](#mock-purchase-flow)
6. [Building for iOS](#building-for-ios)
7. [Running the Example](#running-the-example)
8. [Next Steps](#next-steps)

## Project Overview

**Focus Journal** is a simple journaling app that lets users log daily entries and view their history. This starter version demonstrates a "freemium" model structure where premium features are gated behind a subscription, but uses a mock purchase dialog instead of real payment processing.

### Key Features
- **Free functionality**: Users can create and save journal entries
- **Premium feature**: Viewing journal history is locked behind a "premium subscription"
- **Mock purchase flow**: Simple dialog-based subscription simulation
- **Clean architecture**: Structured to easily integrate real subscription management

## Prerequisites

- **Flutter SDK** (3.8.1 or later)
- **Dart** (compatible with Flutter version)
- **Xcode** (for iOS development)
- **Android Studio** (for Android development)

## Getting Started

1. **Clone or download this project**

2. **Install Flutter dependencies**
   ```bash
   flutter pub get
   ```

3. **Run the app**
   ```bash
   flutter run
   ```

That's it! No additional configuration is needed for the starter version.

## Project Structure

```
lib/
├── constants.dart              # Configuration constants (placeholder for subscription SDK)
├── main.dart                  # App entry point (no subscription SDK initialization)
├── models/
│   └── journal_entry.dart     # Journal entry data model
├── providers/
│   └── profile_manager.dart   # State management for premium status and entries
└── views/
    ├── home_view.dart         # Main journal entry screen with mock purchase dialog
    └── history_view.dart      # Premium feature - entry history
```

## Mock Purchase Flow

This starter version demonstrates the subscription flow without real payment processing:

### 1. Free Features
- Users can create and save journal entries
- All basic functionality is available immediately

### 2. Premium Feature Gate
- Tapping "View History" triggers the premium flow
- Non-premium users see a mock purchase dialog

### 3. Mock Purchase Dialog
- Shows subscription benefits and pricing concept
- Presents "Not Now" and "Subscribe" options
- No real payment processing occurs

### 4. Mock Purchase Success
- Choosing "Subscribe" immediately grants premium access
- Shows success message via snackbar
- User is automatically navigated to history view
- History button text updates to show access granted

### 5. Premium Status Persistence
- Premium status is maintained throughout the app session
- History view becomes accessible for subsequent taps

## Building for iOS

For detailed iOS build instructions, see [iOS_BUILD_INSTRUCTIONS.md](iOS_BUILD_INSTRUCTIONS.md).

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

### Testing the Mock Flow

1. **Launch the app** - Should start immediately with no setup required
2. **Add journal entries** - Basic functionality available to all users
3. **Tap "View History"** - Should show mock purchase dialog for non-premium users
4. **Test mock purchase flow**:
   - Tap "Subscribe" in the dialog
   - Verify success snackbar appears
   - Verify automatic navigation to history view
   - Verify history button text updates
5. **Test purchase cancellation**:
   - Restart the app to reset premium status
   - Tap "View History" again
   - Tap "Not Now" in the dialog
   - Verify dialog dismisses and user stays on home view

### Debugging

- Use `flutter doctor` to verify development environment
- Check Flutter console for any runtime errors
- For iOS issues, check Xcode console output

## Key Features Demonstrated

- ✅ Clean app architecture for subscription integration
- ✅ Premium feature gating mechanism
- ✅ Mock purchase flow simulation  
- ✅ State management for premium status
- ✅ User experience patterns for subscription apps
- ✅ Cross-platform Flutter implementation (iOS/Android ready)

## Next Steps

This starter version is designed to be converted to use a real subscription management SDK. Popular options include:

- **Adapty** - Advanced subscription analytics and paywall management
- **RevenueCat** - Cross-platform subscription infrastructure
- **Native SDKs** - Platform-specific subscription handling

### Integration Points

The code is structured with clear integration points:

1. **`lib/constants.dart`** - Add your SDK configuration
2. **`lib/main.dart`** - Initialize your subscription SDK
3. **`lib/providers/profile_manager.dart`** - Replace mock methods with SDK calls
4. **`lib/views/home_view.dart`** - Replace mock dialog with real paywall

## Learn More

- [Flutter Documentation](https://docs.flutter.dev/)
- [Flutter In-App Purchase Guide](https://docs.flutter.dev/development/packages-and-plugins/developing-packages)
- [App Store Connect Help](https://developer.apple.com/help/app-store-connect/)
