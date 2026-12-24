<div align="center">
  <img src="assets/images/app_icon_transparent.png" alt="Maxler Player app icon" width="112" />

  # Maxler Player

  **Local music, videos, and playlists for Android and iOS.**

  Browse your device library, pick up where you left off, and discover online music and radio when connected.

  [Screenshots](#screenshots) · [Features](#features) · [App flow](#app-flow) · [Getting started](#getting-started) · [Project structure](#project-structure)
</div>

## Screenshots

Captured on Android using the Arabic right-to-left interface. Select a screenshot to view it at full resolution.

| Home | Now playing |
| --- | --- |
| <a href="docs/screenshots/home-android-ar.png"><img src="docs/screenshots/home-android-ar.png" alt="Home with library totals, video previews and the mini player" width="265" /></a> | <a href="docs/screenshots/now-playing-android-ar.png"><img src="docs/screenshots/now-playing-android-ar.png" alt="Full audio player with album artwork and playback controls" width="265" /></a> |

| Music library | Video library |
| --- | --- |
| <a href="docs/screenshots/music-android-ar.png"><img src="docs/screenshots/music-android-ar.png" alt="Local audio library with search, filters and sort controls" width="265" /></a> | <a href="docs/screenshots/videos-android-ar.png"><img src="docs/screenshots/videos-android-ar.png" alt="Local videos with thumbnails, duration badges and search" width="265" /></a> |

| Playlists | Profile |
| --- | --- |
| <a href="docs/screenshots/playlists-android-ar.png"><img src="docs/screenshots/playlists-android-ar.png" alt="Smart collections and custom playlist controls" width="265" /></a> | <a href="docs/screenshots/profile-android-ar.png"><img src="docs/screenshots/profile-android-ar.png" alt="Device storage, indexed media and a video resume shortcut" width="265" /></a> |

| Online music | Internet radio |
| --- | --- |
| <a href="docs/screenshots/online-music-android-ar.png"><img src="docs/screenshots/online-music-android-ar.png" alt="Online music browsing with region filters and trending tracks" width="265" /></a> | <a href="docs/screenshots/radio-android-ar.png"><img src="docs/screenshots/radio-android-ar.png" alt="Radio player, station presets and station search" width="265" /></a> |

| More | Settings |
| --- | --- |
| <a href="docs/screenshots/utilities-android-ar.png"><img src="docs/screenshots/utilities-android-ar.png" alt="More screen with shortcuts for radio and online music" width="265" /></a> | <a href="docs/screenshots/settings-android-ar.png"><img src="docs/screenshots/settings-android-ar.png" alt="Storage controls and preferences for display and language" width="265" /></a> |

## Features

| Area | What you can do |
| --- | --- |
| **Home** | Check library totals, shuffle local audio, revisit recent tracks, and resume unfinished videos. |
| **Music** | Search and sort local tracks, browse by artist or album, and see elapsed and total time in the mini player. |
| **Videos** | Browse local videos with previews loaded on demand. Scrub through playback and reopen an unfinished video at its saved position. |
| **Playlists** | Manage custom playlists, revisit favorites and frequently played tracks, and export playlists as M3U8. |
| **Playback** | Use the full player, playback queue, sleep timer, and system audio controls. |
| **Online** | Search and stream music from Audius and listen to internet radio. These features require a connection. |
| **Profile** | Set a local name and photo, view device and indexed-media storage, open playback history, and continue the current audio session or the last unfinished video. |
| **Language** | Use the app in English or Arabic with right-to-left layout support. |

Local library playback uses files on your device. Supported formats depend on your device's media decoders.

## App flow

```mermaid
flowchart LR
    Launch([Launch app]) --> Splash[Splash]
    Splash --> Setup{Onboarding complete?}
    Setup -->|No| Onboarding[Onboarding]
    Setup -->|Yes| Access{Media access recorded?}
    Onboarding --> Access
    Access -->|No| Permissions[Permissions screen]
    Access -->|Yes| Home[Home]
    Permissions -->|Grant or continue without access| Home
    Home --> Audio[Music and audio player]
    Home --> Video[Videos and video player]
    Home --> Library[Playlists, Settings and Profile]
```

1. **Startup.** Splash reads the saved onboarding and media-access choices to select the next screen. [Startup manager](lib/app/app_startup_manager.dart)
2. **Library.** Home requests local audio, recent videos, and playback history. Audio requests can share an in-flight scan. The video library reads metadata in batches and requests thumbnails as cards are displayed. [Home BLoC](lib/features/home/screens/bloc/home_bloc.dart) · [Local audio service](lib/core/service/media/impl/local_audio_service_impl.dart) · [Local video service](lib/core/service/media/impl/local_video_service_impl.dart)
3. **Playback and resume.** The mini player and full audio player use the same playback service. Video progress is saved locally so **Continue Watching** can reopen an unfinished video at its saved position. [Audio service](lib/core/service/audio/api/audio_player_service.dart) · [Video resume store](lib/core/service/media/video_resume_store.dart)
4. **External files.** Android and iOS pass the incoming file to Flutter over a native channel. A cold start can open the matching player directly. When Maxler is already open, the player opens above the current screen. [External media bridge](lib/core/service/navigation/external_media_bridge.dart)

## Open from another app

On Android, choose **Maxler Player** from the system **Open with** menu for an audio or video file. On iOS, open a supported document with Maxler from a compatible app. Maxler uses the incoming file type to open the corresponding player.

## Getting started

Use a Flutter SDK with a Dart version that satisfies [pubspec.yaml](pubspec.yaml). Set up the Android SDK for Android builds or Xcode on macOS for iOS builds.

From the project root:

```sh
flutter pub get
flutter devices
flutter run
```

Grant media access when prompted to browse your local library. Run the project checks with:

```sh
flutter analyze
flutter test
```

Regenerate localization classes with the following command after editing the English or Arabic ARB files.

```sh
flutter gen-l10n
```

## Project structure

| Location | Responsibility |
| --- | --- |
| [lib/features](lib/features/) | Feature screens, BLoCs, use cases, and repositories. |
| [lib/core/service/media](lib/core/service/media/) | Local media discovery, on-demand video previews, and saved video positions. |
| [lib/core/service/navigation](lib/core/service/navigation/) | GoRouter routes and handling of media opened from other apps. |
| [lib/core/database](lib/core/database/) | Drift storage for playlist data, favorites, and playback history. |
| [lib/core/l10n](lib/core/l10n/) | English and Arabic localization resources. |
| [test](test/) | Unit and widget tests. |
