# Maxler Player release handoff

## Android build

Keep the upload keystore outside the repository. Copy `android/key.properties.example` to `android/key.properties` locally and fill in the four signing fields. Use the application ID registered for Maxler in Play Console. For an existing listing, reuse its application ID and upload key.

```powershell
$env:ORG_GRADLE_PROJECT_maxlerApplicationId = '<production application ID>'
flutter build appbundle --release --split-debug-info=build/release-symbols --dart-define-from-file=release-links.json
```

Create the local `release-links.json` with the public privacy URL under `MAXLER_PRIVACY_URL`. Add `MAXLER_DOWNLOAD_URL`, `MAXLER_SUPPORT_URL` and `MAXLER_WEBSITE_URL` when the corresponding pages are live. The URLs are public build settings. Keep signing credentials in the ignored signing file.

Archive `build/release-symbols` with the exact version you upload so Dart crash stacks can be symbolicated. Check the per-device download size in Play Console after uploading the AAB to internal testing. For direct distribution, build one APK per architecture with `flutter build apk --release --split-per-abi --split-debug-info=build/release-symbols --dart-define-from-file=release-links.json`.

## Store submission

- Confirm the app identity, version code, support contact, and rights to distribute the bundled recording and artwork.
- Publish the privacy policy, verify its URL in the app, and complete Data safety based on the final build and its online providers. The app’s local privacy summary is a short disclosure.
- Verify the final Android bundle on a 16 KB device or emulator and check the permissions in the release artifact. Explain how video library scanning uses media access in Play Console.
- Test a fresh install and an upgrade. Cover denied and limited media access, opening one file, starting and resuming playback, background controls, and loss of connectivity. Repeat with Arabic RTL and English.
- Verify the iOS document picker and playback on a physical iPhone and archive with the final bundle identifier and signing configuration.

[Play Console app-content guide](https://support.google.com/googleplay/android-developer/answer/9859455) · [Android app signing](https://developer.android.com/studio/publish/app-signing) · [Android page size guidance](https://developer.android.com/guide/practices/page-sizes)
