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

**Maxler Player** is a premium, high-performance offline media engine engineered for audio purists and video enthusiasts who demand uncompromised privacy, bit-perfect acoustic fidelity, and ultra-smooth video playback. Built with **Flutter**, **Clean Architecture**, and **BLoC State Management**, Maxler Player indexes local files instantly without uploading or syncing a single byte to the cloud.

Featuring a dark luxury surface aesthetic highlighted by refined gold accents (`#E5A93C`), Maxler Player delivers a modern, distraction-free media experience optimized for portrait, edge-to-edge displays.

---

## ✨ Key Features & Capabilities

### 🎵 **High-Fidelity Audio Engine (`just_audio` & `audio_session`)**
- **Bit-Perfect Local Playback:** Native decoding and playback for uncompressed and compressed formats including **FLAC**, **WAV**, **MP3**, **AAC**, **M4A**, **OGG**, **DSD**, and **APE**.
- **Full Player Screen ([`NowPlayingScreen`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/now_playing_screen.dart)):** Immersive full-screen playback interface with vinyl art card display, audio spec badge (`24-bit / 96kHz`), interactive seek bar, volume slider, next/previous track controls, and swipeable queue.
- **Interactive DSP & Control Bottom Sheets:**
  - 🎛️ **10-Band Graphic EQ Sheet ([`now_playing_eq_sheet.dart`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/widgets/now_playing_eq_sheet.dart)):** Customizable frequency response & preset curves (Flat, Bass+, Vocal, Treble, Acoustic).
  - 🌙 **Sleep Timer Sheet ([`now_playing_timer_sheet.dart`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/widgets/now_playing_timer_sheet.dart)):** Timed playback auto-stop (15m, 30m, 45m, 60m).
  - 🎶 **Up Next Queue Sheet ([`now_playing_queue_sheet.dart`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/widgets/now_playing_queue_sheet.dart)):** Interactive track reordering and queue management.
  - 📝 **Lyrics Sheet ([`now_playing_lyrics_sheet.dart`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/widgets/now_playing_lyrics_sheet.dart)):** Synchronized local lyrics view.
  - ⚙️ **Track Options Sheet ([`now_playing_options_sheet.dart`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/widgets/now_playing_options_sheet.dart)):** File metadata inspection, path details, and quick sharing.
- **Marquee Ticker Text:** Auto-scrolling track title in [`MainMiniPlayer`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/main/widgets/main_mini_player.dart) during active playback.
- **Advanced Audio Sorting ([`AudioSortBottomSheet`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/home/screens/widgets/audio_sort_bottom_sheet.dart)):**
  - **Sort Criteria:** Date Added, Title (A-Z), Artist, Album, Duration, File Size.
  - **Sort Order:** Ascending vs Descending toggle.
- **Acoustic Frequency Test Generator:** Integrated 1kHz sine wave and pink noise generator for inspecting DAC hardware and speaker frequency response.

### 🎬 **Ultra-Smooth Video Engine (`video_player`)**
- **Zero-Lag Hardware Decoding:** Smooth playback for 4K HDR, 1080p, MKV, MP4, AVI, MOV, WEBM, and 3GP video files.
- **Fullscreen Video Player ([`VideoPlayerScreen`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/videos/video_player_screen.dart)):** Fullscreen landscape/portrait video viewer with touch overlay controls, progress scrubber, and resolution badges.

### 📚 **Smart Crates & Playlists Hub ([`PlaylistsScreen`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/playlists/playlists_screen.dart))**
- **Smart Crates:** Automated smart categories for **Favorites** (Lossless Vault), **Recently Added**, **Most Played** (Heavy Rotation), and **Hi-Res Lossless** (24-bit / 96kHz+).
- **Custom Playlists:** Create custom playlists, import/export **M3U / M3U8** files, perform batch edits, and back up playlist metadata locally in JSON format.

### ⚡ **Instant Pre-Warming & Isolate Optimizations**
- **Background Media Pre-Loading:** Pre-fetches media during `SplashScreen` animation, caching metadata in memory for **instant 0ms loading**.
- **Background Isolate Offloading (`compute`):** Offloads heavy array sorting (`_sortAudioTracksInIsolate`) to background Dart Isolates, preserving smooth 60/120 FPS UI animations.

### 🔒 **100% Offline & Absolute Privacy Guarantee**
- **Zero Cloud Uploads:** All indexing and playback run strictly on local device storage with no remote servers or syncing.
- **No Telemetry or Tracking:** Completely free of analytics SDKs, advertising IDs, or listening behavior monitoring.
- **Granular Permissions Flow:** Clear storage permission explanations with optional offline demo exploration mode.

---

## 🏛️ Comprehensive Architecture & Design Patterns

Maxler Player enforces strict **Clean Architecture** boundaries paired with **BLoC (Business Logic Component)** and **GetIt / Injectable Dependency Injection**.

### 1. **Architectural Layers Breakdown**

```
 ┌────────────────────────────────────────────────────────────────────────┐
 │                        PRESENTATION LAYER                              │
 │  • UI Widgets / Screens (MainScreen, HomeScreen, MusicScreen, etc.)   │
 │  • BLoCs & Cubits (HomeBloc, AppCubit, SplashBloc, PermissionBloc)     │
 └───────────────────────────────────┬────────────────────────────────────┘
                                     │ (Dispatches Events / Listens to States)
                                     ▼
 ┌────────────────────────────────────────────────────────────────────────┐
 │                          DOMAIN LAYER                                  │
 │  • Use Cases (GetAudioTracksUseCase, SearchMediaUseCase, etc.)        │
 │  • Domain Repositories (HomeRepository Interfaces)                      │
 │  • Domain Entities (LocalAudioTrack, LocalVideoFile)                   │
 └───────────────────────────────────┬────────────────────────────────────┘
                                     │ (Executes Data Contracts)
                                     ▼
 ┌────────────────────────────────────────────────────────────────────────┐
 │                           DATA LAYER                                   │
 │  • Repository Implementations (HomeRepositoryImpl)                      │
 │  • Data Sources (HomeLocalDataSource, HomeLocalDataSourceImpl)         │
 └───────────────────────────────────┬────────────────────────────────────┘
                                     │ (Queries Low-Level Hardware/Storage)
                                     ▼
 ┌────────────────────────────────────────────────────────────────────────┐
 │                       INFRASTRUCTURE & SERVICES                        │
 │  • LocalMediaService (OnAudioQuery, PhotoManager, Directory Scans)     │
 │  • AudioPlayerService (just_audio, audio_session)                      │
 │  • LocalStorageService (SharedPreferencesAsync)                        │
 └────────────────────────────────────────────────────────────────────────┘
```

---

### 2. **Complete Data Flow Sequence Diagram**

```mermaid
sequenceDiagram
    autonumber
    participant UI as 📱 UI (MainScreen/HomeScreen)
    participant Bloc as ⚙️ HomeBloc
    participant UseCase as 🎯 GetAudioTracksUseCase
    participant Repo as 📦 HomeRepositoryImpl
    participant DS as 💾 HomeLocalDataSourceImpl
    participant MediaService as 🎧 LocalMediaService
    participant Native as 🤖 Android/iOS Native (OnAudioQuery)

    UI->>Bloc: Add(LoadHomeMediaEvent)
    Bloc->>UI: Emit(HomeStatus.loading)
    Bloc->>UseCase: execute()
    UseCase->>Repo: getAudioTracks()
    Repo->>DS: getAudioTracks()
    DS->>MediaService: getAudioTracks()
    
    alt In-Memory Cache Exists
        MediaService-->>DS: Return Cached Tracks (0ms)
    else First-time Scan
        MediaService->>Native: querySongs(sortType, orderType)
        Native-->>MediaService: Return SongModel List
        MediaService->>MediaService: Offload Sorting to Isolate (compute)
        MediaService-->>DS: Return LocalAudioTrack List
    end

    DS-->>Repo: List<LocalAudioTrack>
    Repo-->>UseCase: List<LocalAudioTrack>
    UseCase-->>Bloc: List<LocalAudioTrack>
    Bloc->>UI: Emit(HomeStatus.success with Real Media Data)
    UI->>UI: Render 60 FPS Reactive View
```

---

### 3. **Navigation & Router Hierarchy**

Maxler Player uses `GoRouter` with a single top-level `ShellRoute` providing shared state across all bottom navigation tabs and player routes:

```mermaid
flowchart TD
    Splash[🚀 /splash - SplashScreen] --> Check{Onboarded & Granted?}
    Check -->|No| Onboard[📱 /onboarding - OnboardingScreen]
    Onboard --> Perm[🔒 /permissions - PermissionScreen]
    Check -->|Yes| Shell[🛡️ ShellRoute - HomeBloc Provided]
    Perm --> Shell
    
    Shell --> Main[🏠 /home - MainScreen Shell]
    Shell --> Player[🎵 /player - NowPlayingScreen]

    subgraph MainScreen Tabs
        Main --> Tab0[Tab 0: HomeScreen Dashboard]
        Main --> Tab1[Tab 1: MusicScreen Library]
        Main --> Tab2[Tab 2: VideosScreen Deck]
        Main --> Tab3[Tab 3: PlaylistsScreen Crate]
        Main --> Tab4[Tab 4: SettingsScreen DSP]
    end
```

---

## 📂 Detailed Folder & File Structure

```
maxler_player/
├── android/                    # Native Android Gradle configuration (AGP 8.11+, compileSdk 36)
├── ios/                        # Native iOS CocoaPods & SPM project setup
├── assets/                     # App icons, onboarding artwork, permission banners
│   └── images/
├── lib/
│   ├── app/                    # Root Application Setup
│   │   ├── cubit/              # AppCubit & AppState (Theme, Language, App Config)
│   │   └── maxler_app.dart     # MaterialApp.router configuration
│   ├── core/                   # Core Infrastructure & Cross-Cutting Concerns
│   │   ├── constants/          # Asset paths, Storage keys, and Sort Enums
│   │   │   └── sort/           # AudioSortType, AudioSortOrder, VideoSortType, VideoSortOrder
│   │   ├── l10n/               # Localization ARB files (app_en.arb, app_ar.arb) & generated code
│   │   ├── service/            # Core Services & Service Locator
│   │   │   ├── audio/          # AudioPlayerService & AudioPlayerServiceImpl (just_audio)
│   │   │   ├── di/             # GetIt / Injectable Locator & RegisterModule
│   │   │   ├── media/          # LocalMediaService, LocalAudioTrack, LocalVideoFile models
│   │   │   ├── navigation/     # AppRouter (GoRouter) & AppRoutes
│   │   │   ├── permission/     # PermissionManager & PermissionManagerImpl
│   │   │   └── storage/        # StorageService & LocalStorageService
│   │   ├── theme/              # Material 3 Theme, AppColors, and SystemBar styles
│   │   └── utils/              # DefaultValues, Extensions, AppSideEffect handles
│   ├── features/               # Clean Architecture Feature Modules
│   │   ├── home/               # Home Feature Module
│   │   │   ├── data/           # Data Layer (HomeLocalDataSource, HomeRepositoryImpl)
│   │   │   ├── domain/         # Domain Layer (HomeRepository, UseCases)
│   │   │   │   ├── repository/ # HomeRepository Interface
│   │   │   │   └── usecase/    # GetAudioTracks, GetVideoFiles, SearchMedia, GetRecentMedia, GetMediaCounts
│   │   │   └── screens/        # Presentation Layer
│   │   │       ├── bloc/       # HomeBloc, HomeEvent, HomeState
│   │   │       ├── widgets/    # First-Run Sections & Populated Dashboard Sections
│   │   │       └── home_screen.dart
│   │   ├── main/               # Root Container Shell
│   │   │   ├── widgets/        # MainTopBar, MainBottomNavBar, MainMiniPlayer, MarqueeText
│   │   │   └── main_screen.dart
│   │   ├── music/              # Music Library Tab Screen
│   │   ├── videos/             # Video Deck Screen & VideoPlayerScreen
│   │   ├── player/             # NowPlayingScreen Full Player & 5 Control Bottom Sheets
│   │   │   └── widgets/        # EQ Sheet, Queue Sheet, Options Sheet, Timer Sheet, Lyrics Sheet
│   │   ├── playlists/          # Playlists, Smart Crates & M3U Import Screen
│   │   ├── settings/           # Audio DSP, EQ, Language & Theme Settings
│   │   ├── on_board/           # 3-Step Onboarding Experience
│   │   ├── permissions/        # Storage Permission Flow
│   │   └── splash/             # Splash Screen with Background Pre-Loading
│   └── main.dart               # Main entrypoint & SystemChrome setup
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
