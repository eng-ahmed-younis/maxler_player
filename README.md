<div align="center">

  <img src="assets/images/app_icon.png" alt="Maxler Player Logo" width="128" height="128" />

  # MAXLER PLAYER

  **Next-Generation, Privacy-First Local Media Engine for Android & iOS**

  [![Flutter](https://img.shields.io/badge/Flutter-3.13.2+-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
  [![Dart](https://img.shields.io/badge/Dart-3.13.2+-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
  [![State Management](https://img.shields.io/badge/State-Flutter__Bloc_v9-8B5CF6?style=for-the-badge&logo=bloc&logoColor=white)](https://pub.dev/packages/flutter_bloc)
  [![Architecture](https://img.shields.io/badge/Architecture-Clean__Architecture-00C853?style=for-the-badge)](https://flutter.dev)
  [![Localization](https://img.shields.io/badge/i18n-EN__%7C__AR_(RTL)-FFAB00?style=for-the-badge&logo=translate&logoColor=white)](https://flutter.dev)
  [![License](https://img.shields.io/badge/License-MIT-blue.style=for-the-badge)](LICENSE)

  ---

  *Experience your music and videos with bit-perfect fidelity, zero lag, and complete offline privacy.*

</div>

<br/>

## 📖 Overview

**Maxler Player** is a premium, high-performance offline media engine designed for users who demand uncompromised privacy, bit-perfect audio, and ultra-smooth video playback. Built with **Flutter**, **Clean Architecture**, and **BLoC State Management**, Maxler Player indexes local files instantly without sending a single byte to the cloud.

With a dark luxury aesthetic highlighted by refined gold accents, Maxler Player delivers a modern, distraction-free media experience optimized for portrait, edge-to-edge screens.

---

## ✨ Key Features & Capabilities

### 🎵 **High-Fidelity Audio Engine**
- **Bit-Perfect Local Playback:** Native decoding support for lossless and compressed formats including **FLAC**, **WAV**, **MP3**, and **AAC**.
- **Instant Indexing:** Fast local media scanning that reads tags and album art directly from device storage.

### 🎬 **Ultra-Smooth Video Engine**
- **Zero-Lag Hardware Decoding:** Handles high-framerate local video files smoothly with optimized frame synchronization.
- **Gesture Controls:** One-handed touch gestures for seamless playback adjustment.

### 🔒 **100% Offline & Privacy-Guaranteed**
- **Zero Cloud Uploads:** No remote data sync, background daemons, or remote file transfers.
- **No Telemetry or Tracking:** 100% free of analytics SDKs, user tracking, or listening behavior surveillance.
- **Granular Permissions Flow:** Users retain full control over media access with optional offline demo exploration mode.

### 🎨 **Luxury Dark UI & Adaptive System Design**
- **Material 3 Foundation:** Custom theme extension system (`AppThemeColors`) featuring a dark surface theme with rich gold accents (`#E5A93C`).
- **Screen Adaptation:** Fully responsive layout scaled with `flutter_screenutil` (412x892 base design canvas).
- **Edge-to-Edge Experience:** Native system bar styling (`SystemUiOverlayStyle`) matching system status and navigation bars.

### 🌍 **Native Multi-Language (i18n) & RTL**
- **English & Arabic Support:** Built-in localization (`app_en.arb`, `app_ar.arb`) with automatic RTL/LTR layout transitions.
- **Dynamic Language Switching:** Instant language updates managed via `AppCubit` without requiring app restarts.

---

## 📐 Application Architecture & Flow

Maxler Player follows **Clean Architecture** principles separating Presentation, Business Logic (BLoC/Cubit), and Infrastructure services.

### 🔀 User Onboarding & Permission Workflow

```mermaid
flowchart TD
    A[🚀 Splash Screen] -->|Initialization & Checks| B{Has Completed Onboarding?}
    B -->|No| C[📱 Onboarding Flow]
    B -->|Yes| D{Has Media Permission?}
    C -->|Page 1: Audio| C1[Music Always With You]
    C -->|Page 2: Video| C2[Instant Local Video]
    C -->|Page 3: Privacy| C3[100% Private & Offline]
    C3 -->|Complete / Skip| D
    D -->|No| E[🔒 Permission Screen]
    D -->|Yes| F[🏠 Home Screen]
    E -->|Grant Access / Skip| F
```

### 🏗️ Clean Layer Architecture

```mermaid
graph TD
    subgraph Presentation Layer
        UI[Widgets / Screens]
        BLOC[BLoC / Cubit States & Side Effects]
    end

    subgraph Service Layer
        NAV[GoRouter Navigation]
        DI[GetIt / Injectable Locator]
        PERM[Permission Manager]
    end

    subgraph Data & Core Layer
        STORAGE[Async Local Storage]
        THEME[AppThemeColors & Styles]
        L10N[AppLocalizations EN/AR]
    end

    UI -->|Events| BLOC
    BLOC -->|State & Side Effects| UI
    BLOC --> STORAGE
    BLOC --> PERM
    UI --> NAV
    DI -->|Injects| BLOC
    DI -->|Injects| STORAGE
```

---

## 📂 Project Structure

```
maxler_player/
├── assets/                     # App icons, onboarding illustrations, permission banners
│   └── images/
├── lib/
│   ├── app/                    # Root Application Widget & Global Cubits
│   │   ├── cubit/              # AppCubit (Theme, Language, App State)
│   │   └── maxler_app.dart     # MaterialApp.router configuration
│   ├── core/                   # Core infrastructure, theme, l10n, and services
│   │   ├── constants/          # Asset paths & Storage key constants
│   │   ├── l10n/               # ARB files (app_en.arb, app_ar.arb) & generated code
│   │   ├── service/            # DI (GetIt/Injectable), Router (GoRouter), Storage, Permissions
│   │   ├── theme/              # Material 3 Theme, AppColors, and SystemBar styles
│   │   └── utils/              # Extensions, side-effect handles, default values
│   ├── features/               # Feature-based modular structure
│   │   ├── home/               # Home screen & dashboard
│   │   ├── on_board/           # 3-Step Onboarding experience (Pages, Bloc, Widgets)
│   │   ├── permissions/        # Storage Permission request & Granular explanations
│   │   └── splash/             # Splash screen with animated progress & routing checks
│   └── main.dart               # Main entrypoint & SystemChrome configuration
├── pubspec.yaml                # Project manifest & dependency declarations
└── l10n.yaml                   # Localization generator configuration
```

---

## 🛠️ Tech Stack & Key Libraries

| Category | Package | Description |
| :--- | :--- | :--- |
| **Framework** | [Flutter SDK](https://flutter.dev) `^3.13.2` | Multi-platform framework |
| **State Management** | [flutter_bloc](https://pub.dev/packages/flutter_bloc) `^9.1.1` | Predictable, reactive state management |
| **Routing** | [go_router](https://pub.dev/packages/go_router) `^18.0.1` | Declarative URL-based navigation |
| **Dependency Injection**| [get_it](https://pub.dev/packages/get_it) + [injectable](https://pub.dev/packages/injectable) | Service locator and code generation |
| **Local Storage** | [shared_preferences](https://pub.dev/packages/shared_preferences) `^2.5.5` | Key-value async local storage |
| **Permissions** | [permission_handler](https://pub.dev/packages/permission_handler) `^13.0.2` | Cross-platform permission handling |
| **UI Responsiveness** | [flutter_screenutil](https://pub.dev/packages/flutter_screenutil) `^5.9.3` | Dynamic screen sizing & typography |
| **Localization** | `flutter_localizations` + `intl` | Native ARB-based i18n support |
| **Code Generation** | `build_runner` + `injectable_generator` | Automated compile-time code generation |

---

## 🚀 Getting Started & Setup Guide

### Prerequisites
- **Flutter SDK:** `>=3.13.2`
- **Dart SDK:** `>=3.13.2`
- **Android Studio** or **VS Code** with Flutter extensions installed
- **Android SDK:** API Level 21+ (for Android builds)

### 1. Clone the Repository
```bash
git clone https://github.com/your-username/maxler_player.git
cd maxler_player
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Generate Code Dependencies
Maxler Player uses `injectable_generator` for dependency injection and native localization tools:

```bash
# Generate Dependency Injection bindings
dart run build_runner build --delete-conflicting-outputs

# Generate Localization files (if modified)
flutter gen-l10n
```

### 4. Run Launcher Icons Generator (Optional)
```bash
dart run flutter_launcher_icons
```

### 5. Run the Application
```bash
# Run on connected device or emulator
flutter run
```

---

## 🌐 Internationalization (i18n)

Maxler Player supports **English** and **Arabic** out of the box.

To add new strings or update existing translations:
1. Edit `/lib/core/l10n/app_en.arb` for English strings.
2. Edit `/lib/core/l10n/app_ar.arb` for Arabic translations.
3. Run `flutter gen-l10n` to update generated localizations.

Languages can be switched programmatically via `AppCubit`:
```dart
// Example: Change language to Arabic
context.read<AppCubit>().setLanguage(AppLanguage.arabic);
```

---

## 🎨 Theme & Customization

Maxler Player features a luxury dark theme system:

```dart
// Accessing theme colors anywhere in widget tree:
final appColors = context.appColors;

// Using theme extensions
Container(
  color: appColors.surfaceContainerLow,
  child: Text(
    'Maxler Player',
    style: TextStyle(color: appColors.primaryGold),
  ),
);
```

Key Brand Colors:
- **Primary Gold Accent:** `#E5A93C`
- **Dark Surface:** `#151411`
- **Deep Background:** `#0F0F0F`

---

## 📄 License

This project is released under the **MIT License**. See [LICENSE](LICENSE) for more details.

---

<div align="center">

  **Maxler Player — Power, Precision & Absolute Privacy.**
  
  Made with ❤️ using Flutter & Dart

</div>
