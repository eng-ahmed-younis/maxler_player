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

Featuring a dark luxury surface aesthetic highlighted by refined gold accents (`#B39235`), Maxler Player delivers a modern, distraction-free media experience optimized for portrait, edge-to-edge displays.

---

## ✨ Key Features & Capabilities

### 🎵 **High-Fidelity Audio Engine (`just_audio` & `audio_session`)**
- **Bit-Perfect Local Playback:** Native decoding and playback for uncompressed and compressed formats including **FLAC**, **WAV**, **MP3**, **AAC**, **M4A**, **OGG**, **DSD**, and **APE**.
- **Full Player Screen ([`NowPlayingScreen`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/now_playing_screen.dart)):** Immersive full-screen playback interface featuring:
  - 💿 **Spinning Vinyl Record Card ([`NowPlayingAlbumCard`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/widgets/now_playing_album_card.dart)):** Realistic animated vinyl record with groove rings, specular sheen reflection, and center label featuring the track's album art image.
  - 📝 **Synced Lyrics Engine ([`NowPlayingLyricsSheet`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/widgets/now_playing_lyrics_sheet.dart)):** Dynamic real-time synchronized lyrics view that tracks song playback position and highlights the active verse.
  - 🌙 **Sleep Timer System ([`NowPlayingTimerSheet`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/widgets/now_playing_timer_sheet.dart)):** Automatic playback pause after 15m, 30m, 45m, 60m, or at the end of the current track.
  - 🎛️ **10-Band Graphic EQ Sheet ([`now_playing_eq_sheet.dart`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/widgets/now_playing_eq_sheet.dart)):** Customizable frequency response & preset curves (Flat, Bass+, Vocal, Treble, Acoustic).
  - 🎶 **Up Next Queue Sheet ([`now_playing_queue_sheet.dart`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/widgets/now_playing_queue_sheet.dart)):** Interactive track reordering and queue management.
  - ⚙️ **Track Options Sheet ([`now_playing_options_sheet.dart`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/player/widgets/now_playing_options_sheet.dart)):** File metadata inspection, path details, and quick sharing.
- **Marquee Ticker Text:** Auto-scrolling track titles in `MainMiniPlayer` and music screen track cards during active playback.
- **Advanced Audio Sorting ([`AudioSortBottomSheet`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/home/screens/widgets/audio_sort_bottom_sheet.dart)):**
  - **Sort Criteria:** Date Added, Title (A-Z), Artist, Album, Duration, File Size.
  - **Sort Order:** Ascending vs Descending toggle.
- **Acoustic Frequency Test Generator:** Integrated 1kHz sine wave and pink noise generator for inspecting DAC hardware and speaker frequency response.

### 🎬 **Ultra-Smooth Video Engine (`video_player`)**
- **Zero-Lag Hardware Decoding:** Smooth playback for 4K HDR, 1080p, MKV, MP4, AVI, MOV, WEBM, and 3GP video files.
- **Fullscreen Video Player ([`VideoPlayerScreen`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/videos/video_player_screen.dart)):** Fullscreen landscape/portrait video viewer with touch overlay controls, progress scrubber, and resolution badges.

### 📚 **Smart Crates & Playlists Hub (`PlaylistsScreen`)**
- **Smart Crates:** Automated smart categories for **Favorites** (Lossless Vault), **Recently Added**, **Most Played** (Heavy Rotation), and **Hi-Res Lossless** (24-bit / 96kHz+).
- **Custom Playlists & Database Persistence (Drift SQLite):** Create custom playlists, manage favorites, record playback stats, and back up metadata locally.

### ⚡ **Instant Pre-Warming & Isolate Optimizations**
- **Background Media Pre-Loading:** Pre-fetches media during `SplashScreen` animation, caching metadata in memory for **instant 0ms loading**.
- **Background Isolate Offloading (`compute`):** Offloads heavy array sorting (`_sortAudioTracksInIsolate`) to background Dart Isolates, preserving smooth 60/120 FPS UI animations.

### 🔒 **100% Offline & Absolute Privacy Guarantee**
- **Zero Cloud Uploads:** All indexing and playback run strictly on local device storage with no remote servers or syncing.
- **No Telemetry or Tracking:** Completely free of analytics SDKs, advertising IDs, or listening behavior monitoring.
- **Granular Permissions Flow:** Clear storage permission explanations with optional offline demo exploration mode.

---

## 🎛️ Audiophile DSP & Format Compatibility Matrix

Maxler Player provides professional-grade audio and video codec support, ensuring zero downsampling and bit-perfect fidelity:

| Format Category | Supported Codecs / Containers | Bit Depth / Sample Rate | DSP & Rendering Pipeline |
| :--- | :--- | :--- | :--- |
| **Lossless Audio** | FLAC, ALAC, WAV, DSD, APE | Up to 32-bit / 384kHz | Bit-perfect bypass of Android/iOS OS resamplers |
| **Lossy Audio** | MP3, AAC, M4A, OGG, WMA | Up to 320 kbps | Floating-point 10-band graphic equalizer & Replay Gain |
| **Video Vault** | 4K HDR, Dolby Vision, MKV, MP4, AVI, MOV, WEBM | 1080p / 4K at 60fps | Hardware-accelerated decoder with zero-latency buffer |

---

## 👤 Comprehensive User Stories Across All Project Screens

| Screen / Feature Module | Target User Story & Workflow |
| :--- | :--- |
| **1. Splash Screen** (`SplashScreen`) | **As a user**, I want the app to pre-load local media metadata seamlessly in the background during launch so that browsing is instant (0ms lag). |
| **2. Onboarding Screen** (`OnboardingScreen`) | **As a new user**, I want to view a 3-step feature introduction showcasing bit-perfect audio, cinema video, and offline privacy before entering the app. |
| **3. Permission Screen** (`PermissionScreen`) | **As a privacy-focused user**, I want clear storage permission explanations and an offline demo exploration mode to inspect local files securely. |
| **4. Home Screen** (`HomeScreen`) | **As an audiophile**, I want a comprehensive dashboard with library counts, a quick **Shuffle Music** button, recent video/audio carousels, and an acoustic frequency test generator. |
| **5. Music Library Screen** (`MusicScreen`) | **As a music collector**, I want to browse audio tracks with instant search, filter chips (Albums, Artists, Folders), grid/list toggles, and auto-scrolling marquee track titles. |
| **6. Video Deck Screen** (`VideosScreen`) | **As a video enthusiast**, I want to browse local video files, check 4K/1080p resolutions, and launch the fullscreen hardware-accelerated video player. |
| **7. Playlists & Smart Crates** (`PlaylistsScreen`) | **As a curator**, I want automated Smart Crates (Favorites, Recently Added, Most Played, Hi-Res) alongside custom user playlists and M3U metadata backup. |
| **8. Playlist Detail Screen** (`PlaylistDetailScreen`) | **As a playlist owner**, I want to view, play, add, and remove songs inside a custom playlist backed by Drift SQLite storage. |
| **9. Now Playing Screen** (`NowPlayingScreen`) | **As an active listener**, I want an immersive player featuring a spinning vinyl turntable card, real-time synchronized lyrics, 10-band graphic EQ, and sleep timer. |
| **10. History Screen** (`HistoryScreen`) | **As a listener**, I want to review my recently played audio and video history in dedicated tabs with clear history capabilities. |
| **11. Favorites Screen** (`FavoritesScreen`) | **As a fan**, I want to instantly access all my starred favorite songs in a dedicated lossless vault with shuffle and search. |
| **12. Most Played Screen** (`MostPlayedScreen`) | **As a heavy listener**, I want to see my most-played tracks ranked by play count in a Heavy Rotation crate. |
| **13. Recently Added Screen** (`RecentlyAddedScreen`) | **As an explorer**, I want to view the newest audio additions indexed on my device sorted by ID. |
| **14. Settings Screen** (`SettingsScreen`) | **As a power user**, I want to configure DSP audio engine settings (Bit-perfect, gapless playback, replay gain), language (English / Arabic RTL), and OLED pure black theme mode. |
| **15. About Screen** (`AboutScreen`) | **As a supporter**, I want to view version metadata, check for updates, scan the QR code to share the app, and visit official developer links. |

---

## 📋 Detailed Main Sections & Items in Each Screen

### 1. **Splash Screen (`SplashScreen`)**
- Animated App Logo & Gold Glow
- Brand Title & Subtitle ("Next-Generation Offline Media Engine")
- Background Media Pre-Warming & Cache Pre-Loader

### 2. **Onboarding Screen (`OnboardingScreen`)**
- 3-Step Interactive Page View (`OnboardingOne`, `OnboardingTwo`, `OnboardingThird`)
- Carousel Indicator Dots
- "Get Started" / "Next" Action Button

### 3. **Permission Screen (`PermissionScreen`)**
- Storage Access Permission Banner & Illustration
- Granular Permission Rationale ("Why we need local access")
- "Grant Storage Access" & "Explore Offline Demo" Buttons

### 4. **Home Screen (`HomeScreen`)**
- Active Media Scanning Banner (`HomeScanningBanner`)
- Greeting & Quick Action Header (`HomeGreetingHeader` with Shuffle & Rescan)
- Continue Watching Video Carousel (`ContinueWatchingSection`)
- Jump Back In Audio Carousel (`JumpBackInSection`)
- Storage Vault Locations (`HomeVaultLocationsSection`)
- Media Categories shortcuts
- Craftsmanship Principles Card
- Acoustic Tone Generator Test Card (`HomeAcousticTestCard`)

### 5. **Music Library Screen (`MusicScreen`)**
- Header Section & Search Bar
- Filter Chips (All, Albums, Artists, Folders)
- Sort & Layout Bar (Grid vs List view toggle, sort options)
- Track Cards with Marquee Ticker & Equalizer Indicator

### 6. **Video Deck Screen (`VideosScreen`)**
- Video Search Bar & Resolution Filter Chips
- Video Grid / List view with thumbnails, 4K HDR badges, and duration
- Video Options Sheet (Rename, Delete, Share)
- Fullscreen Video Player (`VideoPlayerScreen`)

### 7. **Playlists & Smart Crates Hub (`PlaylistsScreen`)**
- Header Actions (Sort, Grid toggle, New Playlist button)
- Smart Crates Grid (Favorites, Recently Added, Most Played, Hi-Res Lossless)
- Collection Filter Category Chips
- Custom Playlists Section & Metadata Backup Card

### 8. **Playlist Detail Screen (`PlaylistDetailScreen`)**
- Playlist Header Banner & Gradient Artwork
- Songs Count & Total Duration
- Playlist Tracks List with Play & Remove Options
- "Add Songs" action sheet

### 9. **Now Playing Screen (`NowPlayingScreen`)**
- Top Header Bar with Down Arrow & Queue Button
- Spinning Vinyl Record Turntable Card (`NowPlayingAlbumCard`) with Album Art Center Label
- Track Metadata & Favorite Heart Button (`NowPlayingTrackInfo`)
- Real-time Progress Bar & Duration Labels
- Audio Volume Control Bar
- Playback Controls Row (Shuffle, Previous, Play/Pause, Next, Repeat)
- Quick Action Pills (EQ Preset, Sleep Timer, Lyrics)
- Up Next Queue Hint Bar & 5 Bottom Sheets (EQ, Timer, Lyrics, Queue, Options)

### 10. **History Screen (`HistoryScreen`)**
- Top AppBar with Clear History action button
- Tab Bar (Music History vs Video History)
- Ranked / Categorized Audio and Video History Lists

### 11. **Favorites Screen (`FavoritesScreen`)**
- Heavy Rotation Header Card with Shuffle All & Play #1 Track
- Search Bar for favorite tracks
- Lossless Vault Ranked Favorites Track List

### 12. **Most Played Screen (`MostPlayedScreen`)**
- Ranked Play Count Heavy Rotation Header Card
- Search Bar for most played songs
- Ranked Track Tiles (#1, #2, #3...) with Play Count Badges

### 13. **Recently Added Screen (`RecentlyAddedScreen`)**
- Recently Added Vault Header Card
- Search Bar for new additions
- Chronologically Sorted Track List

### 14. **Settings Screen (`SettingsScreen`)**
- Audio Engine & DSP Section (Precision Graphic EQ, Bit-Perfect Output, Gapless Playback, Replay Gain Normalization)
- Storage & Media Vault Section (Rescan Device Storage, Clear Temporary Audio Cache)
- Appearance & Localization Section (App Language Dropdown, OLED Pure Black Theme Mode)
- Privacy & System Guarantees Section (Offline Sanctuary Guarantee, About screen link)

### 15. **About Screen (`AboutScreen`)**
- Glowing Animated Logo Header & Engine Badge (`32-BIT / 384kHz`)
- Version & Build Badges + Check for Updates Button
- Acoustic Craftsmanship & Architecture Card
- Engine & Architecture Specs Grid
- QR Code Download Card with Share & Copy Link buttons
- Community & Support Quick Actions & Social Links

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
 │  • Use Cases (GetAudioTracksUseCase, ToggleFavoriteUseCase, etc.)      │
 │  • Domain Repositories (HomeRepository & DatabaseRepository Interfaces)│
 │  • Domain Entities (LocalAudioTrack, LocalVideoFile, Playlist, Favorite)│
 └───────────────────────────────────┬────────────────────────────────────┘
                                     │ (Executes Data Contracts)
                                     ▼
 ┌────────────────────────────────────────────────────────────────────────┐
 │                           DATA LAYER                                   │
 │  • Repository Implementations (HomeRepositoryImpl, DatabaseRepositoryImpl)│
 │  • Data Sources & Local Database (AppDatabase / Drift SQLite)          │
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

## 📦 Complete Dependencies & Libraries Manifest

### **Production Dependencies (`pubspec.yaml`)**
| Package | Version | Purpose / Description |
| :--- | :--- | :--- |
| **`flutter`** | SDK | Core Flutter multi-platform framework |
| **`cupertino_icons`** | `^1.0.8` | Cupertino style iconography |
| **`go_router`** | `^18.0.1` | Declarative URL-based routing & navigation |
| **`flutter_screenutil`** | `^5.9.3` | Dynamic screen adaptation, sizing, & typography |
| **`get_it`** | `^9.2.1` | Service locator for dependency injection |
| **`injectable`** | `^3.0.0` | Annotation-based code generation for GetIt |
| **`shared_preferences`** | `^2.5.5` | Shared preferences local key-value storage |
| **`flutter_bloc`** | `^9.1.1` | Reactive BLoC state management widgets |
| **`bloc`** | `^9.2.1` | Core business logic component library |
| **`equatable`** | `^3.0.0` | Value equality helper for states and events |
| **`intl`** | `^0.20.3` | Internationalization and date/number formatting |
| **`flutter_localizations`** | SDK | Native Flutter localization support |
| **`permission_handler`** | `^12.0.1` | Cross-platform permission manager |
| **`on_audio_query`** | `^2.9.0` | Local audio file indexing and metadata query |
| **`photo_manager`** | `^3.12.0` | Local video and image gallery indexing |
| **`just_audio`** | `^0.9.46` | High-performance audio playback engine |
| **`audio_session`** | `^0.1.25` | Audio focus and hardware audio session routing |
| **`path_provider`** | `^2.1.5` | File system storage directory access |
| **`path`** | `^1.9.0` | String-based path manipulation utilities |
| **`video_player`** | `^2.9.2` | Native hardware-accelerated video player |
| **`get_thumbnail_video`** | `^0.7.3` | Video thumbnail preview generation |
| **`share_plus`** | `^13.3.0` | Native sharing of text, links, and files |
| **`disk_space_plus`** | `^0.2.6` | Device storage capacity inspection |
| **`qr_flutter`** | `^4.1.0` | QR code generator widget for sharing links |
| **`url_launcher`** | `^6.3.2` | Launching web URLs, emails, and external apps |
| **`package_info_plus`** | `^10.2.1` | App version and build metadata retrieval |
| **`drift`** | `^2.18.0` | Type-safe reactive SQLite database (Drift) |
| **`sqlite3_flutter_libs`** | `^0.5.20` | Bundled native SQLite binaries for mobile |

### **Development Dependencies (`dev_dependencies`)**
| Package | Version | Purpose / Description |
| :--- | :--- | :--- |
| **`flutter_test`** | SDK | Flutter unit and widget testing framework |
| **`flutter_lints`** | `^6.0.0` | Recommended static analysis and lint rules |
| **`flutter_launcher_icons`** | `^0.14.4` | Automated app icon generation tool |
| **`injectable_generator`** | `^3.1.3` | Code generator for dependency injection |
| **`build_runner`** | `^2.16.1` | Unified code generation runner |
| **`drift_dev`** | `^2.18.0` | Drift database compiler and schema generator |

---

## 📄 License

This project is released under the **MIT License**. See [LICENSE](LICENSE) for more details.

---

<div align="center">

  **Maxler Player — Power, Precision & Absolute Privacy.**
  
  Made with ❤️ using Flutter & Dart

</div>
