# Maxler Player — Mandatory QA Rules & Governance

**Effective Date:** 2026-12-21  
**Applies To:** Phase 01 and all subsequent QA phases for **Maxler Player** (`com.example.maxler_player`)  
**Owner:** Senior Mobile QA Automation Architect  
**Status:** Mandatory — zero exceptions without explicit user approval

---

## 1. Non-Negotiable Safety & Integrity Rules

1. **Never modify production source code.**
   - All files under `lib/`, `android/`, `ios/`, `assets/`, `pubspec.yaml`, and `pubspec.lock` are **read-only** during QA phases.
   - Defects, missing test IDs, accessibility gaps, and stubbed logic must be logged in QA reports — never patched silently in place.
2. **Never clear application data on the physical device.**
   - Commands such as `adb shell pm clear com.example.maxler_player`, Maestro `clearState: true`, or uninstalling/reinstalling the app are **strictly prohibited** on the physical device (`RKCY700M05L` / Samsung SM-A366B).
   - First-run flows (onboarding, permission prompt) requiring clean state must be run only on an isolated emulator or dedicated disposable test device/profile.
3. **Never delete, modify, or expose personal media files.**
   - Never invoke `LocalMediaServiceImpl.deleteVideo()` or `renameVideo()` against any personal user file.
   - Never run `adb shell rm`, `mv`, or destructive filesystem operations outside a dedicated disposable test folder (e.g., `/storage/emulated/0/MaxlerQATest/`).
   - Never print, log, or commit personal media filenames, call recordings, phone numbers, WhatsApp filenames, or private metadata in QA reports, screenshots shared externally, or YAML flows. Refer to personal media generically (e.g., `<existing_audio_track>`, `<existing_video_file>`).
4. **Use disposable test data.**
   - All created playlists, edits, searches, media renames/deletes, and database-mutating tests must use clearly prefixed disposable entities (e.g., `QA_TEST_Playlist_01`, `qa_sample_440hz.wav`, `qa_sample_video_5s.mp4`).
   - Clean up disposable playlists and test files immediately after the test completes, or record cleanup status explicitly.
5. **Execute real tests using Maestro MCP.**
   - Do not fabricate, assume, or copy historical pass/fail results from documentation or static code reading.
   - Only mark a test `PASS` after executing it against a real connected device/emulator via Maestro MCP (or verified ADB/Flutter test runner where appropriate) and verifying actual observed UI/state outcomes.
6. **Use ADB Logcat when necessary.**
   - Capture filtered `adb -s RKCY700M05L logcat` output around crashes, playback failures, plugin errors, permission denials, network errors, and silent exceptions (`debugPrint` / caught `catch (_)` blocks).
   - Always sanitize log snippets before saving to `qa/logs/` to ensure no personal filenames or sensitive tokens are exposed.
7. **Distinguish confirmed bugs from suspected issues.**
   - Every finding must carry an explicit classification:
     - **Confirmed Bug:** Reproduced on device or directly proven via live hierarchy/screenshot/logcat/command output.
     - **Suspected Issue (Code Risk):** Identified via static source analysis, pending runtime reproduction on device.
     - **Implementation Gap / Stub:** Feature UI exists, but underlying business logic or persistence is missing/no-op in source code.
     - **Blocked / Precondition Gap:** Cannot be verified without specific test media, network state, permission grant, or isolated emulator.
8. **Record `PASS`, `FAIL`, `BLOCKED`, and `NOT RUN` statuses accurately.**
   - Never omit skipped/unexecuted tests or round pass rates to 100% by excluding blocked/not-run items.
   - Standard status definitions:
     - **`PASS`** — Executed on target build; all assertions and side effects verified with evidence.
     - **`FAIL`** — Executed on target build; actual behavior contradicted expected behavior (defect ID required).
     - **`BLOCKED`** — Could not be executed due to environment, safety rule, missing test data, missing selector, or upstream defect.
     - **`NOT RUN`** — Planned and documented, not yet executed in the current QA cycle.
9. **Save incremental results after each test.**
   - Update the active test results log immediately after each test or flow completes — never wait until the end of a full suite run (prevents evidence loss if a device disconnects or app crashes).
10. **Restore application settings changed during testing.**
    - Before modifying any preference, record its baseline value.
    - Baseline observed on `RKCY700M05L` during Phase 01 (2026-12-21):
      - App language: **Arabic (`ar` / RTL)**
      - Theme mode: **Dark** (verify exact `ThemeMode` vs `oledBlackMode` before Phase 02 toggle tests)
      - System locale: **`ar-EG`** (`ro.product.locale`: `en-GB`)
      - Runtime permissions: `READ_MEDIA_AUDIO=granted`, `READ_MEDIA_VIDEO=granted`, `READ_MEDIA_IMAGES=granted`, `READ_MEDIA_VISUAL_USER_SELECTED=granted`, `ACCESS_LOCAL_NETWORK=granted`, `POST_NOTIFICATIONS=denied`, `CAMERA=denied`
    - Restore language, theme mode, OLED black flag, playback speed (`1.0x`), volume, EQ/timer state, and user alias immediately after tests touching them (use `teardown` or explicit restoration steps in every test).

---

## 2. Selector & Automation Standards

1. **Copy selector strings verbatim** from live `inspect_screen` output or `lib/core/l10n/app_en.arb` / `app_ar.arb`. Never guess labels from screenshots.
2. **Locale awareness:** Every flow must declare its target locale (`ar` or `en`) and never mix Arabic and English selectors in the same assertion block unless the app itself hardcodes mixed text (log that as a localization defect).
3. **Avoid `clearState: true` and destructive commands** in any shared or physical-device flow. Isolate destructive/first-run flows under a dedicated directory (e.g., `qa/maestro/emulator_only/`).
4. **Maestro regex matching:** Remember Maestro's `text:` matcher is full-string case-insensitive regex; use exact strings or anchored regex (`"prefix.*"`).
5. **Never pass `a11y` as a YAML selector key** — map `a11y` values to `text:`.
6. **Handle unlabeled widgets explicitly:** Where `Semantics(identifier:)` or `content-desc` is missing, log an accessibility/testability defect rather than relying blindly on fragile coordinates; if coordinates are temporarily necessary for exploration, mark the test unstable.

---

## 3. Evidence & Artifact Hygiene

- Store screenshots, logs, and reports under `qa/` (e.g., `qa/screenshots/`, `qa/logs/`).
- Never claim an evidence file exists unless it has actually been generated and saved on disk.
- Date every execution report with exact ISO date/time, device ID, build version, and git commit SHA.
- Redact personal media names, contacts, phone numbers, and notification contents from captured artifacts when publishing reports.

---

## 4. Phase Gate Policy

| Phase | Allowed Actions | Forbidden Actions |
| :--- | :--- | :--- |
| **Phase 01 (Discovery)** | Read-only repo scan, ADB metadata queries, Maestro MCP `list_devices` / `inspect_screen` / `take_screenshot`, QA doc authoring | Full test suite execution, source code edits, `clearState`, file creation/deletion on device |
| **Phase 02+ (Execution)** | Safe Maestro MCP flows on physical device with disposable data; destructive/first-run tests on emulator only; incremental logging & setting restoration | Source code edits, clearing physical device app data, mutating personal media files |
