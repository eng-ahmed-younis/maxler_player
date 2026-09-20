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

  /// No description provided for @maxlerBrandSubtitle.
  ///
  /// In en, this message translates to:
  /// **'MAXLER AUDIO & CINEMA'**
  String get maxlerBrandSubtitle;

  /// No description provided for @homeTitle.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeTitle;

  /// No description provided for @onDeviceBadge.
  ///
  /// In en, this message translates to:
  /// **'100% ON-DEVICE'**
  String get onDeviceBadge;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @tracksAndVideosCount.
  ///
  /// In en, this message translates to:
  /// **'{tracks} tracks · {videos} videos'**
  String tracksAndVideosCount(String tracks, String videos);

  /// No description provided for @shuffleMusic.
  ///
  /// In en, this message translates to:
  /// **'Shuffle Music'**
  String get shuffleMusic;

  /// No description provided for @rescanStorage.
  ///
  /// In en, this message translates to:
  /// **'Rescan Storage'**
  String get rescanStorage;

  /// No description provided for @continueWatching.
  ///
  /// In en, this message translates to:
  /// **'Continue Watching'**
  String get continueWatching;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'{count} in progress'**
  String inProgress(String count);

  /// No description provided for @jumpBackIn.
  ///
  /// In en, this message translates to:
  /// **'Jump Back In'**
  String get jumpBackIn;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @deviceStorageAndVaults.
  ///
  /// In en, this message translates to:
  /// **'Device Storage & Vaults'**
  String get deviceStorageAndVaults;

  /// No description provided for @directAccess.
  ///
  /// In en, this message translates to:
  /// **'DIRECT ACCESS'**
  String get directAccess;

  /// No description provided for @hiResFlacs.
  ///
  /// In en, this message translates to:
  /// **'Hi-Res FLACs'**
  String get hiResFlacs;

  /// No description provided for @moviesAndShows.
  ///
  /// In en, this message translates to:
  /// **'Movies & Shows'**
  String get moviesAndShows;

  /// No description provided for @recordings.
  ///
  /// In en, this message translates to:
  /// **'Recordings'**
  String get recordings;

  /// No description provided for @favorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favorites;

  /// No description provided for @tracksCount.
  ///
  /// In en, this message translates to:
  /// **'{count} tracks'**
  String tracksCount(String count);

  /// No description provided for @filesCount.
  ///
  /// In en, this message translates to:
  /// **'{count} files'**
  String filesCount(String count);

  /// No description provided for @filesAndSize.
  ///
  /// In en, this message translates to:
  /// **'{files} files · {size}'**
  String filesAndSize(String files, String size);

  /// No description provided for @heavyRotation.
  ///
  /// In en, this message translates to:
  /// **'Heavy Rotation'**
  String get heavyRotation;

  /// No description provided for @thisMonth.
  ///
  /// In en, this message translates to:
  /// **'This Month'**
  String get thisMonth;

  /// No description provided for @songsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} songs'**
  String songsCount(String count);

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get navMusic;

  /// No description provided for @navVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get navVideos;

  /// No description provided for @navPlaylists.
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get navPlaylists;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @offlineSanctuary.
  ///
  /// In en, this message translates to:
  /// **'OFFLINE SANCTUARY'**
  String get offlineSanctuary;

  /// No description provided for @welcomeToMaxler.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Maxler'**
  String get welcomeToMaxler;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Local Media Hub • 100% Offline, bit-perfect, and zero-tracking playback engineered for pure acoustic warmth.'**
  String get welcomeSubtitle;

  /// No description provided for @scanDeviceStorage.
  ///
  /// In en, this message translates to:
  /// **'Scan Device Storage'**
  String get scanDeviceStorage;

  /// No description provided for @selectSpecificFolders.
  ///
  /// In en, this message translates to:
  /// **'Select Specific Folders'**
  String get selectSpecificFolders;

  /// No description provided for @scanStorageNote.
  ///
  /// In en, this message translates to:
  /// **'Scans only on-device caches, FLAC/DSD files, and video repositories.'**
  String get scanStorageNote;

  /// No description provided for @vaultLocations.
  ///
  /// In en, this message translates to:
  /// **'Vault Locations'**
  String get vaultLocations;

  /// No description provided for @mountedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Mounted'**
  String mountedCount(String count);

  /// No description provided for @internalStorage.
  ///
  /// In en, this message translates to:
  /// **'Internal Storage'**
  String get internalStorage;

  /// No description provided for @internalStorageDesc.
  ///
  /// In en, this message translates to:
  /// **'128 GB • Root'**
  String get internalStorageDesc;

  /// No description provided for @microSdCard.
  ///
  /// In en, this message translates to:
  /// **'MicroSD Card'**
  String get microSdCard;

  /// No description provided for @microSdCardDesc.
  ///
  /// In en, this message translates to:
  /// **'512 GB • Removable'**
  String get microSdCardDesc;

  /// No description provided for @downloadsFolder.
  ///
  /// In en, this message translates to:
  /// **'Downloads Folder'**
  String get downloadsFolder;

  /// No description provided for @downloadsFolderDesc.
  ///
  /// In en, this message translates to:
  /// **'Standard Incoming'**
  String get downloadsFolderDesc;

  /// No description provided for @audiobooksPodcasts.
  ///
  /// In en, this message translates to:
  /// **'Audiobooks / Podcasts'**
  String get audiobooksPodcasts;

  /// No description provided for @audiobooksPodcastsDesc.
  ///
  /// In en, this message translates to:
  /// **'Spoken Word Vault'**
  String get audiobooksPodcastsDesc;

  /// No description provided for @mediaCategories.
  ///
  /// In en, this message translates to:
  /// **'Media Categories'**
  String get mediaCategories;

  /// No description provided for @readyForIndexing.
  ///
  /// In en, this message translates to:
  /// **'Ready for Indexing'**
  String get readyForIndexing;

  /// No description provided for @musicAudioTracks.
  ///
  /// In en, this message translates to:
  /// **'Music & Audio Tracks'**
  String get musicAudioTracks;

  /// No description provided for @musicAudioDesc.
  ///
  /// In en, this message translates to:
  /// **'Scan local songs, albums & hi-res acoustic rips'**
  String get musicAudioDesc;

  /// No description provided for @indexAudio.
  ///
  /// In en, this message translates to:
  /// **'+ Index Audio'**
  String get indexAudio;

  /// No description provided for @moviesVideoDeck.
  ///
  /// In en, this message translates to:
  /// **'Movies & Video Deck'**
  String get moviesVideoDeck;

  /// No description provided for @moviesVideoDesc.
  ///
  /// In en, this message translates to:
  /// **'Play on-device movies, cinema clips & 4K recordings'**
  String get moviesVideoDesc;

  /// No description provided for @browseVideos.
  ///
  /// In en, this message translates to:
  /// **'+ Browse Videos'**
  String get browseVideos;

  /// No description provided for @playlistsQueue.
  ///
  /// In en, this message translates to:
  /// **'Playlists & Queue'**
  String get playlistsQueue;

  /// No description provided for @playlistsQueueDesc.
  ///
  /// In en, this message translates to:
  /// **'Import existing playlists or start an empty set'**
  String get playlistsQueueDesc;

  /// No description provided for @importM3u.
  ///
  /// In en, this message translates to:
  /// **'+ Import M3U'**
  String get importM3u;

  /// No description provided for @voiceNotesSpokenWord.
  ///
  /// In en, this message translates to:
  /// **'Voice Notes & Spoken Word'**
  String get voiceNotesSpokenWord;

  /// No description provided for @voiceNotesDesc.
  ///
  /// In en, this message translates to:
  /// **'Lectures, podcasts, audiobooks & voice memos'**
  String get voiceNotesDesc;

  /// No description provided for @exploreAction.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get exploreAction;

  /// No description provided for @craftsmanshipPrinciplesTitle.
  ///
  /// In en, this message translates to:
  /// **'Maxler Craftsmanship Principles'**
  String get craftsmanshipPrinciplesTitle;

  /// No description provided for @craftsmanshipSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Designed exclusively for purists'**
  String get craftsmanshipSubtitle;

  /// No description provided for @principle1.
  ///
  /// In en, this message translates to:
  /// **'100% Private • No accounts, telemetry, or server syncing'**
  String get principle1;

  /// No description provided for @principle2.
  ///
  /// In en, this message translates to:
  /// **'Uncompressed formats: DSD, DXD, FLAC, ALAC, WAV, APE'**
  String get principle2;

  /// No description provided for @principle3.
  ///
  /// In en, this message translates to:
  /// **'Precision DSP with 10-band graphic EQ & tone curves'**
  String get principle3;

  /// No description provided for @noTracksStoredYet.
  ///
  /// In en, this message translates to:
  /// **'No Tracks Stored Yet?'**
  String get noTracksStoredYet;

  /// No description provided for @acousticTestDesc.
  ///
  /// In en, this message translates to:
  /// **'Generate synthetic acoustic frequency test files to inspect your audio hardware or DAC output right now.'**
  String get acousticTestDesc;

  /// No description provided for @runNoiseTest.
  ///
  /// In en, this message translates to:
  /// **'Run 1kHz & Pink Noise Test'**
  String get runNoiseTest;

  /// No description provided for @playerReady.
  ///
  /// In en, this message translates to:
  /// **'Player Ready'**
  String get playerReady;

  /// No description provided for @selectTrackOrScan.
  ///
  /// In en, this message translates to:
  /// **'Select a track or scan storage'**
  String get selectTrackOrScan;

  /// No description provided for @selectTrack.
  ///
  /// In en, this message translates to:
  /// **'Select Track'**
  String get selectTrack;

  /// No description provided for @searchTracksHint.
  ///
  /// In en, this message translates to:
  /// **'Search songs, artists, albums, FLAC, DSD...'**
  String get searchTracksHint;

  /// No description provided for @filterAllFiles.
  ///
  /// In en, this message translates to:
  /// **'All Files'**
  String get filterAllFiles;

  /// No description provided for @filterAudioFlac.
  ///
  /// In en, this message translates to:
  /// **'Audio / FLAC'**
  String get filterAudioFlac;

  /// No description provided for @filterVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get filterVideos;

  /// No description provided for @filterFolders.
  ///
  /// In en, this message translates to:
  /// **'Folders'**
  String get filterFolders;

  /// No description provided for @nowPlayingTitle.
  ///
  /// In en, this message translates to:
  /// **'NOW PLAYING'**
  String get nowPlayingTitle;

  /// No description provided for @playingFrom.
  ///
  /// In en, this message translates to:
  /// **'Playing from {source}'**
  String playingFrom(String source);

  /// No description provided for @losslessBadge.
  ///
  /// In en, this message translates to:
  /// **'LOSSLESS'**
  String get losslessBadge;

  /// No description provided for @eqPreset.
  ///
  /// In en, this message translates to:
  /// **'EQ Bass+'**
  String get eqPreset;

  /// No description provided for @sleepTimer.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sleepTimer(String minutes);

  /// No description provided for @lyrics.
  ///
  /// In en, this message translates to:
  /// **'Lyrics'**
  String get lyrics;

  /// No description provided for @swipeUpForNext.
  ///
  /// In en, this message translates to:
  /// **'Swipe up for Up Next ({count})'**
  String swipeUpForNext(String count);

  /// No description provided for @allCollections.
  ///
  /// In en, this message translates to:
  /// **'All Collections'**
  String get allCollections;

  /// No description provided for @pureAudio.
  ///
  /// In en, this message translates to:
  /// **'Pure Audio'**
  String get pureAudio;

  /// No description provided for @cinemaAndVideo.
  ///
  /// In en, this message translates to:
  /// **'Cinema & Video'**
  String get cinemaAndVideo;

  /// No description provided for @dateModified.
  ///
  /// In en, this message translates to:
  /// **'Date Modified'**
  String get dateModified;

  /// No description provided for @newPlaylist.
  ///
  /// In en, this message translates to:
  /// **'New Playlist'**
  String get newPlaylist;

  /// No description provided for @smartCrates.
  ///
  /// In en, this message translates to:
  /// **'SMART CRATES'**
  String get smartCrates;

  /// No description provided for @onDeviceUpper.
  ///
  /// In en, this message translates to:
  /// **'100% ON-DEVICE'**
  String get onDeviceUpper;

  /// No description provided for @favoritesCountSpec.
  ///
  /// In en, this message translates to:
  /// **'{count} tracks • Lossless Vault'**
  String favoritesCountSpec(String count);

  /// No description provided for @recentlyAdded.
  ///
  /// In en, this message translates to:
  /// **'Recently Added'**
  String get recentlyAdded;

  /// No description provided for @recentlyAddedCountSpec.
  ///
  /// In en, this message translates to:
  /// **'{count} tracks • Last 30 Days'**
  String recentlyAddedCountSpec(String count);

  /// No description provided for @mostPlayed.
  ///
  /// In en, this message translates to:
  /// **'Most Played'**
  String get mostPlayed;

  /// No description provided for @mostPlayedCountSpec.
  ///
  /// In en, this message translates to:
  /// **'{count} tracks • Heavy Rotation'**
  String mostPlayedCountSpec(String count);

  /// No description provided for @hiResLossless.
  ///
  /// In en, this message translates to:
  /// **'Hi-Res Lossless'**
  String get hiResLossless;

  /// No description provided for @hiResLosslessCountSpec.
  ///
  /// In en, this message translates to:
  /// **'{count} tracks • 24-bit / 96kHz+'**
  String hiResLosslessCountSpec(String count);

  /// No description provided for @customPlaylistsHeader.
  ///
  /// In en, this message translates to:
  /// **'CUSTOM PLAYLISTS ({count})'**
  String customPlaylistsHeader(String count);

  /// No description provided for @batchEdit.
  ///
  /// In en, this message translates to:
  /// **'Batch Edit'**
  String get batchEdit;

  /// No description provided for @localMetadataBackup.
  ///
  /// In en, this message translates to:
  /// **'Local Metadata Backup'**
  String get localMetadataBackup;

  /// No description provided for @localMetadataBackupDesc.
  ///
  /// In en, this message translates to:
  /// **'Export smart crate rules & playlist files to .M3U or JSON'**
  String get localMetadataBackupDesc;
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
