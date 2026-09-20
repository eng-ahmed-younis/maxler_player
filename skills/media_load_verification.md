---
name: media-load-verification
description: Verifies that native local audio tracks (songs) and video files are loaded, scanned, and rendered successfully in Maxler Player before marking a task as completed.
---

# Media Load Verification Skill Protocol

Use this skill protocol to verify that both local audio tracks (songs) and video files are properly scanned, indexed, loaded into BLoC state, and displayed in the UI before completing any media or player-related task.

---

## 1. Songs (Audio Tracks) Verification

### Pre-requisites & Permissions
1. **Permission Check**:
   - Android: Ensure `ph.Permission.audio` (API 33+) or `ph.Permission.storage` (API <33) is checked via `PermissionManager`.
   - iOS: Ensure `ph.Permission.mediaLibrary` / `photos` is checked.

2. **OnAudioQuery Scan & MediaStore Indexing**:
   - `OnAudioQuery.querySongs()` must be called directly without restrictive status guards that prevent fetching system tracks.
   - Fallback directory scanning must perform **recursive** directory traversals (`dir.list(recursive: true)`) so subfolders (e.g., `/Music/Artist/Album/01.mp3` or `/Download/Telegram/audio.mp3`) are fully indexed.

3. **Cache Policy**:
   - If storage scan is empty (e.g. before permissions are granted), demo tracks may be returned temporarily, but `_cachedAudioTracks` MUST NOT be locked to demo tracks permanently.
   - Once permissions are granted or a rescan occurs, `_cachedAudioTracks` must update with real songs from device storage.

4. **BLoC & UI Rendering**:
   - `MusicBloc` state (`audioTracks`, `filteredTracks`, `audioCount`) must contain the loaded tracks.
   - `MusicScreen` must render `MusicTrackCard` or `MusicGridTrackCard` list/grid views without endless scanning indicators.

---

## 2. Video Files Verification

### Pre-requisites & Permissions
1. **PhotoManager & Filesystem Scans**:
   - Videos must be queried via `PhotoManager.getAssetPathList(type: RequestType.video)` or directory scanning across `/Movies`, `/Download`, `/DCIM`, `/Videos`.

2. **Ghost File Filter**:
   - Stale MediaStore entries for renamed or deleted files (`!File(path).existsSync()`) must be filtered out to prevent duplicate or non-playable ghost items.

3. **In-Place Operations**:
   - Renaming or deleting a video must update `videoFiles` **in-place** at its exact index.
   - Renaming MUST NOT duplicate items or push the renamed video to the end of the list.

4. **BLoC & UI Rendering**:
   - `HomeBloc` state (`videoFiles`, `recentVideos`, `videoCount`) must accurately reflect the indexed videos.
   - `VideosScreen` must render video cards with valid thumbnails, duration badges, and single 3-dot option menus.

---

## 3. Pre-Completion Verification Checklist

Before finishing any media task, execute the following checklist:

- [ ] **Static Code Analysis**: Run `flutter analyze` and confirm 0 errors and 0 warnings.
- [ ] **Audio Load Check**: Verify `MusicBloc` loads songs from storage and updates `audioTracks` / `audioCount`.
- [ ] **Video Load Check**: Verify `HomeBloc` loads videos from storage and updates `videoFiles` / `videoCount`.
- [ ] **In-Place Update Check**: Verify renaming or deleting media updates the state in-place without duplicate cards.
- [ ] **No Spurious Rescans**: Ensure playback or navigation actions do not trigger unintended storage rescans or popup snackbars.

---

## 4. Quick Verification Commands

```bash
# Analyze project files
flutter analyze

# Run unit / bloc tests
flutter test
```
