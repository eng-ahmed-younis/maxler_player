<div align="center">

  <img src="assets/images/app_icon_transparent.png" alt="Maxler Player Logo" width="128" height="128" />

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
- **System Media Notifications & Background Playback (`audio_service`):** Persistent notification shade and lock-screen media controls (play, pause, skip, seek, and track metadata) for both audio tracks and video playback.

### 🎬 **Ultra-Smooth Video Engine (`video_player`)**
- **Zero-Lag Hardware Decoding:** Smooth playback for 4K HDR, 1080p, MKV, MP4, AVI, MOV, WEBM, and 3GP video files.
- **Fullscreen Video Player ([`VideoPlayerScreen`](file:///Users/Flutter/flutter_projects/maxler_player/lib/features/videos/video_player_screen.dart)):** Fullscreen landscape/portrait video viewer with touch overlay controls, progress scrubber, and resolution badges.

### 📻 **FM & Internet Radio Engine ([`FmRadioScreen`](file:///D:/Android/Projects/maxler_player/lib/features/radio/fm_radio_screen.dart))**
- **Live Radio Tuner & Streamer:** Built with **`FmRadioBloc`** and **`RadioStation`** domain models to stream local and internet FM/AM radio channels.
- **Gold-Accented Tuner Card:** Interactive live radio status badge, frequency labels (in MHz), and station search/filtering.
- **Dedicated Navigation Bar ([`RadioAppBar`](file:///D:/Android/Projects/maxler_player/lib/features/radio/widgets/radio_app_bar.dart)):** Reusable header with native Flutter auto-directional RTL icon mirroring.

### 🧩 **Custom Utilities & Extension Hub ([`MoreScreen`](file:///D:/Android/Projects/maxler_player/lib/features/more/more_screen.dart))**
- **Modules & Utilities Center:** Centralized hub for accessing extra audio features and custom player extensions.
- **Dynamic Configuration ([`MoreOptions`](file:///D:/Android/Projects/maxler_player/lib/core/constants/more/more_options.dart)):** Powered by `MoreItem` models and `MoreItemCard` widgets, fully localized with status badges.

### 📚 **Smart Crates & Custom Playlists Hub (`PlaylistsScreen` & `PlaylistDetailScreen`)**
- **Smart Crates:** Automated smart categories for **Favorites** (Lossless Vault), **Recently Added**, **Most Played** (Heavy Rotation), and **Hi-Res Lossless** (24-bit / 96kHz+).
- **Custom Playlists & Track Management (Drift SQLite):** Create custom playlists, view/play/add/remove tracks inside custom playlists, manage favorites, record playback stats, and back up metadata locally.

### 🌐 **Fully Localized Interface (English & Arabic RTL)**
- **Native i18n Support:** 100% localized UI across all screens (Profile, Settings, Home, Playlists, Now Playing, About, etc.) with seamless Arabic RTL layout adaptation.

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
| **15. Profile Screen** (`ProfileScreen`) | **As a local user**, I want to manage my avatar, edit my local user alias, inspect local vault storage usage, and toggle hardware signal chain options. |
| **16. About Screen** (`AboutScreen`) | **As a supporter**, I want to view version metadata, check for updates, scan the QR code to share the app, and visit official developer links. |
| **17. More Screen** (`MoreScreen`) | **As a user**, I want a dedicated modules hub to explore custom player utilities, extension tools, and feature cards in a unified view. |
| **18. FM Radio Screen** (`FmRadioScreen`) | **As a radio enthusiast**, I want to browse and play live internet and local FM radio stations with real-time frequency indicators and status badges. |

---

## 📋 Detailed Main Sections & Items in Each Screen

### 1. **Splash Screen (`SplashScreen`)**
- **Animated App Logo & Glow:** Features the glowing Maxler Player brand icon with pulse animation.
- **Brand Title & Subtitle:** Displays the application title and *"Next-Generation Offline Media Engine"* tagline.
- **Background Media Pre-Warming & Cache Pre-Loader:** Indexes local media metadata during startup to guarantee 0ms loading upon reaching the dashboard.

### 2. **Onboarding Screen (`OnboardingScreen`)**
- **3-Step Interactive Page View (`OnboardingOne`, `OnboardingTwo`, `OnboardingThird`):** Walks new users through lossless audio playback, 4K HDR cinema video, and absolute offline privacy.
- **Carousel Indicator Dots:** Visual pagination indicator showing current onboarding step.
- **Action Buttons:** *"Get Started"* or *"Next"* buttons to proceed through the introduction.

### 3. **Permission Screen (`PermissionScreen`)**
- **Storage Access Permission Banner & Illustration:** Visual guidance explaining why storage access is required.
- **Granular Permission Rationale:** Explains 100% offline local indexing with zero cloud telemetry.
- **Action Buttons:** *"Grant Storage Access"* and *"Explore Offline Demo Mode"* for immediate testing.

### 4. **Home Screen (`HomeScreen`)**
- **Active Media Scanning Banner (`HomeScanningBanner`):** Displays a live progress banner at the top when device storage is actively being scanned and indexed.
- **Greeting & Quick Action Header (`HomeGreetingHeader`):** Shows real-time media counts (`X audio tracks • Y video files`), a **Shuffle Music** button to randomize and play the library, and a **Rescan Storage** button.
- **Continue Watching Video Carousel (`ContinueWatchingSection`):** A horizontal scrolling carousel of recently watched video files showing thumbnail previews, resolution badges (`4K HDR`, `1080p`), duration, file size, and tap-to-play.
- **Jump Back In Audio Carousel (`JumpBackInSection`):** A horizontal scrolling carousel of recently played audio tracks featuring format badges (`FLAC`, `WAV`, `MP3`), instant playback on tap, and a **"See All"** link opening full playback history.
- **Storage Vault Locations (`HomeVaultLocationsSection`):** On-device secure storage cards representing filtered media collections such as Favorites, Lossless Master Vault, and Cinema Vault.
- **Craftsmanship Principles Card:** A luxury design card highlighting Maxler's core engineering commitments: Bit-perfect DSP rendering, 100% offline privacy, and zero telemetry.
- **Acoustic Tone Generator Test Card (`HomeAcousticTestCard`):** An interactive audiophile test card featuring a **"Run Frequency Test"** button that outputs a clean reference 1kHz sine wave to test device DAC hardware and speaker frequency response.

### 5. **Music Library Screen (`MusicScreen`)**
- **Header Section & Search Bar:** Instant query search filtering tracks by title, artist, or album.
- **Filter Chips:** Category filter tabs for All, Albums, Artists, and Folders.
- **Sort & Layout Bar:** Grid vs List view toggle and advanced audio sort criteria (Date, Title, Artist, Size).
- **Track Cards:** Individual audio cards with thumbnail artwork, auto-scrolling marquee track titles, and active equalizer animation bars.

### 6. **Video Deck Screen (`VideosScreen`)**
- **Video Search Bar & Resolution Filter Chips:** Quick search and filtering for local video files.
- **Video Grid / List View:** Displays video cards with thumbnails, 4K HDR badges, and duration formatting.
- **Video Options Sheet:** Modal sheet to rename, delete, or share video files.
- **Fullscreen Video Player (`VideoPlayerScreen`):** Hardware-accelerated landscape/portrait video viewer with touch overlay controls.

### 7. **Playlists & Smart Crates Hub (`PlaylistsScreen`)**
- **Header Actions:** Sort criteria, grid/list view toggle, and **"+ New Playlist"** button.
- **Smart Crates Grid:** 2x2 grid of automated smart categories (**Favorites**, **Recently Added**, **Most Played**, **Hi-Res Lossless**).
- **Collection Filter Category Chips:** Filter playlists by format tags (`FLAC`, `4K HDR`, etc.).
- **Custom Playlists Section & Metadata Backup Card:** Lists user-created custom playlists with play and options buttons, plus local JSON metadata backup.

### 8. **Playlist Detail Screen (`PlaylistDetailScreen`)**
- **Playlist Header Banner & Gradient Artwork:** Displays custom playlist title, badge info, and gradient styling.
- **Songs Count & Total Duration:** Summary statistics of the playlist contents.
- **Playlist Tracks List:** Lists all tracks inside the playlist with quick play and remove options.
- **Add Songs Action Sheet:** Modal dialog to select and add local audio tracks to the playlist.

### 9. **Now Playing Screen (`NowPlayingScreen`)**
- **Top Header Bar:** Down arrow collapse button, "Playing from" subtitle, queue button, and options sheet trigger.
- **Spinning Vinyl Record Turntable Card (`NowPlayingAlbumCard`):** Realistic animated vinyl record with groove rings, specular reflection sheen, and center label featuring the track's album art image.
- **Track Metadata & Favorite Heart Button (`NowPlayingTrackInfo`):** Displays title, artist, album, lossless badge, and favorite toggle heart button.
- **Real-time Progress Bar & Duration Labels:** Interactive seek bar with elapsed and remaining time counters.
- **Audio Volume Control Bar:** Slider for fine-grained volume adjustment (`100% MAX`).
- **Playback Controls Row:** Shuffle, Previous Track, Play/Pause with glowing aura, Next Track, and Repeat toggles.
- **Quick Action Pills:** Shortcut pills for **EQ Preset**, **Sleep Timer**, and **Synced Lyrics**.
- **Up Next Queue Hint Bar:** Bottom bar showing queue count and opening the queue management sheet.

### 10. **History Screen (`HistoryScreen`)**
- **Top AppBar:** Title and **Clear History** sweep action button.
- **Tab Bar:** Switch between Music History and Video History tabs.
- **Ranked History Lists:** Displays recently played audio and video tracks with format badges and timestamps.

### 11. **Favorites Screen (`FavoritesScreen`)**
- **Heavy Rotation Header Card:** Displays total favorite tracks count with **Shuffle All** and **Play #1 Track** action buttons.
- **Search Bar:** Real-time search filtering across favorite tracks.
- **Lossless Vault Track List:** Ranked favorite audio tracks backed by Drift SQLite persistence.

### 12. **Most Played Screen (`MostPlayedScreen`)**
- **Heavy Rotation Header Card:** Top tracks ranked by play count with **Shuffle All** and **Play #1 Track** action buttons.
- **Search Bar:** Real-time search filtering.
- **Ranked Track Tiles:** Displays rank numbers (`#1`, `#2`, `#3`...) with play count badges (`X plays`).

### 13. **Recently Added Screen (`RecentlyAddedScreen`)**
- **Recently Added Vault Header Card:** Summary card with **Shuffle All** and **Play Newest** action buttons.
- **Search Bar:** Real-time search filtering.
- **Chronologically Sorted Track List:** Displays newest media additions indexed on the device sorted by file ID.

### 14. **Settings Screen (`SettingsScreen`)**
- **Audio Engine & DSP Section:** Toggles for Precision Graphic EQ, Bit-Perfect Output, Gapless Playback, and Replay Gain Normalization.
- **Storage & Media Vault Section:** Actions for Rescan Device Storage and Clearing Temporary Audio Cache.
- **Appearance & Localization Section:** App Language Dropdown (English / العربية RTL) and OLED Pure Black Theme Mode switch.
- **Privacy & System Guarantees Section:** Offline Sanctuary Guarantee badge and link to the About screen.

### 15. **Profile Screen (`ProfileScreen`)**
- **Profile Header Card:** Custom avatar with preset/gallery photo picker, editable local user alias, and QR code access.
- **Local Vault Storage Card:** Disk space breakdown showing music, video, and free space meters.
- **History & About Navigation Cards:** Quick links to listening history and app information.
- **Hardware & Signal Chain Card:** Bit-perfect output toggle and direct PCM sample rate indicator.
- **Vault Privacy Guarantee Card:** 100% local offline guarantee summary.

### 16. **About Screen (`AboutScreen`)**
- **Glowing Animated Logo Header:** Animated pulsing logo container and application title.
- **Engine Badge & Version Info:** Displays *"PURE ACOUSTIC ENGINE • 32-BIT / 384kHz"* badge, version, build number, and interactive **Check for Updates** button with loading state and success status banner.
- **Acoustic Craftsmanship Card:** Explains lossless audio engine, cinema vault, and offline privacy principles.
- **Engine Specs Grid:** 4-card architectural grid covering Bit-Perfect DSP, Offline Sanctuary, Lossless Codec Suite, and 10-Band EQ.
- **QR Code Download Card:** High-contrast QR code for sharing the app install link, with **Share App** and **Copy Link** buttons.
- **Community & Support Quick Actions:** Links for App Store rating, issue reporting, privacy policy, and official website.
- **Social Links:** Circular icon buttons for Web, Facebook, Instagram, and X/Twitter.

### 17. **More Screen (`MoreScreen`)**
- **Custom Utilities Section Title:** Localized section header (`l10n.customUtilitiesAndModules`).
- **Dynamic Module Cards (`MoreItemCard`):** List of option cards driven by `MoreOptions` models with gold-accent borders, emblem icons, titles, subtitles, and badges (`LIVE`).

### 18. **FM Radio Screen (`FmRadioScreen`)**
- **Custom Radio AppBar (`RadioAppBar`):** Localized title (`l10n.fmRadioTitle`), back button with fallback navigation, and auto-directional RTL icon mirroring.
- **Header Tuner Card:** Live radio indicator badge (`LIVE RADIO`), frequency mode badge (`FM / AM`), and station subtitle summary.
- **Stations List & Empty State:** Shows available radio station cards with frequency labels in MHz (`station.frequencyLabel + ' MHz'`), or displays `l10n.noStationsFound` when no stations are available.

#### 📻 Live Preset FM/AM Radio Stations Manifest

Maxler Player includes 21 built-in live streaming FM/AM radio station presets ([`FmRadioPresets`](file:///D:/Android/Projects/maxler_player/lib/core/constants/fm/fm_radio_presets.dart)):

| Station ID | Frequency | Station Name | Category | Stream Protocol |
| :--- | :--- | :--- | :--- | :--- |
| `quran_radio` | **98.2 MHz** | Holy Quran Radio (إذاعة القرآن الكريم) | Religious | MP3 Live Stream |
| `mix_fm` | **87.8 MHz** | Mix FM (ميكس إف إم) | Music | Zeno.fm Audio Stream |
| `radio_hits` | **88.2 MHz** | Radio Hits (راديو هيتس) | Music | Live Cast Stream |
| `radio_masr` | **88.7 MHz** | Radio Masr (راديو مصر) | News | Radiomasr Live Stream |
| `middle_east` | **89.5 MHz** | Middle East Radio (إذاعة الشرق الأوسط) | Culture | Radiomasr Live Stream |
| `radio_9090` | **90.9 MHz** | Radio 9090 (راديو 9090) | Entertainment | Mobtada 9090 Stream |
| `culture` | **91.5 MHz** | Cultural Program (البرنامج الثقافي) | Culture | MegaFM Audio Stream |
| `nrj` | **92.1 MHz** | NRJ Egypt (إن أرجي مصر) | Music | NRJ Live Stream |
| `mega_fm` | **92.7 MHz** | Mega FM (ميجا إف إم) | Music | MegaFM Audio Stream |
| `on_sport` | **93.7 MHz** | ON Sport FM (أون سبورت إف إم) | Sports | OnSport FM Stream |
| `shaaby_fm` | **95.0 MHz** | Shaaby FM (شعبي إف إم) | Music | Radio95 Cast Stream |
| `radio_cairo` | **95.4 MHz** | Radio Cairo (إذاعة القاهرة الكبرى) | General | RadioHits Cast Stream |
| `music_programme` | **98.8 MHz** | Musical Program (البرنامج الموسيقي) | Music | NRP Stream |
| `nogoum_fm` | **100.6 MHz** | Nogoum FM (نجوم إف إم) | Entertainment | NRP Stream |
| `greater_cairo` | **102.2 MHz** | Greater Cairo Radio (إذاعة القاهرة) | News | Radiomasr Live Stream |
| `nile_fm` | **104.2 MHz** | Nile FM (نايل إف إم) | Music | NRP Stream |
| `nagham_fm` | **105.3 MHz** | Nagham FM (نغم إف إم) | Music | Radioca Cast Stream |
| `aghani` | **105.8 MHz** | Songs Radio (إذاعة الأغاني) | Music | RadioHits Cast Stream |
| `voice_of_arabs` | **106.3 MHz** | Voice of the Arabs (صوت العرب) | Culture | Radiomasr Live Stream |
| `general_programme` | **107.4 MHz** | General Program (البرنامج العام) | General | Radiomasr Live Stream |
| `youth_sports` | **108.0 MHz** | Youth & Sports (الشباب والرياضة) | Sports | OnSport FM Stream |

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
| **`bloc_test`** | `^10.0.0` | Declarative BLoC and Cubit unit testing package |
| **`mocktail`** | `^1.0.4` | Null-safe runtime mocking library without code generation |
| **`flutter_lints`** | `^6.0.0` | Recommended static analysis and lint rules |
| **`flutter_launcher_icons`** | `^0.14.4` | Automated app icon generation tool |
| **`injectable_generator`** | `^3.1.3` | Code generator for dependency injection |
| **`build_runner`** | `^2.16.1` | Unified code generation runner |
| **`drift_dev`** | `^2.18.0` | Drift database compiler and schema generator |

---

## 🧪 Automated Testing Architecture

Maxler Player enforces a robust, maintainable unit testing suite covering business logic (**Use Cases**) and state management (**BLoCs**).

### 1. **Testing Philosophy & Patterns**
- **AAA Pattern (Arrange-Act-Assert):** Every test is clearly structured into three distinct steps:
  1. **Arrange:** Set up test inputs, mock behaviors, and initial state.
  2. **Act:** Execute the target method or dispatch a BLoC event.
  3. **Assert:** Verify emitted states (`expect`), returned outputs, and mock interactions (`verify`).
- **BDD (Behavior-Driven Development) Naming:** All test cases follow the explicit `given [context] when [action] then [expected result]` format for maximum readability and CI/CD log clarity.

### 2. **Mocking & Shared Test Helpers**
- **Zero-Code-Gen Mocks ([`mocks.dart`](file:///D:/Android/Projects/maxler_player/test/helpers/mocks.dart)):** Built with `mocktail` (`class MockHomeRepository extends Mock implements HomeRepository {}`), eliminating `build_runner` code generation wait times.
- **Centralized Test Fixtures ([`fake_media_data.dart`](file:///D:/Android/Projects/maxler_player/test/helpers/fake_media_data.dart)):** Provides reusable, immutable fake data (`FakeMediaData.mockAudioTracks`, `FakeMediaData.mockVideoFiles`) across feature test suites.

### 3. **Test Suite Coverage**
- 🎧 **Music BLoC Tests ([`music_bloc_test.dart`](file:///D:/Android/Projects/maxler_player/test/features/music/bloc/music_bloc_test.dart)):** Verifies event handling (`LoadMusicEvent`, `ToggleGridViewEvent`) and multi-state emission sequences (`loading` -> `success`).
- 🎯 **Domain Use Case Tests:**
  - [`get_audio_tracks_use_case_test.dart`](file:///D:/Android/Projects/maxler_player/test/features/home/domain/usecase/get_audio_tracks_use_case_test.dart): Verifies sorting and artist filtering delegation.
  - [`search_media_use_case_test.dart`](file:///D:/Android/Projects/maxler_player/test/features/home/domain/usecase/search_media_use_case_test.dart): Tests concurrent media search (`Future.wait`) and dynamic argument capture (`invocation.positionalArguments`).
  - [`record_play_use_case_test.dart`](file:///D:/Android/Projects/maxler_player/test/features/music/usecase/record_play_use_case_test.dart): Verifies database playback history recording.

### 4. **Running Unit Tests**
Execute all unit tests from the command line:
```bash
flutter test
```

---

## 📄 License

This project is released under the **MIT License**. See [LICENSE](LICENSE) for more details.

---

<div align="center">

  **Maxler Player — Power, Precision & Absolute Privacy.**
  
  Made with ❤️ using Flutter & Dart

</div>
