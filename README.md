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

### 🎵 **High-Fidelity Audio Engine (`just_audio` & `audio_session`)**
- **Bit-Perfect Local Playback:** Native decoding support for lossless and compressed formats including **FLAC**, **WAV**, **MP3**, and **AAC**.
- **Full Player Screen & Queue:** Dedicated full-screen player ([`NowPlayingScreen`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/now_playing_screen.dart)) featuring vinyl art display, real-time progress bar, volume slider, next/previous track controls, and swipeable queue.
- **DSP & EQ Sheets:** Built-in modal bottom sheets for **10-Band Graphic EQ**, **Sleep Timer**, **Track Options**, and **Lyrics**.
- **Marquee Ticker Text:** Auto-scrolling title in [`MainMiniPlayer`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/main/widgets/main_mini_player.dart) during active playback.
- **Advanced Audio Sorting:** Custom sorting by **Date Added**, **Title (A-Z)**, **Artist**, **Album**, **Duration**, and **File Size** in **Ascending** or **Descending** order via [`AudioSortBottomSheet`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/home/screens/widgets/audio_sort_bottom_sheet.dart).
- **Acoustic Frequency Test Generator:** Built-in 1kHz sine wave generator for testing DAC hardware and audio outputs.

### 🎬 **Ultra-Smooth Video Engine (`video_player`)**
- **Zero-Lag Hardware Decoding:** Handles high-framerate local video files smoothly with optimized frame synchronization.
- **Fullscreen Video Player:** Dedicated video player screen ([`VideoPlayerScreen`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/videos/video_player_screen.dart)) with touch controls, progress bar scrubber, and play/pause toggles.

### ⚡ **Instant Pre-Warming & Performance Optimizations**
- **Background Media Pre-Loading:** Media scanning is pre-warmed during `SplashScreen` launch, caching track and video metadata in memory for **instant 0ms loading**.
- **Background Isolate Offloading (`compute`):** Heavy array sorting and metadata parsing execute off the UI thread in background Isolates, preserving smooth 60/120 FPS animations.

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

Maxler Player follows **Clean Architecture** principles separating Presentation, Domain Use Cases, Data Sources, and Infrastructure services.

### 🔀 User Onboarding & Permission Workflow

```mermaid
flowchart TD
    A[🚀 Splash Screen] -->|Initialization & Media Pre-Load| B{Has Completed Onboarding?}
    B -->|No| C[📱 Onboarding Flow]
    B -->|Yes| D{Has Media Permission?}
    C -->|Page 1: Audio| C1[Music Always With You]
    C -->|Page 2: Video| C2[Instant Local Video]
    C -->|Page 3: Privacy| C3[100% Private & Offline]
    C3 -->|Complete / Skip| D
    D -->|No| E[🔒 Permission Screen]
    D -->|Yes| F[🏠 Main Shell & Tabs]
    E -->|Grant Access / Skip| F
```

### 🏗️ Clean Layer Architecture (`features/home/`)

```mermaid
graph TD
    subgraph Presentation Layer
        UI[MainScreen / HomeScreen / MusicScreen / VideosScreen / NowPlayingScreen]
        BLOC[HomeBloc States & Events]
    end

    subgraph Domain Use Cases
        UC1[GetAudioTracksUseCase]
        UC2[GetVideoFilesUseCase]
        UC3[SearchMediaUseCase]
        UC4[GetRecentMediaUseCase]
        UC5[GetMediaCountsUseCase]
    end

    subgraph Data & Service Layer
        REPO[HomeRepositoryImpl]
        DS[HomeLocalDataSource]
        MEDIA[LocalMediaService / OnAudioQuery / PhotoManager]
        AUDIO[AudioPlayerService / just_audio]
    end

    UI -->|Dispatches Events| BLOC
    BLOC -->|Executes| UC1
    BLOC -->|Executes| UC2
    BLOC -->|Executes| UC3
    BLOC -->|Executes| UC4
    BLOC -->|Executes| UC5
    UC1 & UC2 & UC3 & UC4 & UC5 --> REPO
    REPO --> DS
    DS --> MEDIA
    BLOC --> AUDIO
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
│   │   ├── constants/          # Asset paths, Storage keys, and Sort Enums
│   │   ├── l10n/               # ARB files (app_en.arb, app_ar.arb) & generated code
│   │   ├── service/            # DI, Router, Storage, Permissions, AudioPlayer Service
│   │   ├── theme/              # Material 3 Theme, AppColors, and SystemBar styles
│   │   └── utils/              # Extensions, side-effect handles, default values
│   ├── features/               # Feature-based modular structure
│   │   ├── home/               # Clean Architecture (Data, Domain, Screens/Bloc/Widgets)
│   │   ├── main/               # App Shell Container (MainScreen, TopBar, NavBar, MiniPlayer)
│   │   ├── music/              # Music Library Tab Screen
│   │   ├── videos/             # Videos Deck & Fullscreen Video Player Screen
│   │   ├── player/             # Now Playing Fullscreen Screen & Modal Bottom Sheets
│   │   ├── playlists/          # Playlists, Smart Crates & M3U Import Screen
│   │   ├── settings/           # Audio DSP, EQ, Language & Theme Settings
│   │   ├── on_board/           # 3-Step Onboarding experience
│   │   ├── permissions/        # Storage Permission request flow
│   │   └── splash/             # Splash screen with pre-loading & routing checks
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
| **Audio Engine** | [just_audio](https://pub.dev/packages/just_audio) `^0.9.46` | High-performance audio player |
| **Audio Session** | [audio_session](https://pub.dev/packages/audio_session) `^0.1.25` | Audio focus and hardware routing |
| **Video Engine** | [video_player](https://pub.dev/packages/video_player) `^2.9.2` | Native video playback |
| **Media Scanning** | [on_audio_query](https://pub.dev/packages/on_audio_query) + [photo_manager](https://pub.dev/packages/photo_manager) | Local media file indexing |
| **Local Storage** | [shared_preferences](https://pub.dev/packages/shared_preferences) `^2.5.5` | Key-value async local storage |
| **Permissions** | [permission_handler](https://pub.dev/packages/permission_handler) `^12.0.1` | Cross-platform permission handling |
| **UI Responsiveness** | [flutter_screenutil](https://pub.dev/packages/flutter_screenutil) `^5.9.3` | Dynamic screen sizing & typography |
| **Localization** | `flutter_localizations` + `intl` | Native ARB-based i18n support |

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

### 3. Run the Application
```bash
# Run on connected device or emulator
flutter run
```

---

## 📄 License

This project is released under the **MIT License**. See [LICENSE](LICENSE) for more details.

---

<div align="center">

  **Maxler Player — Power, Precision & Absolute Privacy.**
  
  Made with ❤️ using Flutter & Dart

</div>
