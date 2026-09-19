import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @skipForNow.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get skipForNow;

  /// No description provided for @onboarding1Title1.
  ///
  /// In en, this message translates to:
  /// **'Your music,\n'**
  String get onboarding1Title1;

  /// No description provided for @onboarding1Title2.
  ///
  /// In en, this message translates to:
  /// **'always with you.'**
  String get onboarding1Title2;

  /// No description provided for @onboarding1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Play songs stored on your device anytime with\ncrystal-clear local audio playback.'**
  String get onboarding1Subtitle;

  /// No description provided for @onboarding2Badge.
  ///
  /// In en, this message translates to:
  /// **'LOCAL MEDIA HUB'**
  String get onboarding2Badge;

  /// No description provided for @onboarding2Title.
  ///
  /// In en, this message translates to:
  /// **'Your videos, instantly\nready'**
  String get onboarding2Title;

  /// No description provided for @onboarding2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Watch your local videos with smooth playback.\nZero lag decoding, high-framerate support, and intuitive one-handed gestures.'**
  String get onboarding2Subtitle;

  /// No description provided for @onboarding3Step.
  ///
  /// In en, this message translates to:
  /// **'STEP 3 OF 3'**
  String get onboarding3Step;

  /// No description provided for @onboarding3Title.
  ///
  /// In en, this message translates to:
  /// **'Your media stays private'**
  String get onboarding3Title;

  /// No description provided for @onboarding3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Maxler Player plays files directly from your device.'**
  String get onboarding3Subtitle;

  /// No description provided for @onboarding3Feature1Title.
  ///
  /// In en, this message translates to:
  /// **'100% Offline'**
  String get onboarding3Feature1Title;

  /// No description provided for @onboarding3Feature1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'All playback logic runs locally. Files are indexed strictly on your hardware.'**
  String get onboarding3Feature1Subtitle;

  /// No description provided for @onboarding3Feature2Title.
  ///
  /// In en, this message translates to:
  /// **'Zero Cloud Uploads'**
  String get onboarding3Feature2Title;

  /// No description provided for @onboarding3Feature2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Zero external syncing, no background daemons, and no remote data transfers.'**
  String get onboarding3Feature2Subtitle;

  /// No description provided for @onboarding3Feature3Title.
  ///
  /// In en, this message translates to:
  /// **'Full Device Control'**
  String get onboarding3Feature3Title;

  /// No description provided for @onboarding3Feature3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'No telemetry, no analytics SDKs, and no listening behavior surveillance.'**
  String get onboarding3Feature3Subtitle;

  /// No description provided for @exploreDemo.
  ///
  /// In en, this message translates to:
  /// **'Explore Offline Demo Mode'**
  String get exploreDemo;

  /// No description provided for @permissionAppTitle.
  ///
  /// In en, this message translates to:
  /// **'MAXLER PLAYER'**
  String get permissionAppTitle;

  /// No description provided for @permissionAppSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Audio & Video Engine'**
  String get permissionAppSubtitle;

  /// No description provided for @permissionTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow Media Access'**
  String get permissionTitle;

  /// No description provided for @permissionSubtitle.
  ///
  /// In en, this message translates to:
  /// **'To play your local music and video files, Maxler Player requires access to your device storage.'**
  String get permissionSubtitle;

  /// No description provided for @permissionFeature1Title.
  ///
  /// In en, this message translates to:
  /// **'Local Files Only'**
  String get permissionFeature1Title;

  /// No description provided for @permissionFeature1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Maxler Player scans your offline songs and videos. Your media stays 100% on your device.'**
  String get permissionFeature1Subtitle;

  /// No description provided for @permissionFeature2Title.
  ///
  /// In en, this message translates to:
  /// **'Bit-Perfect & Fast Scanning'**
  String get permissionFeature2Title;

  /// No description provided for @permissionFeature2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Instantly indexes audio formats (FLAC, MP3, WAV) and video libraries with zero lag.'**
  String get permissionFeature2Subtitle;

  /// No description provided for @permissionFeature3Title.
  ///
  /// In en, this message translates to:
  /// **'Complete Privacy Guarantee'**
  String get permissionFeature3Title;

  /// No description provided for @permissionFeature3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Zero tracking, no telemetry, no cloud uploads, no account required.'**
  String get permissionFeature3Subtitle;

  /// No description provided for @permissionInfoPrefix.
  ///
  /// In en, this message translates to:
  /// **'You can change or revoke access anytime in your '**
  String get permissionInfoPrefix;

  /// No description provided for @permissionInfoHighlight.
  ///
  /// In en, this message translates to:
  /// **'Device Settings'**
  String get permissionInfoHighlight;

  /// No description provided for @allowMediaAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow Media Access'**
  String get allowMediaAccess;

  /// No description provided for @continueWithoutPermission.
  ///
  /// In en, this message translates to:
  /// **'Continue without permission'**
  String get continueWithoutPermission;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
