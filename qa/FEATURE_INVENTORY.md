# Maxler Player — Feature Inventory & Architecture Discovery

**Discovery Date:** 2026-12-21 14:35 (Phase 01 — Refreshed after uncommitted `lib/` fixes & rebuild)  
**Source Analyzed:** `D:\Android\Projects\maxler_player\lib\` (git commit `ec52b9c` + 14 modified / 2 deleted uncommitted files; live build updated `2026-12-21 14:33:34`)

---

## 1. Project Architecture Overview

| Layer | Technology / Pattern | Key Files |
| :--- | :--- | :--- |
| **Framework** | Flutter (Dart `^3.13.2`), `flutter_screenutil` | `lib/main.dart`, `lib/app/maxler_app.dart` |
| **State Management** | `flutter_bloc` / `Cubit` + `equatable` | `AppCubit` + per-feature BLoCs |
| **Routing** | `go_router` (`^18.0.1`) with `ShellRoute` | `lib/core/service/navigation/app_router.dart`, `app_routes.dart` |
| **DI** | `get_it` + `injectable` | `lib/core/service/di/service_locator.dart` |
| **Local Database** | Drift SQLite (`maxler_player.sqlite`, schema v1) | `lib/core/database/app_database.dart` |
| **Key-Value Prefs** | `shared_preferences` | `lib/core/constants/storage_keys.dart` |
| **Local Media** | `on_audio_query` + `photo_manager` + filesystem fallback + `get_thumbnail_video` | `lib/core/service/media/impl/local_media_service_impl.dart` |
| **Audio Engine** | `just_audio` + `audio_session` + `audio_service` | `lib/core/service/audio/impl/audio_player_service_impl.dart` |
| **Video Engine** | `video_player` | `lib/features/videos/video_player_screen.dart` |
| **Networking** | `dio` + `talker_dio_logger` + `connectivity_plus` | `lib/core/network/endpoints/api_endpoints.dart` (`https://api.audius.co/v1`) |
| **Localization** | `flutter_localizations` + ARB (`en` LTR, `ar` RTL) | `lib/core/l10n/app_en.arb`, `app_ar.arb` |
| **Other Plugins** | `permission_handler`, `image_picker`, `share_plus`, `disk_space_plus`, `qr_flutter`, `url_launcher`, `package_info_plus` | `pubspec.yaml` |

---

## 2. Persistence Schema & Storage Keys

### Drift SQLite Tables (`maxler_player.sqlite`, v1)
| Table | Columns | Primary Key / Relations |
| :--- | :--- | :--- |
| `Playlists` | `id`, `name`, `formatTag` (default `'LOCAL'`), `createdAt` | Auto-increment `id` |
| `PlaylistSongs` | `id`, `playlistId`, `songId`, `title`, `artist`, `duration`, `path` | FK `playlistId -> Playlists.id` (`ON DELETE CASCADE`) |
| `Favorites` | `songId`, `title`, `artist`, `addedAt` | PK `songId` |
| `PlaybackStats` | `songId`, `playCount` (default `1`), `lastPlayedAt`, `isRecent` (default `true`) | PK `songId` |

### `SharedPreferences` Keys (`LocalStorageKeys`)
- `has_completed_onboarding_key`
- `theme_mode_key`
- `language_code_key`
- `permissions_key`
- `user_alias_key`
- `user_photo_path_key`
- `oled_black_mode_key`

> **Note:** No `SharedPreferences` keys exist for Bit-Perfect, Gapless Playback, ReplayGain, EQ presets/bands, Shuffle, Repeat, or Volume.

---

## 3. Complete Route & Screen Inventory

`AppStartupManager` determines post-splash route:
1. `!hasCompletedOnboarding` → `/onboarding`
2. `!permissionsKey` → `/permissions`
3. Otherwise → `/home` (`MainScreen` shell with 5 tabs inside `IndexedStack`)

| Route / Tab | Screen Class | Scope | Status in Code |
| :--- | :--- | :--- | :--- |
| `/splash` | `SplashScreen` | App boot & routing | Implemented |
| `/onboarding` | `OnboardingScreen` (3 pages) | First-run privacy & feature carousel | Implemented |
| `/permissions` | `PermissionScreen` | Storage/media permission request or skip | Implemented |
| `/home` (Tab 0) | `HomeScreen` (in `MainScreen`) | Greeting, stats, shuffle/rescan, Continue Watching, Jump Back In, Vaults grid, Sound Check card | Implemented (see findings on Sound Check) |
| `/home` (Tab 1) | `MusicScreen` (in `MainScreen`) | Search, filter chips, sort sheet, list/grid toggle, track cards & options sheet | Implemented |
| `/home` (Tab 2) | `VideosScreen` (in `MainScreen`) | Video count, search bar, video cards, options sheet (rename/delete/share/info) | Implemented (**destructive rename/delete**) |
| `/home` (Tab 3) | `PlaylistsScreen` (in `MainScreen`) | `PlaylistsHeaderActions`, Smart Crates 2×2 grid, `CustomPlaylistsSection`, Backup card | **Implemented (live verified!)** (`Backup`/`Play`/`BatchEdit` BLoC handlers remain stubs) |
| `/home` (Tab 4) | `SettingsScreen` (in `MainScreen`) | DSP section, Storage section (real temp cache delete), Appearance & Language, Privacy & About | **Partial** (DSP switches still local booleans, not wired to `AudioPlayerService`!) |
| `/player` | `NowPlayingScreen` | Full-screen audio player, artwork, favorite, seek, volume, controls, quick pills, sheets | **Partial** (shuffle/repeat wired to engine, UI doesn't sync on reopen; EQ still local state) |
| `/videoPlayer` | `VideoPlayerScreen` | Fullscreen video playback, ±10s double-tap, BoxFit, speed, lock, share | Implemented (see network fallback risk) |
| `/profile` | `ProfileScreen` | Alias edit, avatar photo picker/presets, storage vault stats, bit-perfect switch, history & about links | Implemented |
| `/history` | `HistoryScreen` | Listening/viewing history | Implemented |
| `/favorites` | `FavoritesScreen` | Favorites smart crate with search & playback | Implemented |
| `/mostPlayed` | `MostPlayedScreen` | Most played smart crate ranked by `PlaybackStats` | Implemented |
| `/recentlyAdded` | `RecentlyAddedScreen` | Recently added smart crate | Implemented |
| `/hiRes` | `HiResScreen` | Hi-Res lossless smart crate with codec filter chips & search | Implemented |
| `/playlistDetail` | `PlaylistDetailScreen` | Custom playlist tracks & management | **Implemented** (opened via `MaterialPageRoute` from `CustomPlaylistsSection`) |
| `/more` | `MoreScreen` | Utilities hub (`FM Radio`, `Online Music`) | Implemented |
| `/fmRadio` | `FmRadioScreen` | 21 Cairo FM preset stations, search by name/freq, live stream player | Implemented (hardcoded AR strings; shared URLs) |
| `/onlineMusic` | `OnlineMusicScreen` | Audius API discovery, search, region chips, Quran banner, hero card, trending, artists, track player sheet | Implemented (hardcoded AR strings; depends on live API) |
| `/about` | `AboutScreen` | Version/build info, features, specs, QR card (copy/share), update check, social links | Implemented |
| `/settings` | *(Route constant exists in `AppRoutes`)* | **Not registered in `app_router.dart`** (Settings is rendered only as Tab 4) | Dead route constant |

### Bottom Sheets & Dialogs Identified
- `AudioSortBottomSheet` (`home/screens/widgets/`)
- `MusicTrackOptionsSheet` (`music/widgets/`)
- `VideoOptionsSheet` (`videos/widgets/`)
- `NowPlayingEqSheet` (`player/widgets/`) — titled "10-Band" but renders **5 sliders**, local state only
- `NowPlayingSpeedSheet` (`player/widgets/`)
- `NowPlayingTimerSheet` (`player/widgets/`)
- `NowPlayingLyricsSheet` (`player/widgets/`)
- `NowPlayingQueueSheet` (`player/widgets/`)
- `NowPlayingOptionsSheet` (`player/widgets/`)
- `CreatePlaylistBottomSheet` (`playlists/widgets/`) — **unused on `PlaylistsScreen`**
- `AddToPlaylistBottomSheet` (`playlists/widgets/`)
- `PlaylistOptionsSheet` (`playlists/widgets/`)
- `SelectPhotoBottomSheet` (`profile/widgets/`)
- `_EditAliasDialog` (`profile/profile_screen.dart`)
- `TrendingTracksBottomSheet` & `OnlineTrackPlayerSheet` & `PlayUrlBottomSheet` (`online_music/presentation/widgets/`)
- `QuickActionsBottomSheet` (`main/widgets/`)
- `AppErrorDialog` (`core/widgets/`)

---

## 4. Business Rules Discovered in Code

1. **Startup Routing (`AppStartupManager`):** Onboarding flag checked before permissions flag; once both are true, app lands on `/home`.
2. **Audio Media Discovery (`LocalMediaServiceImpl`):**
   - Queries Android `MediaStore` via `on_audio_query` first (request-deduplicated).
   - Falls back to recursive filesystem scan over `Music`, `Download`, `Downloads`, `Podcasts`, `Audio`, `DCIM` for `.flac`, `.mp3`, `.wav`, `.aac`, `.m4a`, `.ogg`, `.opus`, `.dsd`.
   - Sorts cached tracks in a background isolate (`_sortAudioTracksInIsolate`) by `title`, `artist`, `album`, `duration`, `fileSize` — **`dateAdded` returns `cmp = 0` (no-op when cached)**.
3. **Video Media Discovery (`LocalMediaServiceImpl`):**
   - Queries `PhotoManager` (`page: 0`, `size: 200`, requests `videos` + `storage` permissions).
   - Falls back to recursive scan over `Download`, `Downloads`, `Movies`, `DCIM`, `Videos` for `.mp4`, `.mkv`, `.avi`, `.mov`, `.webm`, `.3gp`.
   - Calls `VideoThumbnail.thumbnailData` when asset thumbnail is null; assigns Unsplash fallback `_coverWallpapers`.
   - Generates resolution tag as `'${asset.width}p'` (uses **width**, not standard height — e.g., vertical `464×832` displays `464p`).
4. **Destructive Video Operations:**
   - `renameVideo()` physically renames the file on disk (copy+delete fallback) and calls `scanMedia`.
   - `deleteVideo()` permanently calls `File.delete()` on disk and removes from cache.
5. **Audio Playback (`AudioPlayerServiceImpl`):**
   - Appends `?app_name=MaxlerPlayer` for `api.audius.co` stream URLs.
   - Resets volume to `1.0` on every `playTrack()` call (`await _player.setVolume(1.0)`).
   - Clamps volume to `[0.0, 1.0]` and speed to `[0.25, 4.0]`.
   - Sleep timer supports countdown durations (`Timer.periodic`) and `endOfTrack` (`ProcessingState.completed`).
   - `isBitPerfectEnabled`, `isGaplessPlaybackEnabled`, `isReplayGainEnabled` are plain in-memory booleans with no audio engine or storage side effect.
6. **Playlists (`PlaylistsBloc`):**
   - Auto-seeds 4 default playlists (`Late Night Chill`, `Roadtrip Heavy Bass`, `Acoustic & Classical Sessions`, `Offline Video Mixtape`) with **hardcoded track count strings** when DB is empty.
   - `PlayPlaylistEvent`, `BatchEditPlaylistsEvent`, and `BackupPlaylistsMetadataEvent` are empty no-op handlers.
7. **Home Vault Routing (`HomeScreen`):**
   - Routes vault card taps by matching English/Arabic substrings (`'favorite'`/`'المفضلة'`, `'سجل'`/`'history'`), icon check (`folder_special_rounded`), or triggers rescan.
8. **Video Player (`VideoPlayerScreen`):**
   - On missing local file or decoder init exception, silently falls back to streaming remote sample `https://flutter.github.io/assets-for-api-docs/assets/videos/bee.mp4`.
   - `dispose()` calls `serviceLocator<AudioPlayerHandler>().stop()`.
   - Double-tap zones occupy left/right `35%` screen width (`±10s`).
   - `BoxFit` cycles `contain → cover → fill → contain`.
   - Playback speeds cycle `[0.5, 0.75, 1.0, 1.25, 1.5, 2.0]`.
9. **FM Radio (`FmRadioPresets`):**
   - Contains 21 preset Cairo stations; several stations share identical stream URLs (e.g., `radio_masr`, `middle_east`, `greater_cairo`, `voice_of_arabs`, `general_programme` share `https://live.radiomasr.net/RADIOMASR`).
   - Auto-selects the first station on screen load (`RadioStationPressed(stations.first.id)`).
10. **Online Music (`OnlineMusicScreen`):**
    - Uses Audius API v1 (`https://api.audius.co/v1`).
    - Triggers `FetchTrendingArtists`, `FetchOnlineTracks`, and `SyncActiveTrack` on mount.
    - Popular Artists "عرض الكل" button has an empty `onPressed: () {}` callback.
11. **Settings (`SettingsScreen`):**
    - `AppLanguage` (`en`/`ar`), `ThemeMode` (`system`/`light`/`dark`), and `oledBlackMode` are persisted via `AppCubit` → `SharedPreferences`.
    - Bit-Perfect, Gapless, and ReplayGain switches are local `State` booleans in `_SettingsScreenState` (reset on rebuild/restart and disconnected from `ProfileBloc` and `AudioPlayerService`).

---

## 5. Pre-Test Findings & Discrepancies (Phase 01 Refreshed — 14:35)

> **Uncommitted working-tree update:** Between 13:56 and 14:35, 14 `lib/` files were modified and 2 files were deleted (`online_music_genre.dart`, `online_music_genre_chips.dart`), and `qa/BUG_REPORT.md` marked `BUG-001`–`BUG-010` as "FIXED". The table below records the **independently verified** status of each item against actual code and live `inspect_screen`.

| ID | Category | Current Status | Summary & Verified Evidence |
| :--- | :--- | :--- | :--- |
| `DISC-001` | Accessibility / Testability | **Confirmed Bug (Still Open)** | Top-bar More (`Key('btn_more')`), Profile (`Key('btn_profile')`), mini-player Play/Pause, playlist Play buttons, `NowPlayingControls`, and video `⋮` still expose **no `a11y` / `resource-id`**. Verified live (`14:35`). Flutter `Key(...)` does NOT export Android `rid` to Maestro `id:`. |
| `DISC-002` | Accessibility | **Fixed (New Regression `DISC-017`)** | `MainBottomNavBar` now uses `Semantics(button: true, selected: isSelected, label: item.label)` — verified live: tabs are `android.widget.Button` and active tab reports `selected: true`. |
| `DISC-017` | Accessibility / Testability | **Confirmed Bug (New Regression)** | Because `MainBottomNavBar` wraps `Text(item.label)` inside `Semantics(label: item.label)` without `excludeSemantics: true`, Android merges both labels into **duplicated text** (`a11y: "الرئيسية\nالرئيسية"`, `"الموسيقى\nالموسيقى"`, etc.). Verified live (`14:35`). |
| `DISC-003` | Accessibility / Testability | **Confirmed Bug (Still Open)** | Root `android.view.View` (`[0,0][1080,2340]`) is `clickable: true` and duplicates the active tab's `a11y` label (verified live: `"قوائم التشغيل"` at `14:35`). |
| `DISC-004` | Functional / Media Badge | **Fixed in Code (Pending Runtime Verify)** | `local_media_service_impl.dart` now computes `minDim`/`maxDim` for `resTag = '${minDim}p'` and `resolution = '${maxDim}x$minDim'`. |
| `DISC-005` | Playlists | **Partially Fixed** | `PlaylistsScreen` now mounts `PlaylistsHeaderActions` + `CustomPlaylistsSection` (live verified: `قوائم مخصصة (5)`); fake default seeding removed from `PlaylistsBloc`. `PlayPlaylistEvent`, `BatchEditPlaylistsEvent`, and `BackupPlaylistsMetadataEvent` remain empty no-ops. |
| `DISC-006` | Smart Crates | **Implementation Gap / Stub (Open)** | `SmartCratesSection` still displays hardcoded counts (`'128'`, `'45'`, `'64'`, `'88'`; verified live at `14:35`: `64 مقطع • استماع مكثف`, `88 مقطع • 24-bit / 96kHz+`). |
| `DISC-007` | Settings / DSP & Cache | **Partially Fixed** | `clearTempAudioCache` now deletes/recreates `getTemporaryDirectory()` (pending runtime verify). `AudioPlayerServiceImpl` persists `dsp_bit_perfect`/`dsp_gapless`/`dsp_replay_gain` in `SharedPreferences`, **but `SettingsScreen` switches are still disconnected local booleans**! |
| `DISC-008` | Audio Player / EQ | **Partially Fixed** | `NowPlayingEqSheet` now renders 10 bands (`31Hz`–`16kHz`) horizontally, **but** remains local widget state only (not wired to DSP/storage; presets do not update sliders; title hardcoded English). |
| `DISC-009` | Audio Player Controls | **Fixed in Code (Pending Runtime Verify)** | `NowPlayingScreen` now calls `audioPlayerService.setShuffleModeEnabled(_isShuffle)` and `setLoopMode(_isRepeat ? LoopMode.one : LoopMode.off)` (SnackBar: `'Repeat Track On'`). UI flags still do not sync from engine on reopen; `_sleepTimerText` still defaults to `'30 min'`. |
| `DISC-010` | Audio Volume Rule | **Fixed in Code (Pending Runtime Verify)** | Removed `await _player.setVolume(1.0);` in `AudioPlayerServiceImpl.playTrack()`. |
| `DISC-011` | Sound Check Card | **Suspected Issue (Open)** | `SoundCheckCard` is still always rendered on Home (`noTracksStoredYet`) and dispatches `path: ''`. |
| `DISC-012` | Video Player Offline Guarantee | **Fixed in Code (Pending Runtime Verify)** | Removed remote `bee.mp4` fallback in `VideoPlayerScreen`; missing/failed local files now show local error state. |
| `DISC-013` | Localization | **Confirmed Code Finding (Open)** | Hardcoded mixed-locale strings remain in `fm_radio_screen.dart`, `online_music_screen.dart`, `now_playing_screen.dart`, `now_playing_eq_sheet.dart`, `playlists_screen.dart` (`'No Custom Playlists Yet'`), and `main_mini_player.dart` (`'PLAYING'`). |
| `DISC-014` | Routing Consistency | **Confirmed Code Finding (Open)** | `AppRoutes.settings` is unused in `app_router.dart`; `HomeScreen`/`VideosScreen`/`CustomPlaylistsSection` use `MaterialPageRoute` instead of `go_router`. |
| `DISC-015` | Sort Logic | **Suspected Issue (Open)** | `_sortAudioTracksInIsolate` still treats `AudioSortType.dateAdded` as `cmp = 0` when sorting cached tracks. |
| `DISC-016` | Online Music UI | **Implementation Gap / Stub (Open)** | `OnlineMusicScreen` Popular Artists `"عرض الكل"` button still has empty `onPressed: () {}`. Also note: `online_music_genre.dart` and `online_music_genre_chips.dart` were deleted in the working tree. |
