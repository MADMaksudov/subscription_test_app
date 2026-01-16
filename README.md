# Premium Subscription App

A Flutter subscription application with a beautiful gold/dark luxury theme, featuring onboarding, paywall, and subscription management screens built with Clean Architecture.

## 📱 Features

### Core Functionality
- **Onboarding Screen**
  - Welcome animation with pulsing gold gradient effects
  - Shimmer text animations
  - Smooth transitions to paywall

- **Dynamic Paywall**
  - Fetches subscription plans from backend API
  - Two subscription tiers (Monthly & Yearly)
  - Real-time plan display with pricing
  - Discount badge for yearly plan (33% savings)
  - Animated card selection
  - Feature list per plan
  - Loading states and error handling

- **Main Subscription Screen**
  - Congratulations animation after purchase
  - Subscription details display (plan name, price, purchase date)
  - Active status indicator
  - Deactivate subscription button (for testing)

- **Smart Navigation**
  - Auto-redirect based on subscription status
  - Onboarding tracking (shown only once)
  - Persistent subscription state

### Technical Features
- **Clean Architecture** - Separation of concerns with Domain, Data, and Presentation layers
- **BLoC Pattern** - State management with flutter_bloc
- **Secure Storage** - Encrypted local storage with flutter_secure_storage
- **Dependency Injection** - GetIt for dependency management
- **HTTP Integration** - Backend API support with mock data fallback
- **Responsive Design** - flutter_screenutil for adaptive layouts
- **Custom Animations** - Gradient animations, transitions, and micro-interactions

## 🎨 Design

- **Theme**: Luxury gold/dark aesthetic
- **Colors**: Gold gradients (#D4AF37, #FFD700) on dark backgrounds (#0D0D0D, #1A1A1A)
- **Animations**: Pulsing gradients, smooth transitions, scale effects
- **Typography**: Bold headlines with elegant spacing
- **UI Elements**: Glassmorphism effects, elevated shadows, rounded corners

## 🏗️ Architecture

### Clean Architecture Layers

```
lib/
├── core/                          # Shared resources
│   ├── constants/                 # API & storage constants
│   ├── theme/                     # App theme & colors
│   └── widgets/                   # Reusable UI components
├── features/
│   ├── onboarding/               # Onboarding feature
│   │   └── presentation/
│   │       ├── pages/
│   │       └── widgets/
│   └── subscription/             # Subscription feature
│       ├── domain/               # Business logic
│       │   ├── entities/         # Core models
│       │   ├── repositories/     # Contracts
│       │   └── usecases/         # Business rules
│       ├── data/                 # Data implementation
│       │   ├── datasources/      # API & storage
│       │   ├── models/           # Data models
│       │   └── repositories/     # Repository implementations
│       └── presentation/         # UI layer
│           ├── bloc/             # State management
│           ├── pages/            # Screens
│           └── widgets/          # Feature widgets
└── config/
    ├── injection/                # Dependency injection
    └── router/                   # Navigation setup
```

### Data Flow

```
UI (Presentation) → BLoC → Use Cases → Repository → Data Sources → Storage/API
```

## 📦 Dependencies

### Core
- `flutter_bloc: ^8.1.6` - State management
- `equatable: ^2.0.5` - Value equality
- `get_it: ^8.0.2` - Dependency injection

### Navigation & UI
- `go_router: ^14.6.2` - Declarative routing
- `flutter_screenutil: ^5.9.3` - Responsive design
- `intl: ^0.19.0` - Date formatting

### Data & Storage
- `flutter_secure_storage: ^9.2.2` - Encrypted local storage
- `http: ^1.2.0` - HTTP requests

## 🚀 Getting Started

### Prerequisites
- Flutter SDK (3.10.3 or higher)
- Dart SDK
- Android Studio / Xcode (for mobile development)

### Installation

1. Clone the repository:
```bash
git clone <repository-url>
cd test_subscription_project
```

2. Install dependencies:
```bash
flutter pub get
```

3. Run the app:
```bash
flutter run
```

### Platform Permissions

The app is configured with internet permissions for both platforms:

**Android** (`android/app/src/main/AndroidManifest.xml`):
```xml
<uses-permission android:name="android.permission.INTERNET" />
```

**iOS** (`ios/Runner/Info.plist`):
```xml
<key>NSAppTransportSecurity</key>
<dict>
    <key>NSAllowsArbitraryLoads</key>
    <true/>
</dict>
```

> **Note**: For production apps with HTTPS backends, consider using `NSExceptionDomains` instead of `NSAllowsArbitraryLoads` for better security.

## 🔧 Configuration

### API Configuration

The app uses mock data by default. To connect to a real backend:

1. Open `lib/core/constants/api_constants.dart`
2. Update the base URL:
```dart
static const String baseUrl = 'https://your-api.com';
```
3. Disable mock mode:
```dart
static const bool useMockData = false;
```

### Mock Subscription Plans

Current mock data includes:
- **Monthly Plan**: $9.99/month
- **Yearly Plan**: $79.99/year (33% discount)

## ⚠️ Important Note: In-App Purchases

### Production Recommendation

**For production apps, it is strongly recommended to use the official `in_app_purchase` package** for handling subscriptions through Google Play Store and Apple App Store:

```yaml
dependencies:
  in_app_purchase: ^3.1.11
```

### Why `in_app_purchase`?

- ✅ Secure payment processing through official stores
- ✅ Automatic subscription management
- ✅ Receipt validation
- ✅ Subscription renewal handling
- ✅ Refund management
- ✅ Cross-platform support (iOS & Android)
- ✅ Compliance with store policies

### Current Implementation

**This app uses a simulated purchase flow** because:
- No Google Play Developer Account available ($25 one-time fee required)
- No Apple Developer Account available ($99/year required)
- Designed for demonstration and testing purposes

**What this means:**
- Purchases are simulated (no real money involved)
- Subscription data is stored locally only
- No server-side validation
- No payment gateway integration
- No subscription auto-renewal

### Migration Path

To implement real in-app purchases:

1. Add `in_app_purchase` package
2. Create products in Google Play Console / App Store Connect
3. Replace `PurchaseSubscription` use case with real purchase logic
4. Add receipt verification
5. Implement subscription status checking
6. Add server-side validation

**Reference**: [Official In-App Purchase Documentation](https://pub.dev/packages/in_app_purchase)

## 🧪 Testing Features

### Deactivate Subscription

The main screen includes a "Deactivate Subscription (Test)" button that:
- Clears the purchased subscription
- Resets onboarding status
- Returns user to onboarding screen
- Allows testing the full flow again

### Test Flow

1. **First Run**: Onboarding → Paywall → Select Plan → Purchase → Main Screen
2. **Subsequent Runs**: Main Screen (direct access)
3. **After Deactivation**: Onboarding → Paywall → Main Screen

## 📱 Screens

### 1. Onboarding
- Welcome message with animated gold shimmer effect
- "Experience Premium Features" subtitle
- Next button to proceed to paywall

### 2. Paywall
- Dynamic subscription plan cards fetched from backend
- Monthly and yearly options
- Plan features display
- Discount badge on yearly plan
- Continue button for purchase

### 3. Main Screen
- Congratulations animation
- Trophy icon with gold gradient
- Subscription details card:
  - Plan name
  - Price
  - Purchase date
- Active subscription status indicator
- Deactivate button (testing only)

## 🔐 Security

- Subscription data encrypted with `flutter_secure_storage`
- Secure key-value storage on iOS (Keychain) and Android (EncryptedSharedPreferences)
- No sensitive data in plain text

## 📊 State Management

### BLoC Pattern

- **SubscriptionBloc**: Manages user's purchased subscription
- **SubscriptionPlansBloc**: Handles fetching available plans

### States

- `Initial` - Initial state
- `Loading` - Data being fetched/processed
- `Loaded` - Data successfully loaded
- `Purchased` - Subscription successfully purchased
- `Empty` - No active subscription
- `Error` - Error occurred

## 🎯 Future Enhancements

- [ ] Integrate `in_app_purchase` for real payments
- [ ] Add subscription auto-renewal logic
- [ ] Implement receipt validation
- [ ] Add restore purchases functionality
- [ ] Server-side subscription validation
- [ ] User account system
- [ ] Multiple payment methods
- [ ] Subscription upgrade/downgrade
- [ ] Free trial support
- [ ] Promotional codes
- [ ] Analytics integration

## 📄 License

This project is created for demonstration purposes.

## 👨‍💻 Development

### Code Quality

- ✅ No linter errors
- ✅ Clean Architecture principles
- ✅ SOLID principles
- ✅ Proper separation of concerns
- ✅ Type-safe code

### Best Practices

- Single Responsibility Principle
- Dependency Injection
- Repository Pattern
- BLoC Pattern for state management
- Responsive design
- Error handling
- Loading states

---

**Note**: This is a demonstration app. For production use, implement proper in-app purchase integration through Google Play and Apple App Store.
