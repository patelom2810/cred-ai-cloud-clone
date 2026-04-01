# CRED Clone — Flutter App

A high-fidelity Flutter clone of the **CRED** app — India's premium credit card bill payment and rewards platform. Built with a sleek dark aesthetic, smooth animations, and a complete onboarding-to-dashboard user flow.

---

## 📱 Screenshots & APK

Pre-built APKs are available in the [`CRED_App_APKs/`](./CRED_App_APKs/) directory.

---

## ✨ Features

- **Splash Screen** — Animated brand entry with CRED logo
- **Onboarding Flow** — Multi-step user registration:
  - Phone number entry with OTP verification
  - PAN card input
  - Date of Birth picker
  - Credit card details form
  - UPI setup screen
- **Credit Score Screen** — Animated circular score gauge with a premium dark UI
- **Low Score Screen** — Contextual guidance for users with low credit scores
- **Dashboard** — Full-featured home screen with:
  - Credit score summary
  - CRED brand logo widget
  - Money Matters section
  - Payment and rewards shortcuts
- **AI Credit Coach** — Interactive credit health report with charts and status cards
- **Spend Analyzer** — Visual breakdown of spending categories
- **QR Scan Screen** — In-app QR code scanner
- **Payment Details Screen** — Bill payment flow with transaction details

---

## 🗂️ Project Structure

```
credclone/
├── lib/
│   ├── main.dart                   # App entry point, theme config
│   ├── screens/
│   │   ├── splash_screen.dart
│   │   ├── welcome_screen.dart
│   │   ├── phone_screen.dart
│   │   ├── otp_screen.dart
│   │   ├── pan_screen.dart
│   │   ├── dob_screen.dart
│   │   ├── card_details_screen.dart
│   │   ├── upi_setup_screen.dart
│   │   ├── score_screen.dart
│   │   ├── low_score_screen.dart
│   │   ├── dashboard_screen.dart
│   │   ├── ai_credit_coach_screen.dart
│   │   ├── spend_analyzer_screen.dart
│   │   ├── payment_details_screen.dart
│   │   └── qr_scan_screen.dart
│   └── widgets/
│       └── brand_logo.dart         # CRED brand logo widget
├── assets/
│   └── images/                     # App image assets
├── test/
│   └── widget_test.dart            # UI rendering test suite
├── CRED_App_APKs/                  # Pre-built APK files
├── pubspec.yaml
└── analysis_options.yaml
```

---

## 🚀 Getting Started

### Prerequisites

- [Flutter SDK](https://flutter.dev/docs/get-started/install) `>=3.11.0`
- Dart SDK `^3.11.0`
- Android Studio / Xcode (for emulator or physical device)

### Installation

```bash
# 1. Clone the repository
git clone https://github.com/your-username/credclone.git
cd credclone

# 2. Install dependencies
flutter pub get

# 3. Run on a connected device or emulator
flutter run
```

### Build APK (Android)

```bash
flutter build apk --release
```

The output APK will be at `build/app/outputs/flutter-apk/app-release.apk`.

### Build for iOS

```bash
flutter build ios --release
```

> Requires a Mac with Xcode installed and a valid Apple Developer account.

---

## 📦 Dependencies

| Package | Version | Purpose |
|---|---|---|
| `flutter` | SDK | Core framework |
| `google_fonts` | ^8.0.2 | Premium typography |
| `intl` | ^0.20.2 | Date & number formatting |
| `cupertino_icons` | ^1.0.8 | iOS-style icons |

---

## 🧪 Testing

The project includes a consolidated UI rendering test suite that tests 6 core screens and prints a formatted ASCII summary report on completion.

```bash
flutter test
```

**Screens tested:**
1. `SplashScreen`
2. `DashboardScreen`
3. `UpiSetupScreen`
4. `SpendAnalyzerScreen`
5. `LowScoreScreen`
6. `AiCreditCoachScreen`

**Sample test output:**

```
┌──────────────────────┬────────────────────────────┐
│ Metric               │ Value                      │
├──────────────────────┼────────────────────────────┤
│ Start Time           │ 2026-03-30 14:00:00        │
│ End Time             │ 2026-03-30 14:00:03        │
│ Total Tests Executed │ 6                          │
│ Passed               │ 6                          │
│ Failed               │ 0                          │
│ Total Time Taken     │ ~3.12 seconds              │
│ Result               │ ✅ ALL TESTS PASSED         │
└──────────────────────┴────────────────────────────┘
```

---

## 🎨 Design System

| Property | Value |
|---|---|
| **Theme** | Dark Mode |
| **Background** | `#000000` (Pure Black) |
| **Primary Color** | `#FFFFFF` (White) |
| **Typography** | Google Fonts (via `google_fonts`) |
| **Orientation** | Portrait only |

---

## 📁 Assets

| File | Description |
|---|---|
| `arch_bg.jpeg` | Architectural background image |
| `welcom.png` | Welcome screen hero image |
| `beg.png` | Onboarding illustration |
| `car.png` | Card/vehicle illustration |
| `cblack.png` | CRED logo (black variant) |
| `cwhite.png` | CRED logo (white variant) |

---

## ⚠️ Disclaimer

This project is built **purely for educational and portfolio purposes**. It is not affiliated with, endorsed by, or connected to **CRED** (Dreamplug Technologies Pvt. Ltd.) in any way. All brand references are used solely to demonstrate UI/UX replication skills.

---

## 📄 License

This project is open source and available under the [MIT License](LICENSE).
