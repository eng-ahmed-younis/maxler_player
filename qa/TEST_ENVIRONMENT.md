# Maxler Player — Test Environment & Preconditions

**Discovery Timestamp:** 2026-12-21 14:35 (Phase 01 — Refreshed after build update)  
**Project Root:** `D:\Android\Projects\maxler_player`  
**Git HEAD:** `ec52b9c` — *feat: enhance localization with new messages for music library and scanning status*  
**Git Working Tree:** **Dirty** — 14 modified files and 2 deleted files under `lib/` (uncommitted QA fix pass) + untracked `qa/` directory (`?? qa/`)

---

## 1. Host & Tooling Verification

| Tool | Status | Verified Details |
| :--- | :---: | :--- |
| **Host OS** | Verified | Windows |
| **ADB** | **Connected** | Detected `RKCY700M05L` (`transport_id:2`, state `device`). Note: requires running outside the restricted Windows sandbox to reach the local ADB daemon. |
| **Maestro CLI** | **Verified** | Version `2.14.0` (`D:\Android\maestro\maestro\bin\maestro.bat` and on `PATH`) |
| **Maestro MCP** | **Connected** | `list_devices`, `take_screenshot`, `inspect_screen` executed successfully on `RKCY700M05L` |
| **Maestro Viewer** | **Available** | `http://127.0.0.1:9999/` |

### Maestro MCP Connected Device List (`list_devices`)

| Device ID | Name | Platform | Type | Connected | Notes |
| :--- | :--- | :--- | :--- | :---: | :--- |
| `RKCY700M05L` | `RKCY700M05L` | `android` | `real` | **Yes** | Primary physical Samsung test device |
| `Medium_Phone` | `Medium_Phone` | `android` | `emulator` | No | Candidate for destructive/first-run flows once booted |
| `chromium` | `Chromium Web Browser` | `web` | `browser` | No | Out of scope for Android QA |

---

## 2. Physical Device Specification (`RKCY700M05L`)

| Property | Value |
| :--- | :--- |
| **Manufacturer** | `samsung` |
| **Model** | `SM-A366B` (`product:a36xqnaxx`, `device:a36xq`) |
| **Android Version** | `17` (API Level `37`) |
| **One UI Version** | `90000` |
| **Build Display ID** | `CP2A.260605.016.A366BXXUCDZIF` |
| **Primary ABI** | `arm64-v8a` |
| **Screen Size** | `1080 × 2340` px |
| **Screen Density** | `450 dpi` |
| **System Locale (`persist.sys.locale`)** | `ar-EG` (RTL) |
| **Product Locale (`ro.product.locale`)** | `en-GB` |
| **System UI Overlays Present** | Samsung status bar (`com.android.systemui`), Samsung Edge Panel handle (`com.sec.android.app.launcher:id/trigger_container`, `a11y: "لوحات جانبية"`) |

> **Note:** On Android 17 (API 37), verify compatibility with `targetSdk=36` and `photo_manager` / `on_audio_query` scoped media permissions.

---

## 3. Installed Application & Build Verification

| Attribute | Value |
| :--- | :--- |
| **Package ID (`applicationId`)** | `com.example.maxler_player` |
| **Android Namespace** | `com.example.maxler_player` |
| **Launcher Activity** | `com.example.maxler_player/.MainActivity` (currently `topResumedActivity`) |
| **App Label** | `Maxler Player` |
| **Version Name / Code** | `1.0.0` / `1` (`pubspec.yaml`: `1.0.0+1`) |
| **minSdk / targetSdk** | `24` / `36` |
| **Build Flags** | `DEBUGGABLE`, `HAS_CODE`, `ALLOW_CLEAR_USER_DATA` |
| **Signing Key** | Debug signing (`android/app/build.gradle.kts` uses debug signing for release too) |
| **Backup Allowed** | `android:allowBackup="false"` |
| **Cleartext Traffic** | `android:usesCleartextTraffic="true"` |
| **First Install Time** | `2026-12-19 19:42:30` |
| **Last Update Time** | `2026-12-21 14:33:34` *(rebuilt & reinstalled after uncommitted `lib/` changes)* |
| **Local SQLite DB Path** | `<appDocumentsDir>/maxler_player.sqlite` (Drift schema v1) |
| **Dart SDK Constraint** | `^3.13.2` |

### Registered Android Components
- **Activity:** `.MainActivity` (`MAIN` / `LAUNCHER`, `singleTop`)
- **Service:** `com.ryanheise.audioservice.AudioService` (`foregroundServiceType="mediaPlayback"`, `MediaBrowserService`)
- **Receiver:** `com.ryanheise.audioservice.MediaButtonReceiver` (`MEDIA_BUTTON`)
- **Providers:** `ShareFileProvider`, `ImagePickerFileProvider`, `InitializationProvider`

### App Permissions Matrix (Observed on `RKCY700M05L`)

| Permission | Declared | Runtime Status | QA Impact |
| :--- | :---: | :---: | :--- |
| `INTERNET` | Yes | Granted (install) | Needed for FM Radio, Online Music (Audius API), and video fallback URL |
| `ACCESS_NETWORK_STATE` | Yes | Granted (install) | Used by `connectivity_plus` |
| `FOREGROUND_SERVICE` / `_MEDIA_PLAYBACK` | Yes | Granted (install) | Required for background audio playback |
| `WAKE_LOCK` | Yes | Granted (install) | Required for uninterrupted background playback |
| `READ_MEDIA_AUDIO` | Yes | **Granted** (`USER_SET`) | Audio library scanning works |
| `READ_MEDIA_VIDEO` | Yes | **Granted** (`USER_SET`) | Video deck scanning works |
| `READ_MEDIA_IMAGES` | Yes | **Granted** (`USER_SET`) | Gallery photo selection |
| `READ_MEDIA_VISUAL_USER_SELECTED` | Yes | **Granted** (`USER_SET`) | Partial visual media access flag |
| `ACCESS_LOCAL_NETWORK` | Yes | **Granted** | System runtime permission |
| `POST_NOTIFICATIONS` | Yes | **Denied** | **Blocks/affects media playback notification controls test (`TC-AUD-006`)** |
| `CAMERA` | Yes | **Denied** | Blocks live camera avatar capture unless granted on test device/emulator |
| `READ_EXTERNAL_STORAGE` (`maxSdkVersion="32"`) | Yes | N/A (API 37) | Applies only to Android 12L and below |

---

## 4. Baseline App State Observed on Physical Device (Restore Targets)

Initial capture at `2026-12-21T13:32` (Home tab) and refreshed capture at `2026-12-21T14:35` (Playlists tab, post-update `14:33:34`):
- **Active Screen (14:35):** Playlists (`قوائم التشغيل`), tab index `3` (`selected: true` verified live!)
- **Active App Language:** Arabic (`ar`, RTL layout)
- **Active Theme:** Dark (yellow/gold accent; exact `oledBlackMode` toggle state to be recorded when opening Settings in Phase 02)
- **Mini-Player State:** Loaded with an existing local audio track (`active_track_content`, paused)
- **Indexed Library Counts Displayed (13:32 Home snapshot):** `186` audio tracks, `11` videos (personal device media — **do not modify/delete/expose**)
- **Existing Custom Playlists Visible (14:35 live snapshot):** 5 playlists (`قوائم مخصصة (5)`) — 4 previously seeded defaults + 1 user/test playlist (`My Custom Playlist`), all currently showing `0 tracks · Custom Vault`

> **Note:** Exact baseline counts are recorded solely to detect accidental data loss or scan regressions. Personal track/video filenames are intentionally excluded.

---

## 5. Existing Automated Unit/Integration Tests

| Path | Count | Scope |
| :--- | :---: | :--- |
| `test/widget_test.dart` | 3 unit tests | `AppStartupManager.determineInitialRoute()` (onboarding, permissions, home) |
| `integration_test/` | 0 files | Empty directory |

---

## 6. Selector & Testability Baseline

Static scan across all Dart files in `lib/` (refreshed `2026-12-21 14:35`):
- **`Semantics(identifier: ...)` test IDs:** **0 found**
- **`semanticsLabel:` attributes:** **0 found**
- **`Semantics(...)` wrappers:** **1 found** (`main_bottom_nav_bar.dart:52` — sets `label`, `button: true`, `selected: isSelected`, and `key: Key('nav_item_$index')`)
- **`Key(...)` usage for test IDs:** `Key('nav_item_$index')`, `Key('btn_more')`, `Key('btn_profile')` exist in Flutter widget code, **but do NOT map to Android `resource-id` (`rid`) for Maestro `id:` selectors**.
- **Live Hierarchy (`inspect_screen`) Verification on `Playlists` (`2026-12-21 14:35`):**
  - App elements still expose **no `rid` (`resource-id`)** and **no `txt`** — all labels appear under `a11y` (`content-desc`), which Maestro maps to `text:`.
  - **Improved:** Bottom nav tabs now expose `android.widget.Button` with `selected: true` on the active tab (`قوائم التشغيل`).
  - **New regression:** Wrapping `Text(item.label)` inside `Semantics(label: item.label)` **duplicates** every bottom nav label (`a11y: "الرئيسية\nالرئيسية"`, `"الموسيقى\nالموسيقى"`, etc.) — breaks exact `tapOn: "الرئيسية"` matching unless regex or `excludeSemantics` is used.
  - **Still unlabeled:** Top-bar More button (`btn_more`), top-bar Profile avatar button (`btn_profile`), mini-player Play/Pause button, custom playlist Play buttons, video card overflow (`⋮`) menu.
  - Root view `[0,0][1080,2340]` remains `clickable: true` and duplicates the active tab's `a11y` label (e.g., `"قوائم التشغيل"` / `"الرئيسية"`).

---

## 7. Required Test Media Files & Preconditions

Do **not** rely on the user's personal WhatsApp/voice-recording/camera media for repeatable QA assertions. Provision a **disposable QA media folder** before running media-specific execution phases:

**Proposed Disposable Device Folder:** `/storage/emulated/0/Music/MaxlerQATest/` and `/storage/emulated/0/Movies/MaxlerQATest/`

### Disposable Audio Fixtures
| Fixture Filename | Format / Spec | Duration | Purpose |
| :--- | :--- | :---: | :--- |
| `qa_track_alpha.mp3` | MP3, 320 kbps, 44.1 kHz, ID3 tags (`QA Artist A` / `QA Album 1`) | `00:30` | Play/pause, seek, next/prev, search, sort, playlist add/remove, favorites |
| `qa_track_beta.mp3` | MP3, 128 kbps, 44.1 kHz, ID3 tags (`QA Artist B` / `QA Album 2`) | `00:45` | Track switching, queue ordering, multi-track sort |
| `qa_track_arabic_عنوان.m4a` | M4A/AAC, Arabic title metadata | `00:15` | RTL metadata rendering & Arabic search filtering |
| `qa_track_hires.flac` | FLAC, 24-bit/96 kHz | `00:30` | Hi-Res Lossless crate filtering (`FLAC`) & codec badge display |
| `qa_track_wav.wav` | WAV, 16-bit/44.1 kHz | `00:15` | WAV format scanning & fallback parser verification |
| `qa_track_corrupt.mp3` | Truncated/invalid 1 KB file | N/A | Negative playback error handling (do not crash) |
| `qa_track_opus.opus` | OPUS | `00:15` | Extended format scan verification |

### Disposable Video Fixtures
| Fixture Filename | Format / Spec | Resolution / Duration | Purpose |
| :--- | :--- | :---: | :--- |
| `qa_video_landscape.mp4` | MP4 (H.264/AAC) | `1280×720`, `00:30` | Playback, double-tap ±10s seek, BoxFit cycling, lock mode, speed |
| `qa_video_portrait.mp4` | MP4 (H.264/AAC) | `720×1280`, `00:15` | Portrait aspect ratio & width-vs-height badge verification |
| `qa_video_rename_target.mp4` | MP4 (H.264/AAC) | `640×360`, `00:05` | Safe disposable rename/delete test target (**never personal files**) |
| `qa_video_corrupt.mp4` | Truncated/invalid 1 KB file | N/A | Negative video decoder/error-state check (watch for network fallback!) |

### Additional Preconditions Matrix
| Test Area | Precondition | Physical Device Ready? |
| :--- | :--- | :---: |
| Core navigation / UI / RTL-LTR | App installed & onboarded | **Yes** |
| First-run onboarding & permission denial | Clean app state (`clearState`) | **No** — requires **emulator (`Medium_Phone`)** |
| Background notification controls | `POST_NOTIFICATIONS` granted | **No** — currently **denied** on `RKCY700M05L` |
| Camera avatar capture | `CAMERA` granted + physical camera | **No** — currently **denied** on `RKCY700M05L` |
| FM Radio & Online Music (positive) | Active Wi-Fi/Cellular + reachable external hosts (`api.audius.co`, radio URLs) | Verify before Phase 02 |
| FM Radio & Online Music (negative offline) | Airplane mode / network disabled (restore immediately after!) | Verify before Phase 02 |
| Destructive video rename/delete | Disposable `qa_video_rename_target.mp4` pushed to `MaxlerQATest/` | **No** — not provisioned yet |

---

## 8. Safe Testing Strategy

1. **Two-Tier Device Strategy**
   - **Physical Device (`RKCY700M05L`, Samsung SM-A366B):** Non-destructive functional, playback, UI/UX, RTL/LTR, performance, and regression tests using disposable `QA_TEST_*` entities. **Zero `clearState`, zero personal media modifications.**
   - **Android Emulator (`Medium_Phone`):** Cold-start onboarding, permission grant/deny/skip flows, empty-library first-run state, destructive rename/delete tests, and corrupted-file tests.
2. **State Backup & Restoration Protocol**
   - Every test modifying language, theme, OLED mode, alias, speed, or network state includes explicit cleanup/restore steps in the same flow.
   - Verify baseline restoration visually via `take_screenshot` / `inspect_screen` at the end of each phase.
3. **Incremental Execution & Evidence**
   - Run one modular flow at a time via Maestro MCP, inspect real output + Logcat on anomalies, save results immediately to `qa/TEST_RESULTS.md`.
4. **No Production Code Changes**
   - Selector gaps are documented as defects with remediation recommendations (e.g., adding `Semantics(identifier: ...)` in a future dev PR), never edited during QA.
