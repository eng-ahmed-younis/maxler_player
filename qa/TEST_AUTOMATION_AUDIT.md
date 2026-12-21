# Maxler Player — Test Automation & QA Artifact Audit

**Audit Date:** 2026-12-21 (Phase 01)  
**Scope:** All 14 Maestro YAML flows in `qa/maestro/` + existing QA markdown files in `qa/` + `test/widget_test.dart`

---

## 1. Executive Summary

- **Total Maestro YAML flows audited:** **14** (2 overlapping generations of suites)
- **Safe & ready to run as-is on physical device (`RKCY700M05L`):** **0 / 14**
- **Unsafe flows (`clearState: true` or unrestored mutations):** **5**
- **Duplicated / superseded flows:** **6 pairs** across Gen 1 (`01_home_and_library_stats`..`06_edge_cases_stress`) and Gen 2 (`01_onboarding_and_permissions`..`08_utilities_profile_fm_radio_online_music`)
- **Incomplete / hollow flows:** **6** (e.g., video flows never open a video; playlist CRUD flows never create/edit/delete; stress flow only taps 5 tabs once)
- **Broken / unreliable selector flows:** **14 / 14** (all assume English LTR on an Arabic RTL device; zero `id:` selectors; several tap unlabeled icons or nonexistent labels)

---

## 2. Per-Flow Maestro YAML Audit

| Flow File | Gen | Duplicated? | Safety Risk | Completeness | Selector Reliability | Specific Issues Found | Verdict |
| :--- | :---: | :--- | :---: | :---: | :---: | :--- | :---: |
| `01_home_and_library_stats.yaml` | Gen 1 | **Yes** (overlaps Gen 2 `01` & `02`) | **HIGH — `clearState: true`** | Partial | Broken on AR | Wipes physical app data! Hardcoded EN strings; taps `"Skip for now"` (ARB `skipForNow` exists, verify button wording in `PermissionScreen`). | **DO NOT RUN on physical device** — Archive / Emulator-only |
| `01_onboarding_and_permissions.yaml` | Gen 2 | **Yes** (superset of Gen 1 `01`) | **HIGH — `clearState: true`** | Good | Broken on AR | Wipes physical app data! Hardcoded EN strings; only tests "Skip for now", not Grant/Deny. | **DO NOT RUN on physical device** — Move to `emulator_only/` |
| `02_audio_player_journey.yaml` | Gen 1 | **Yes** (subset of Gen 2 `04`) | Medium (no restore) | Partial | **Broken** | Assumes `"LOSSLESS"` appears on Mini Player (live hierarchy shows `١٠٠٪ على الجهاز\nMP3` / `At-Taghabun • MP3`, no `"LOSSLESS"`!); taps `"NOW PLAYING"` on Mini Player which doesn't exist; mutates speed (`1.5x`) and EQ without restoring. | **Retire / Consolidate into Gen 2 `04`** |
| `02_home_dashboard_and_sound_check.yaml` | Gen 2 | Overlaps Gen 1 `01` | Low | Good | Broken on AR | Hardcoded EN strings; relies on `SoundCheckCard` (`path: ''` silent fail, `DISC-011`); triggers audio shuffle without pausing/restoring. | **Rewrite** (locale-parameterized + cleanup) |
| `03_music_library_search_sort_view.yaml` | Gen 2 | Unique | Low | Partial | **Unreliable** | Uses `inputText: "FLAC"` **without tapping the search bar first**; `eraseText: 10` may miss or delete wrong field; no assertion that results actually filtered/sorted/toggled to Grid. | **Rewrite** |
| `03_video_player_journey.yaml` | Gen 1 | **Yes** (subset of Gen 2 `05`) | Low | **Incomplete** | Broken on AR | Switches to Videos tab, asserts `"Movies & Shows"`, returns Home. **Never opens or tests the video player, double-tap seek, or BoxFit!** | **Retire / Replace** |
| `04_full_screen_audio_player.yaml` | Gen 2 | **Yes** (superset of Gen 1 `02`) | Medium (no restore) | Good scope | **Broken** | Taps `"NOW PLAYING"` on Mini Player (nonexistent), `"Play/Pause"`, `"Next"`, `"Previous"`, `"Shuffle"`, `"Repeat"`, `"More Options"` — **none have `Semantics`/`tooltip` labels in code**! Leaves speed `1.5x`, timer `15 min`, shuffle/repeat mutated. | **Blocked / Rewrite** (needs selectors or temp strategy + restore) |
| `04_playlists_crud.yaml` | Gen 1 | **Yes** (subset of Gen 2 `06`) | Low | **Incomplete / Misleading** | Broken on AR | Filename & comment claim "CRUD Operations" — actually only opens 4 Smart Crates and taps back! **Zero Create/Read/Update/Delete.** | **Retire / Replace** |
| `05_settings_language_rtl.yaml` | Gen 1 | **Yes** (subset of Gen 2 `07`) | Medium (leaves EN even if baseline is AR!) | Partial | Broken if starting in AR | Assumes app starts in English, switches to Arabic, switches back to English — leaves `RKCY700M05L` in the wrong language if baseline was Arabic! | **Retire / Consolidate into Gen 2 `07`** |
| `05_videos_deck_and_fullscreen_player.yaml` | Gen 2 | Overlaps Gen 1 `03` | Low | **Incomplete** | **Unreliable** | Blind `inputText: "4K"` without tapping search bar; **never opens fullscreen video player or tests gestures/controls** despite filename! | **Rewrite** |
| `06_edge_cases_stress.yaml` | Gen 1 | **Yes** (overlaps Gen 2 `08`) | Low | **Incomplete / Misleading** | **Broken** | Only taps each tab once (not stress testing!). Taps `"More"` (unlabeled button on `MainTopBar`, `DISC-001`). Hardcoded EN strings. | **Retire / Split** into real stress + utilities flows |
| `06_playlists_and_smart_crates.yaml` | Gen 2 | Overlaps Gen 1 `04` | Low | **Incomplete** | Broken on AR | Taps `"Play Track"` in Favorites (fails if empty); never asserts Smart Crate counts; taps `"Local Metadata Backup"` (which is a **no-op stub**, `DISC-005`) with no assertion. **Zero custom playlist CRUD** (also UI not mounted!). | **Rewrite** (Smart Crates only until `DISC-005` fixed) |
| `07_settings_dsp_languages_themes.yaml` | Gen 2 | Overlaps Gen 1 `05` | **HIGH — unrestored mutations** | Good | Broken on AR | Toggles `Bit-Perfect`, `Gapless`, `Replay Gain`, `Clear Temporary Audio Cache`, `Theme Mode -> Dark`, `OLED Pure Black Theme` **without restoring baseline**. Switches AR→EN leaving baseline AR modified. No assertions that switches/themes persisted. | **Rewrite** with baseline snapshot & mandatory restore |
| `08_utilities_profile_fm_radio_online_music.yaml` | Gen 2 | Overlaps Gen 1 `06` | Low | Good | **Broken (Mixed Locale + Unlabeled Icons)** | Taps `"Profile"` and `"More"` — **both unlabeled (`a11y: ""`)** (`DISC-001`)! **Mixes English** (`"FM Radio"`, `"LIVE RADIO"`) **with Arabic** (`"المحطات المتاحة"`) in the same flow! | **Rewrite** after fixing/documenting selector gaps |

---

## 3. Existing QA Documentation Audit (`qa/*.md`)

| File | Issues Found | Action |
| :--- | :--- | :--- |
| `qa/TEST_RESULTS.md` | **Critical integrity defect:** Dated *"October 2024"* (app installed Dec 2026), claims **26/26 (100%) PASSED**, cites **non-existent** evidence files (`qa/logs/*.log`, `qa/screenshots/*.png`), claims custom playlist CRUD (`TC-PL-001/002/003`) PASSED even though `PlaylistsScreen` doesn't render `CustomPlaylistsSection` (`DISC-005`), and cites wrong DB filename (`app_database.sqlite` instead of `maxler_player.sqlite`). | **Do not trust historical statuses.** Overwrite/supersede in Phase 02 with real incremental Maestro MCP execution logs. |
| `qa/ACCESSIBILITY_REPORT.md` | **Inaccurate claims:** Dated *"October 2024"*, awards **96/100**, claims *"Interactive IconButton widgets include semantic labels"* — **directly contradicted** by live `inspect_screen` on `RKCY700M05L` and static scan (`0` `semanticsLabel`, `0` `Semantics(identifier:)`). | Re-audit and replace with real verified accessibility report during Phase 02/03. |
| `qa/TEST_COVERAGE.md` | Previously claimed **100% (17/17 screens, 14/14 sheets)**. Wrong route count (actual router has 16 `GoRoute`s + 5 tabs + 1 unused constant) and no execution statuses. | **Replaced** in Phase 01 with honest baseline. |
| `qa/TEST_PLAN.md` | References wrong DB name (`app_database.sqlite`), omits `qa/QA_RULES.md`, and doesn't distinguish emulator-only vs physical-device rules. | Update in Phase 02 to reference `QA_RULES.md` and `TEST_ENVIRONMENT.md`. |
| `qa/BUG_REPORT.md` | **Updated `2026-12-21 14:04` (over-optimistic fix claims):** Marks `BUG-001`–`BUG-010` as `FIXED`, but independent `14:35` verification proves `BUG-005` (`SettingsScreen` still unwired), `BUG-007` (EQ still local-only), `BUG-008` (Flutter `Key(...)` does NOT export Android `resource-id` to Maestro `id:`), and `BUG-009` (new regression `DISC-017`: duplicated bottom-nav `a11y` text `"الرئيسية\nالرئيسية"`; top bar/player buttons still unlabeled) are **incomplete or open**. | Reconcile statuses during Phase 02 after real runtime verification. |
| `qa/TEST_CASES.md` | Good starting catalog (`TC-HOME-001`..`TC-EDGE-003`), but assumes features that are stubbed (Bit-Perfect, playlist CRUD, volume persistence, cache clear) and omits `Profile`, `More`, `FM Radio`, `Online Music`, `About`, `Hi-Res`, `Recently Added`, `Most Played`, `Favorites`. | Expand and align with `FEATURE_INVENTORY.md` in Phase 02. |

---

## 4. Existing Code-Level Tests Audit

- `test/widget_test.dart` — Contains 3 clean unit tests covering `AppStartupManager.determineInitialRoute()` (onboarding → permissions → home). **Good foundation, very limited scope.**
- `integration_test/` — Empty (0 files).
- **Missing unit/BLoC/DB coverage:** `HomeBloc`, `MusicBloc`, `PlaylistsBloc`, `FavoritesBloc`, `HiResBloc`, `ProfileBloc`, `FmRadioBloc`, `OnlineMusicBloc`, `AppCubit`, Drift repositories, `LocalMediaServiceImpl` sorting (`dateAdded` bug), `AudioPlayerServiceImpl` (volume reset, sleep timer, empty path).

---

## 5. Remediation Plan (Before / During Phase 02)

1. **Quarantine destructive flows** — Move `01_onboarding_and_permissions.yaml` and retire Gen 1 duplicates (`01_home_and_library_stats.yaml`, `02_audio_player_journey.yaml`, `03_video_player_journey.yaml`, `04_playlists_crud.yaml`, `05_settings_language_rtl.yaml`, `06_edge_cases_stress.yaml`) so no accidental `clearState: true` run hits `RKCY700M05L`.
2. **Modularize Maestro flows with locale env vars** — Pass locale strings via `env:` or separate `ar/` & `en/` flows so every assertion matches the real active language verbatim (never mixing AR + EN).
3. **Provision disposable test media** — Push the `MaxlerQATest/` audio/video fixtures listed in `TEST_ENVIRONMENT.md` and trigger MediaScanner before executing media-dependent assertions.
4. **Add explicit setup & teardown restoration** — Every flow modifying settings, speed, timer, favorites, or playlists must capture/restore baseline state.
5. **Recommend dev-team testability PR (post-QA, do NOT edit in QA):**
   - Add `Semantics(identifier: ...)` / `tooltip` labels on `MainTopBar`, `MainMiniPlayer`, `MainBottomNavBar` (`selected: isSelected`), `NowPlayingControls`, `NowPlayingScreen` top bar, and video card overflow menu (`⋮`).
   - Fix root Home container `clickable: true` / duplicate `a11y: "الرئيسية"`.
   - Align `qa/maestro/` selectors to stable IDs once added.
