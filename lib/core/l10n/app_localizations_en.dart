// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get Started';

  @override
  String get skipForNow => 'Skip for now';

  @override
  String get onboarding1Title1 => 'Your music,\n';

  @override
  String get onboarding1Title2 => 'always with you.';

  @override
  String get onboarding1Subtitle =>
      'Play songs stored on your device anytime with\ncrystal-clear local audio playback.';

  @override
  String get onboarding2Badge => 'LOCAL MEDIA HUB';

  @override
  String get onboarding2Title => 'Your videos, instantly\nready';

  @override
  String get onboarding2Subtitle =>
      'Watch your local videos with smooth playback.\nZero lag decoding, high-framerate support, and intuitive one-handed gestures.';

  @override
  String get onboarding3Step => 'STEP 3 OF 3';

  @override
  String get onboarding3Title => 'Your media stays private';

  @override
  String get onboarding3Subtitle =>
      'Maxler Player plays files directly from your device.';

  @override
  String get onboarding3Feature1Title => '100% Offline';

  @override
  String get onboarding3Feature1Subtitle =>
      'All playback logic runs locally. Files are indexed strictly on your hardware.';

  @override
  String get onboarding3Feature2Title => 'Zero Cloud Uploads';

  @override
  String get onboarding3Feature2Subtitle =>
      'Zero external syncing, no background daemons, and no remote data transfers.';

  @override
  String get onboarding3Feature3Title => 'Full Device Control';

  @override
  String get onboarding3Feature3Subtitle =>
      'No telemetry, no analytics SDKs, and no listening behavior surveillance.';

  @override
  String get exploreDemo => 'Explore Offline Demo Mode';

  @override
  String get permissionAppTitle => 'MAXLER PLAYER';

  @override
  String get permissionAppSubtitle => 'Audio & Video Engine';

  @override
  String get permissionTitle => 'Allow Media Access';

  @override
  String get permissionSubtitle =>
      'To play your local music and video files, Maxler Player requires access to your device storage.';

  @override
  String get permissionFeature1Title => 'Local Files Only';

  @override
  String get permissionFeature1Subtitle =>
      'Maxler Player scans your offline songs and videos. Your media stays 100% on your device.';

  @override
  String get permissionFeature2Title => 'Bit-Perfect & Fast Scanning';

  @override
  String get permissionFeature2Subtitle =>
      'Instantly indexes audio formats (FLAC, MP3, WAV) and video libraries with zero lag.';

  @override
  String get permissionFeature3Title => 'Complete Privacy Guarantee';

  @override
  String get permissionFeature3Subtitle =>
      'Zero tracking, no telemetry, no cloud uploads, no account required.';

  @override
  String get permissionInfoPrefix =>
      'You can change or revoke access anytime in your ';

  @override
  String get permissionInfoHighlight => 'Device Settings';

  @override
  String get allowMediaAccess => 'Allow Media Access';

  @override
  String get continueWithoutPermission => 'Continue without permission';
}
