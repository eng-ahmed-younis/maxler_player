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

  /// No description provided for @privacyLocalDisclosure.
  ///
  /// In en, this message translates to:
  /// **'Maxler uses device media access to browse and play your local files. Playlists, playback history and profile settings are stored in the app. Online music, radio and links connect to their providers when used.'**
  String get privacyLocalDisclosure;

  /// No description provided for @profileLocalUser.
  ///
  /// In en, this message translates to:
  /// **'Local user'**
  String get profileLocalUser;

  /// No description provided for @profilePhotoSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile photo updated.'**
  String get profilePhotoSaved;

  /// No description provided for @profileSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save your changes.'**
  String get profileSaveFailed;

  /// No description provided for @profileStorageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Device storage information is unavailable.'**
  String get profileStorageUnavailable;

  /// No description provided for @profileIndexedMedia.
  ///
  /// In en, this message translates to:
  /// **'Indexed media'**
  String get profileIndexedMedia;

  /// No description provided for @profileMediaSummaryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Indexed media information is unavailable.'**
  String get profileMediaSummaryUnavailable;

  /// No description provided for @profileFreeOfTotal.
  ///
  /// In en, this message translates to:
  /// **'{free} GB free of {total} GB'**
  String profileFreeOfTotal(Object free, Object total);

  /// No description provided for @profileGigabytes.
  ///
  /// In en, this message translates to:
  /// **'{size} GB'**
  String profileGigabytes(Object size);

  /// No description provided for @clearAudioCacheFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to clear the audio cache.'**
  String get clearAudioCacheFailed;

  /// No description provided for @exportPlaylistFile.
  ///
  /// In en, this message translates to:
  /// **'Export playlist as M3U8'**
  String get exportPlaylistFile;

  /// No description provided for @playlistCoverSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to save the playlist cover.'**
  String get playlistCoverSaveFailed;

  /// No description provided for @playlistExportFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to export the playlist.'**
  String get playlistExportFailed;

  /// No description provided for @unableToPlayAudio.
  ///
  /// In en, this message translates to:
  /// **'Unable to play this audio.'**
  String get unableToPlayAudio;

  /// No description provided for @videoFileUpdateFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to update the video file.'**
  String get videoFileUpdateFailed;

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

  /// No description provided for @rescanSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Vault Scan Complete • Recalled {tracks} tracks & {videos} videos'**
  String rescanSuccessMessage(String tracks, String videos);

  /// No description provided for @profileContinueListening.
  ///
  /// In en, this message translates to:
  /// **'Continue Listening'**
  String get profileContinueListening;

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

  /// No description provided for @allSongs.
  ///
  /// In en, this message translates to:
  /// **'All Songs'**
  String get allSongs;

  /// No description provided for @albums.
  ///
  /// In en, this message translates to:
  /// **'Albums'**
  String get albums;

  /// No description provided for @artists.
  ///
  /// In en, this message translates to:
  /// **'Artists'**
  String get artists;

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
  /// **'Browse and play audio and video stored on your device.'**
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

  /// No description provided for @openLocalMediaTitle.
  ///
  /// In en, this message translates to:
  /// **'Open a file'**
  String get openLocalMediaTitle;

  /// No description provided for @mediaLinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Play from a link'**
  String get mediaLinkTitle;

  /// No description provided for @mediaLinkDescription.
  ///
  /// In en, this message translates to:
  /// **'Paste a direct link to an audio file, video file, or stream.'**
  String get mediaLinkDescription;

  /// No description provided for @mediaLinkField.
  ///
  /// In en, this message translates to:
  /// **'Media link'**
  String get mediaLinkField;

  /// No description provided for @mediaLinkPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste link'**
  String get mediaLinkPaste;

  /// No description provided for @mediaLinkAuto.
  ///
  /// In en, this message translates to:
  /// **'Auto'**
  String get mediaLinkAuto;

  /// No description provided for @mediaLinkAudio.
  ///
  /// In en, this message translates to:
  /// **'Audio'**
  String get mediaLinkAudio;

  /// No description provided for @mediaLinkInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid HTTP or HTTPS media link.'**
  String get mediaLinkInvalid;

  /// No description provided for @mediaLinkChooseType.
  ///
  /// In en, this message translates to:
  /// **'Choose Audio or Video to open this link.'**
  String get mediaLinkChooseType;

  /// No description provided for @mediaLinkOpenYouTube.
  ///
  /// In en, this message translates to:
  /// **'Open in YouTube'**
  String get mediaLinkOpenYouTube;

  /// No description provided for @mediaLinkYouTubeFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not open the YouTube link.'**
  String get mediaLinkYouTubeFailed;

  /// No description provided for @openLocalMediaHeading.
  ///
  /// In en, this message translates to:
  /// **'Play audio or video'**
  String get openLocalMediaHeading;

  /// No description provided for @openLocalMediaDescription.
  ///
  /// In en, this message translates to:
  /// **'Choose a file to play from your device’s file browser.'**
  String get openLocalMediaDescription;

  /// No description provided for @openLocalMediaBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse files'**
  String get openLocalMediaBrowse;

  /// No description provided for @openLocalMediaWaiting.
  ///
  /// In en, this message translates to:
  /// **'Opening file…'**
  String get openLocalMediaWaiting;

  /// No description provided for @openLocalMediaUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Choose a supported audio or video file.'**
  String get openLocalMediaUnsupported;

  /// No description provided for @openLocalMediaUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Couldn’t open the file. Try again or choose another file.'**
  String get openLocalMediaUnavailable;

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

  /// No description provided for @homeStartPlaying.
  ///
  /// In en, this message translates to:
  /// **'Start playing'**
  String get homeStartPlaying;

  /// No description provided for @homeLibraryEmpty.
  ///
  /// In en, this message translates to:
  /// **'No audio or video files were found. Open a file directly or scan again.'**
  String get homeLibraryEmpty;

  /// No description provided for @homeLibraryAccessNeeded.
  ///
  /// In en, this message translates to:
  /// **'Open a single file, or allow media access to scan your library.'**
  String get homeLibraryAccessNeeded;

  /// No description provided for @homeLibraryScanFailed.
  ///
  /// In en, this message translates to:
  /// **'Your library couldn’t be scanned. Open a file directly or try scanning again.'**
  String get homeLibraryScanFailed;

  /// No description provided for @showAsList.
  ///
  /// In en, this message translates to:
  /// **'Show as list'**
  String get showAsList;

  /// No description provided for @showAsGrid.
  ///
  /// In en, this message translates to:
  /// **'Show as grid'**
  String get showAsGrid;

  /// No description provided for @playlistsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Use New playlist to group tracks you want to play together.'**
  String get playlistsEmptyHint;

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
  /// **'Search local songs, artists, albums, high-resolution FLAC, DSD, WAV audio files and losslessly indexed tracks...'**
  String get searchTracksHint;

  /// No description provided for @searchVideosHint.
  ///
  /// In en, this message translates to:
  /// **'Search movies, videos, clips, 4K...'**
  String get searchVideosHint;

  /// No description provided for @noVideosFound.
  ///
  /// In en, this message translates to:
  /// **'No videos found matching your search'**
  String get noVideosFound;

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

  /// No description provided for @musicLibrary.
  ///
  /// In en, this message translates to:
  /// **'Music Library'**
  String get musicLibrary;

  /// No description provided for @tracksAndAlbumsCount.
  ///
  /// In en, this message translates to:
  /// **'{tracks} Tracks • {albums} Albums'**
  String tracksAndAlbumsCount(String tracks, String albums);

  /// No description provided for @sortAudioLibrary.
  ///
  /// In en, this message translates to:
  /// **'Sort Audio Library'**
  String get sortAudioLibrary;

  /// No description provided for @sortOrder.
  ///
  /// In en, this message translates to:
  /// **'SORT ORDER'**
  String get sortOrder;

  /// No description provided for @sortCriteria.
  ///
  /// In en, this message translates to:
  /// **'SORT CRITERIA'**
  String get sortCriteria;

  /// No description provided for @applySort.
  ///
  /// In en, this message translates to:
  /// **'Apply Sort'**
  String get applySort;

  /// No description provided for @sortAscending.
  ///
  /// In en, this message translates to:
  /// **'Ascending'**
  String get sortAscending;

  /// No description provided for @sortDescending.
  ///
  /// In en, this message translates to:
  /// **'Descending'**
  String get sortDescending;

  /// No description provided for @sortDateAdded.
  ///
  /// In en, this message translates to:
  /// **'Date Added'**
  String get sortDateAdded;

  /// No description provided for @sortTitle.
  ///
  /// In en, this message translates to:
  /// **'Title (A-Z)'**
  String get sortTitle;

  /// No description provided for @sortArtist.
  ///
  /// In en, this message translates to:
  /// **'Artist Name'**
  String get sortArtist;

  /// No description provided for @sortAlbum.
  ///
  /// In en, this message translates to:
  /// **'Album Name'**
  String get sortAlbum;

  /// No description provided for @sortDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get sortDuration;

  /// No description provided for @sortFileSize.
  ///
  /// In en, this message translates to:
  /// **'File Size'**
  String get sortFileSize;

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
  /// **'Lossless Audio'**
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

  /// No description provided for @onDeviceDecoding.
  ///
  /// In en, this message translates to:
  /// **'100% ON-DEVICE DECODING'**
  String get onDeviceDecoding;

  /// No description provided for @unableToPlayVideo.
  ///
  /// In en, this message translates to:
  /// **'Unable to Play Video'**
  String get unableToPlayVideo;

  /// No description provided for @videoInaccessible.
  ///
  /// In en, this message translates to:
  /// **'The video file or source stream is currently inaccessible.'**
  String get videoInaccessible;

  /// No description provided for @goBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get goBack;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @muted.
  ///
  /// In en, this message translates to:
  /// **'Muted'**
  String get muted;

  /// No description provided for @audioOn.
  ///
  /// In en, this message translates to:
  /// **'Audio ON'**
  String get audioOn;

  /// No description provided for @lock.
  ///
  /// In en, this message translates to:
  /// **'Lock'**
  String get lock;

  /// No description provided for @unlockControls.
  ///
  /// In en, this message translates to:
  /// **'Unlock Controls'**
  String get unlockControls;

  /// No description provided for @addedToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Added to Playlist'**
  String get addedToPlaylist;

  /// No description provided for @addToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add to Playlist'**
  String get addToPlaylist;

  /// No description provided for @viewArtist.
  ///
  /// In en, this message translates to:
  /// **'View Artist ({artist})'**
  String viewArtist(String artist);

  /// No description provided for @viewAlbum.
  ///
  /// In en, this message translates to:
  /// **'View Album'**
  String get viewAlbum;

  /// No description provided for @playTrack.
  ///
  /// In en, this message translates to:
  /// **'Play Track'**
  String get playTrack;

  /// No description provided for @playVideo.
  ///
  /// In en, this message translates to:
  /// **'Play Video'**
  String get playVideo;

  /// No description provided for @shareVideo.
  ///
  /// In en, this message translates to:
  /// **'Share Video'**
  String get shareVideo;

  /// No description provided for @renameVideo.
  ///
  /// In en, this message translates to:
  /// **'Rename Video'**
  String get renameVideo;

  /// No description provided for @deleteVideo.
  ///
  /// In en, this message translates to:
  /// **'Delete Video'**
  String get deleteVideo;

  /// No description provided for @trackInformation.
  ///
  /// In en, this message translates to:
  /// **'Track Information'**
  String get trackInformation;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @rename.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get rename;

  /// No description provided for @enterNewName.
  ///
  /// In en, this message translates to:
  /// **'Enter new name'**
  String get enterNewName;

  /// No description provided for @audioFormatSpecs.
  ///
  /// In en, this message translates to:
  /// **'Audio Format & Media Specs'**
  String get audioFormatSpecs;

  /// No description provided for @shareTrack.
  ///
  /// In en, this message translates to:
  /// **'Share Track'**
  String get shareTrack;

  /// No description provided for @deleteFromDeviceStorage.
  ///
  /// In en, this message translates to:
  /// **'Delete from Device Storage'**
  String get deleteFromDeviceStorage;

  /// No description provided for @audioEngineAndDsp.
  ///
  /// In en, this message translates to:
  /// **'Audio Engine & DSP'**
  String get audioEngineAndDsp;

  /// No description provided for @appearanceAndLanguage.
  ///
  /// In en, this message translates to:
  /// **'Appearance & Language'**
  String get appearanceAndLanguage;

  /// No description provided for @appLanguage.
  ///
  /// In en, this message translates to:
  /// **'App Language'**
  String get appLanguage;

  /// No description provided for @aboutMaxlerPlayer.
  ///
  /// In en, this message translates to:
  /// **'About Maxler Player'**
  String get aboutMaxlerPlayer;

  /// No description provided for @aboutMaxlerPlayerDesc.
  ///
  /// In en, this message translates to:
  /// **'Version 1.0.0 • Pure Acoustic Engine'**
  String get aboutMaxlerPlayerDesc;

  /// No description provided for @shareMaxlerPlayer.
  ///
  /// In en, this message translates to:
  /// **'Share Maxler Player'**
  String get shareMaxlerPlayer;

  /// No description provided for @scanToDownload.
  ///
  /// In en, this message translates to:
  /// **'Scan to download the app'**
  String get scanToDownload;

  /// No description provided for @versionInfo.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String versionInfo(String version);

  /// No description provided for @followUs.
  ///
  /// In en, this message translates to:
  /// **'Follow Us'**
  String get followUs;

  /// No description provided for @profileTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profileTitle;

  /// No description provided for @profileUserName.
  ///
  /// In en, this message translates to:
  /// **'Alex (Local User)'**
  String get profileUserName;

  /// No description provided for @profileUserSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Local Storage Vault • Sandboxed 100% Offline'**
  String get profileUserSubtitle;

  /// No description provided for @editLocalAlias.
  ///
  /// In en, this message translates to:
  /// **'Edit Local Alias'**
  String get editLocalAlias;

  /// No description provided for @localVaultStorage.
  ///
  /// In en, this message translates to:
  /// **'Local Vault Storage'**
  String get localVaultStorage;

  /// No description provided for @indexed.
  ///
  /// In en, this message translates to:
  /// **'INDEXED'**
  String get indexed;

  /// No description provided for @percentFull.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Full'**
  String percentFull(String percent);

  /// No description provided for @internalStorageSub.
  ///
  /// In en, this message translates to:
  /// **'/ 512 GB Internal Storage'**
  String get internalStorageSub;

  /// No description provided for @profileLosslessMusic.
  ///
  /// In en, this message translates to:
  /// **'Lossless Music\n42.0 GB'**
  String get profileLosslessMusic;

  /// No description provided for @profileCinemaAndVideo.
  ///
  /// In en, this message translates to:
  /// **'Cinema & Video\n82.5 GB'**
  String get profileCinemaAndVideo;

  /// No description provided for @profileFreeSpace.
  ///
  /// In en, this message translates to:
  /// **'Free Space\n387.5 GB'**
  String get profileFreeSpace;

  /// No description provided for @profileTracks.
  ///
  /// In en, this message translates to:
  /// **'Tracks'**
  String get profileTracks;

  /// No description provided for @profileTracksSubtitle.
  ///
  /// In en, this message translates to:
  /// **'~28MB • 24/96 FLAC'**
  String get profileTracksSubtitle;

  /// No description provided for @profileVideos.
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get profileVideos;

  /// No description provided for @profileVideosSubtitle.
  ///
  /// In en, this message translates to:
  /// **'~2.1GB • 4K/1080p'**
  String get profileVideosSubtitle;

  /// No description provided for @profilePlaylists.
  ///
  /// In en, this message translates to:
  /// **'Playlists'**
  String get profilePlaylists;

  /// No description provided for @profilePlaylistsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'M3U8 Offline'**
  String get profilePlaylistsSubtitle;

  /// No description provided for @usbOtgaAccess.
  ///
  /// In en, this message translates to:
  /// **'USB-C OTG Direct Hardware Access'**
  String get usbOtgaAccess;

  /// No description provided for @mixerBypass.
  ///
  /// In en, this message translates to:
  /// **'Mixer Bypass:'**
  String get mixerBypass;

  /// No description provided for @mixerBypassVal.
  ///
  /// In en, this message translates to:
  /// **'Active (Bypassing OS Audio Flinger)'**
  String get mixerBypassVal;

  /// No description provided for @acousticPreferences.
  ///
  /// In en, this message translates to:
  /// **'Acoustic Preferences'**
  String get acousticPreferences;

  /// No description provided for @dspEngine.
  ///
  /// In en, this message translates to:
  /// **'DSP ENGINE'**
  String get dspEngine;

  /// No description provided for @bitExactPass.
  ///
  /// In en, this message translates to:
  /// **'Bit-Exact Pass'**
  String get bitExactPass;

  /// No description provided for @hardwareEqOff.
  ///
  /// In en, this message translates to:
  /// **'Hardware EQ Off (Zero Filter)'**
  String get hardwareEqOff;

  /// No description provided for @coreDecoder.
  ///
  /// In en, this message translates to:
  /// **'CORE DECODER'**
  String get coreDecoder;

  /// No description provided for @ffmpegCore.
  ///
  /// In en, this message translates to:
  /// **'FFmpeg Core 6.1'**
  String get ffmpegCore;

  /// No description provided for @ffmpegFormats.
  ///
  /// In en, this message translates to:
  /// **'FLAC • DSD128 • ALAC • Opus'**
  String get ffmpegFormats;

  /// No description provided for @hwAccActive.
  ///
  /// In en, this message translates to:
  /// **'Hardware ACC • NEON SIMD Active'**
  String get hwAccActive;

  /// No description provided for @vaultOperations.
  ///
  /// In en, this message translates to:
  /// **'Vault Operations'**
  String get vaultOperations;

  /// No description provided for @mountedVaultDirs.
  ///
  /// In en, this message translates to:
  /// **'Mounted Vault Directories'**
  String get mountedVaultDirs;

  /// No description provided for @mountedDirsValue.
  ///
  /// In en, this message translates to:
  /// **'/storage/emulated/0/Music, /Movies (2 paths)'**
  String get mountedDirsValue;

  /// No description provided for @backupExportPlaylists.
  ///
  /// In en, this message translates to:
  /// **'Backup & Export Playlists'**
  String get backupExportPlaylists;

  /// No description provided for @backupExportValue.
  ///
  /// In en, this message translates to:
  /// **'Export playlists as M3U8 files'**
  String get backupExportValue;

  /// No description provided for @rescanMediaDirectory.
  ///
  /// In en, this message translates to:
  /// **'Rescan Media Directory'**
  String get rescanMediaDirectory;

  /// No description provided for @rescanMediaValue.
  ///
  /// In en, this message translates to:
  /// **'Refresh your audio and video library'**
  String get rescanMediaValue;

  /// No description provided for @scanNow.
  ///
  /// In en, this message translates to:
  /// **'Scan Now'**
  String get scanNow;

  /// No description provided for @vaultPrivacyGuarantee.
  ///
  /// In en, this message translates to:
  /// **'Vault Privacy Guarantee'**
  String get vaultPrivacyGuarantee;

  /// No description provided for @oneHundredPercentLocal.
  ///
  /// In en, this message translates to:
  /// **'100% LOCAL'**
  String get oneHundredPercentLocal;

  /// No description provided for @vaultPrivacyDesc.
  ///
  /// In en, this message translates to:
  /// **'Maxler Player runs strictly isolated on this device. Zero analytics, no telemetry, no cloud accounts, and no network connections. Your library and listening history remain strictly yours.'**
  String get vaultPrivacyDesc;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'Listening & Viewing History'**
  String get historyTitle;

  /// No description provided for @recentActivity.
  ///
  /// In en, this message translates to:
  /// **'Recent Activity'**
  String get recentActivity;

  /// No description provided for @clearHistory.
  ///
  /// In en, this message translates to:
  /// **'Clear History'**
  String get clearHistory;

  /// No description provided for @noHistoryYet.
  ///
  /// In en, this message translates to:
  /// **'No history recorded yet'**
  String get noHistoryYet;

  /// No description provided for @historySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your recently played tracks and watched videos'**
  String get historySubtitle;

  /// No description provided for @pureAcousticEngineBadge.
  ///
  /// In en, this message translates to:
  /// **'LOCAL MEDIA PLAYER'**
  String get pureAcousticEngineBadge;

  /// No description provided for @checkingUpdate.
  ///
  /// In en, this message translates to:
  /// **'Checking...'**
  String get checkingUpdate;

  /// No description provided for @checkUpdate.
  ///
  /// In en, this message translates to:
  /// **'Check Update'**
  String get checkUpdate;

  /// No description provided for @linkCopiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Link copied to clipboard!'**
  String get linkCopiedToClipboard;

  /// No description provided for @communityAndSupport.
  ///
  /// In en, this message translates to:
  /// **'COMMUNITY & SUPPORT'**
  String get communityAndSupport;

  /// No description provided for @rateAndReview.
  ///
  /// In en, this message translates to:
  /// **'Rate & Review Maxler Player'**
  String get rateAndReview;

  /// No description provided for @rateAndReviewSub.
  ///
  /// In en, this message translates to:
  /// **'Support acoustic development on App Store'**
  String get rateAndReviewSub;

  /// No description provided for @reportIssue.
  ///
  /// In en, this message translates to:
  /// **'Report an Issue / Feedback'**
  String get reportIssue;

  /// No description provided for @reportIssueSub.
  ///
  /// In en, this message translates to:
  /// **'Direct line to Maxler engineering team'**
  String get reportIssueSub;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy & Offline Policy'**
  String get privacyPolicy;

  /// No description provided for @privacyPolicySub.
  ///
  /// In en, this message translates to:
  /// **'Learn more about local vault isolation'**
  String get privacyPolicySub;

  /// No description provided for @officialWebsite.
  ///
  /// In en, this message translates to:
  /// **'Official Website & Docs'**
  String get officialWebsite;

  /// No description provided for @acousticCraftsmanshipTitle.
  ///
  /// In en, this message translates to:
  /// **'Acoustic Craftsmanship & Architecture'**
  String get acousticCraftsmanshipTitle;

  /// No description provided for @losslessAudioEngineTitle.
  ///
  /// In en, this message translates to:
  /// **'Lossless Audio Engine'**
  String get losslessAudioEngineTitle;

  /// No description provided for @losslessAudioEngineSub.
  ///
  /// In en, this message translates to:
  /// **'Play supported lossless audio files on compatible devices.'**
  String get losslessAudioEngineSub;

  /// No description provided for @cinemaVaultTitle.
  ///
  /// In en, this message translates to:
  /// **'Cinema Vault & HDR'**
  String get cinemaVaultTitle;

  /// No description provided for @cinemaVaultSub.
  ///
  /// In en, this message translates to:
  /// **'Dolby Vision & 4K offline playback with zero-latency buffer management.'**
  String get cinemaVaultSub;

  /// No description provided for @offlinePrivacyTitle.
  ///
  /// In en, this message translates to:
  /// **'Local library and online streaming'**
  String get offlinePrivacyTitle;

  /// No description provided for @offlinePrivacySub.
  ///
  /// In en, this message translates to:
  /// **'Your local library is stored on your device. Online search and streaming use an internet connection.'**
  String get offlinePrivacySub;

  /// No description provided for @engineAndArchitectureHeading.
  ///
  /// In en, this message translates to:
  /// **'ENGINE & ARCHITECTURE'**
  String get engineAndArchitectureHeading;

  /// No description provided for @losslessCodecTitle.
  ///
  /// In en, this message translates to:
  /// **'Lossless Codec Suite'**
  String get losslessCodecTitle;

  /// No description provided for @losslessCodecSub.
  ///
  /// In en, this message translates to:
  /// **'Native playback for 24-bit/192kHz FLAC, DSD, WAV & 4K HDR'**
  String get losslessCodecSub;

  /// No description provided for @scanning.
  ///
  /// In en, this message translates to:
  /// **'Scanning...'**
  String get scanning;

  /// No description provided for @musicStorageInfo.
  ///
  /// In en, this message translates to:
  /// **'Music: {gb} GB ({count} tracks)'**
  String musicStorageInfo(Object count, Object gb);

  /// No description provided for @videoStorageInfo.
  ///
  /// In en, this message translates to:
  /// **'Video: {gb} GB ({count} videos)'**
  String videoStorageInfo(Object count, Object gb);

  /// No description provided for @freeStorageInfo.
  ///
  /// In en, this message translates to:
  /// **'Free: {gb} GB'**
  String freeStorageInfo(Object gb);

  /// No description provided for @editLocalAliasHint.
  ///
  /// In en, this message translates to:
  /// **'Enter local alias...'**
  String get editLocalAliasHint;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @selectProfilePhoto.
  ///
  /// In en, this message translates to:
  /// **'Select Profile Photo'**
  String get selectProfilePhoto;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take Photo'**
  String get takePhoto;

  /// No description provided for @useCamera.
  ///
  /// In en, this message translates to:
  /// **'Use camera'**
  String get useCamera;

  /// No description provided for @chooseGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose Gallery'**
  String get chooseGallery;

  /// No description provided for @selectFromDevice.
  ///
  /// In en, this message translates to:
  /// **'Select from device'**
  String get selectFromDevice;

  /// No description provided for @acousticPresets.
  ///
  /// In en, this message translates to:
  /// **'ACOUSTIC PRESETS'**
  String get acousticPresets;

  /// No description provided for @presetHeadphones.
  ///
  /// In en, this message translates to:
  /// **'Headphones'**
  String get presetHeadphones;

  /// No description provided for @presetVinyl.
  ///
  /// In en, this message translates to:
  /// **'Vinyl'**
  String get presetVinyl;

  /// No description provided for @presetTube.
  ///
  /// In en, this message translates to:
  /// **'Tube Amp'**
  String get presetTube;

  /// No description provided for @presetMic.
  ///
  /// In en, this message translates to:
  /// **'Studio Mic'**
  String get presetMic;

  /// No description provided for @presetCassette.
  ///
  /// In en, this message translates to:
  /// **'Cassette'**
  String get presetCassette;

  /// No description provided for @presetWave.
  ///
  /// In en, this message translates to:
  /// **'Sound Wave'**
  String get presetWave;

  /// No description provided for @settingsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Configure acoustic engine, storage vaults, and preferences'**
  String get settingsSubtitle;

  /// No description provided for @gaplessPlayback.
  ///
  /// In en, this message translates to:
  /// **'Gapless Playback'**
  String get gaplessPlayback;

  /// No description provided for @gaplessPlaybackDesc.
  ///
  /// In en, this message translates to:
  /// **'Eliminate silence between album tracks for live sessions'**
  String get gaplessPlaybackDesc;

  /// No description provided for @storageAndMediaVault.
  ///
  /// In en, this message translates to:
  /// **'Storage & Media Vault'**
  String get storageAndMediaVault;

  /// No description provided for @clearTempAudioCache.
  ///
  /// In en, this message translates to:
  /// **'Clear Temporary Audio Cache'**
  String get clearTempAudioCache;

  /// No description provided for @clearTempAudioCacheDesc.
  ///
  /// In en, this message translates to:
  /// **'Remove temporary copies created for bundled audio'**
  String get clearTempAudioCacheDesc;

  /// No description provided for @oledPureBlackTheme.
  ///
  /// In en, this message translates to:
  /// **'OLED Pure Black Theme'**
  String get oledPureBlackTheme;

  /// No description provided for @oledPureBlackThemeDesc.
  ///
  /// In en, this message translates to:
  /// **'Ultra-dark background optimized for AMOLED screens'**
  String get oledPureBlackThemeDesc;

  /// No description provided for @gaplessEnabledMsg.
  ///
  /// In en, this message translates to:
  /// **'Gapless Playback Enabled'**
  String get gaplessEnabledMsg;

  /// No description provided for @gaplessDisabledMsg.
  ///
  /// In en, this message translates to:
  /// **'Gapless Playback Disabled'**
  String get gaplessDisabledMsg;

  /// No description provided for @scanningDeviceStorageMsg.
  ///
  /// In en, this message translates to:
  /// **'Scanning device storage for media...'**
  String get scanningDeviceStorageMsg;

  /// No description provided for @tempCacheClearedMsg.
  ///
  /// In en, this message translates to:
  /// **'Temporary audio cache cleared successfully'**
  String get tempCacheClearedMsg;

  /// No description provided for @oledActiveMsg.
  ///
  /// In en, this message translates to:
  /// **'OLED Pure Black Active'**
  String get oledActiveMsg;

  /// No description provided for @standardDarkActiveMsg.
  ///
  /// In en, this message translates to:
  /// **'Standard Dark Active'**
  String get standardDarkActiveMsg;

  /// No description provided for @losslessFavoritesVault.
  ///
  /// In en, this message translates to:
  /// **'Lossless Favorites Vault'**
  String get losslessFavoritesVault;

  /// No description provided for @favoritesVaultSub.
  ///
  /// In en, this message translates to:
  /// **'Handpicked offline tracks saved to your sanctuary'**
  String get favoritesVaultSub;

  /// No description provided for @searchFavoritesHint.
  ///
  /// In en, this message translates to:
  /// **'Search favorite songs or artists...'**
  String get searchFavoritesHint;

  /// No description provided for @noSongsFound.
  ///
  /// In en, this message translates to:
  /// **'No Songs Found'**
  String get noSongsFound;

  /// No description provided for @noFavoriteSongsYet.
  ///
  /// In en, this message translates to:
  /// **'No Favorite Songs Yet'**
  String get noFavoriteSongsYet;

  /// No description provided for @searchFavoritesEmptySub.
  ///
  /// In en, this message translates to:
  /// **'Try a different search query for your favorite songs.'**
  String get searchFavoritesEmptySub;

  /// No description provided for @favoriteEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart icon on any song or in the Now Playing screen to add it to your Lossless Favorites Vault.'**
  String get favoriteEmptyDesc;

  /// No description provided for @heavyRotationCrate.
  ///
  /// In en, this message translates to:
  /// **'Heavy Rotation Crate'**
  String get heavyRotationCrate;

  /// No description provided for @heavyRotationSub.
  ///
  /// In en, this message translates to:
  /// **'Top tracks ranked by play count on your device'**
  String get heavyRotationSub;

  /// No description provided for @playNumberOne.
  ///
  /// In en, this message translates to:
  /// **'Play #1 Track'**
  String get playNumberOne;

  /// No description provided for @searchMostPlayedHint.
  ///
  /// In en, this message translates to:
  /// **'Search most played songs...'**
  String get searchMostPlayedHint;

  /// No description provided for @noPlayHistoryYet.
  ///
  /// In en, this message translates to:
  /// **'No Play History Yet'**
  String get noPlayHistoryYet;

  /// No description provided for @heavyRotationEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Play your favorite offline songs to see them rank in Heavy Rotation!'**
  String get heavyRotationEmptyDesc;

  /// No description provided for @recentlyAddedVault.
  ///
  /// In en, this message translates to:
  /// **'Recently Added Vault'**
  String get recentlyAddedVault;

  /// No description provided for @recentlyAddedSub.
  ///
  /// In en, this message translates to:
  /// **'Latest audio additions indexed on your device'**
  String get recentlyAddedSub;

  /// No description provided for @playNewest.
  ///
  /// In en, this message translates to:
  /// **'Play Newest'**
  String get playNewest;

  /// No description provided for @searchRecentlyAddedHint.
  ///
  /// In en, this message translates to:
  /// **'Search recently added tracks...'**
  String get searchRecentlyAddedHint;

  /// No description provided for @noMediaIndexed.
  ///
  /// In en, this message translates to:
  /// **'No Media Indexed'**
  String get noMediaIndexed;

  /// No description provided for @scanStorageToLoad.
  ///
  /// In en, this message translates to:
  /// **'Scan your device storage to load local audio tracks.'**
  String get scanStorageToLoad;

  /// No description provided for @hiResLosslessVault.
  ///
  /// In en, this message translates to:
  /// **'Lossless Audio Library'**
  String get hiResLosslessVault;

  /// No description provided for @hiResLosslessSub.
  ///
  /// In en, this message translates to:
  /// **'Local tracks in recognized lossless formats'**
  String get hiResLosslessSub;

  /// No description provided for @searchHiResHint.
  ///
  /// In en, this message translates to:
  /// **'Search lossless tracks...'**
  String get searchHiResHint;

  /// No description provided for @noHiResTracks.
  ///
  /// In en, this message translates to:
  /// **'No Lossless Tracks'**
  String get noHiResTracks;

  /// No description provided for @hiResEmptyDesc.
  ///
  /// In en, this message translates to:
  /// **'Add FLAC, ALAC, DSD, APE, or PCM files to your device library.'**
  String get hiResEmptyDesc;

  /// No description provided for @codecAllLossless.
  ///
  /// In en, this message translates to:
  /// **'All Lossless'**
  String get codecAllLossless;

  /// No description provided for @themeModeLabel.
  ///
  /// In en, this message translates to:
  /// **'Theme Mode'**
  String get themeModeLabel;

  /// No description provided for @themePaletteLabel.
  ///
  /// In en, this message translates to:
  /// **'Color Palette'**
  String get themePaletteLabel;

  /// No description provided for @themePalettePreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get themePalettePreview;

  /// No description provided for @themePalettePreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Preview color palettes'**
  String get themePalettePreviewTitle;

  /// No description provided for @themePaletteApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get themePaletteApply;

  /// No description provided for @themePaletteSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the color palette.'**
  String get themePaletteSaveFailed;

  /// No description provided for @themePaletteClassic.
  ///
  /// In en, this message translates to:
  /// **'Classic'**
  String get themePaletteClassic;

  /// No description provided for @themePalettePrism.
  ///
  /// In en, this message translates to:
  /// **'Prism'**
  String get themePalettePrism;

  /// No description provided for @themePaletteClassicDescription.
  ///
  /// In en, this message translates to:
  /// **'Maxler’s original gold accents'**
  String get themePaletteClassicDescription;

  /// No description provided for @themePalettePrismDescription.
  ///
  /// In en, this message translates to:
  /// **'Violet, teal, and coral accents'**
  String get themePalettePrismDescription;

  /// No description provided for @themePaletteAurora.
  ///
  /// In en, this message translates to:
  /// **'Aurora'**
  String get themePaletteAurora;

  /// No description provided for @themePaletteAuroraDescription.
  ///
  /// In en, this message translates to:
  /// **'Cool blue, mint, and lavender'**
  String get themePaletteAuroraDescription;

  /// No description provided for @themePaletteMosaic.
  ///
  /// In en, this message translates to:
  /// **'Mosaic'**
  String get themePaletteMosaic;

  /// No description provided for @themePaletteMosaicDescription.
  ///
  /// In en, this message translates to:
  /// **'Rose, cobalt, and amber accents'**
  String get themePaletteMosaicDescription;

  /// No description provided for @themePaletteSunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get themePaletteSunset;

  /// No description provided for @themePaletteSunsetDescription.
  ///
  /// In en, this message translates to:
  /// **'Warm orange, pink, and honey tones'**
  String get themePaletteSunsetDescription;

  /// No description provided for @themeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get themeSystem;

  /// No description provided for @themeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get themeLight;

  /// No description provided for @themeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get themeDark;

  /// No description provided for @themeModeChangedMsg.
  ///
  /// In en, this message translates to:
  /// **'Theme mode changed to {mode}'**
  String themeModeChangedMsg(Object mode);

  /// No description provided for @offlineMusicBanner.
  ///
  /// In en, this message translates to:
  /// **'100% OFFLINE MUSIC'**
  String get offlineMusicBanner;

  /// No description provided for @bitPerfectPlayback.
  ///
  /// In en, this message translates to:
  /// **'Bit-perfect playback'**
  String get bitPerfectPlayback;

  /// No description provided for @deviceStorageLabel.
  ///
  /// In en, this message translates to:
  /// **'Device Storage'**
  String get deviceStorageLabel;

  /// No description provided for @losslessMaster.
  ///
  /// In en, this message translates to:
  /// **'LOSSLESS\nMASTER'**
  String get losslessMaster;

  /// No description provided for @hardwareAccel.
  ///
  /// In en, this message translates to:
  /// **'Hardware Accel'**
  String get hardwareAccel;

  /// No description provided for @scenePreview.
  ///
  /// In en, this message translates to:
  /// **'Scene Preview'**
  String get scenePreview;

  /// No description provided for @ultraHd.
  ///
  /// In en, this message translates to:
  /// **'Ultra HD'**
  String get ultraHd;

  /// No description provided for @multiTrack.
  ///
  /// In en, this message translates to:
  /// **'Multi-Track'**
  String get multiTrack;

  /// No description provided for @universalFormat.
  ///
  /// In en, this message translates to:
  /// **'Universal'**
  String get universalFormat;

  /// No description provided for @brandNameMain.
  ///
  /// In en, this message translates to:
  /// **'MAXLER'**
  String get brandNameMain;

  /// No description provided for @brandNameSub.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get brandNameSub;

  /// No description provided for @moreTitle.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreTitle;

  /// No description provided for @customUtilitiesAndModules.
  ///
  /// In en, this message translates to:
  /// **'CUSTOM UTILITIES & MODULES'**
  String get customUtilitiesAndModules;

  /// No description provided for @slotReservedForFutureModules.
  ///
  /// In en, this message translates to:
  /// **'Slot reserved for future modules'**
  String get slotReservedForFutureModules;

  /// No description provided for @fmRadioTitle.
  ///
  /// In en, this message translates to:
  /// **'FM Radio'**
  String get fmRadioTitle;

  /// No description provided for @fmRadioSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Internet & Local FM Stations'**
  String get fmRadioSubtitle;

  /// No description provided for @searchRadioStationsHint.
  ///
  /// In en, this message translates to:
  /// **'Search radio stations...'**
  String get searchRadioStationsHint;

  /// No description provided for @noStationsFound.
  ///
  /// In en, this message translates to:
  /// **'No radio stations found'**
  String get noStationsFound;

  /// No description provided for @liveRadio.
  ///
  /// In en, this message translates to:
  /// **'LIVE RADIO'**
  String get liveRadio;

  /// No description provided for @liveBadge.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get liveBadge;

  /// No description provided for @stationQuran.
  ///
  /// In en, this message translates to:
  /// **'Holy Quran Radio'**
  String get stationQuran;

  /// No description provided for @stationMixFm.
  ///
  /// In en, this message translates to:
  /// **'Mix FM'**
  String get stationMixFm;

  /// No description provided for @stationRadioHits.
  ///
  /// In en, this message translates to:
  /// **'Radio Hits'**
  String get stationRadioHits;

  /// No description provided for @stationRadioMasr.
  ///
  /// In en, this message translates to:
  /// **'Radio Masr'**
  String get stationRadioMasr;

  /// No description provided for @stationMiddleEast.
  ///
  /// In en, this message translates to:
  /// **'Middle East Radio'**
  String get stationMiddleEast;

  /// No description provided for @stationRadio9090.
  ///
  /// In en, this message translates to:
  /// **'El Radio 9090'**
  String get stationRadio9090;

  /// No description provided for @stationCulture.
  ///
  /// In en, this message translates to:
  /// **'Cultural Program Radio'**
  String get stationCulture;

  /// No description provided for @stationNrj.
  ///
  /// In en, this message translates to:
  /// **'NRJ Egypt'**
  String get stationNrj;

  /// No description provided for @stationMegaFm.
  ///
  /// In en, this message translates to:
  /// **'Mega FM'**
  String get stationMegaFm;

  /// No description provided for @stationOnSport.
  ///
  /// In en, this message translates to:
  /// **'ON Sport FM'**
  String get stationOnSport;

  /// No description provided for @stationShaabyFm.
  ///
  /// In en, this message translates to:
  /// **'Shaaby FM'**
  String get stationShaabyFm;

  /// No description provided for @stationRadioCairo.
  ///
  /// In en, this message translates to:
  /// **'Radio Cairo FM'**
  String get stationRadioCairo;

  /// No description provided for @stationMusicProg.
  ///
  /// In en, this message translates to:
  /// **'Music Program Radio'**
  String get stationMusicProg;

  /// No description provided for @stationNogoumFm.
  ///
  /// In en, this message translates to:
  /// **'Nogoum FM'**
  String get stationNogoumFm;

  /// No description provided for @stationGreaterCairo.
  ///
  /// In en, this message translates to:
  /// **'Greater Cairo Radio'**
  String get stationGreaterCairo;

  /// No description provided for @stationNileFm.
  ///
  /// In en, this message translates to:
  /// **'Nile FM'**
  String get stationNileFm;

  /// No description provided for @stationNaghamFm.
  ///
  /// In en, this message translates to:
  /// **'Nagham FM'**
  String get stationNaghamFm;

  /// No description provided for @stationAghani.
  ///
  /// In en, this message translates to:
  /// **'Aghani Radio'**
  String get stationAghani;

  /// No description provided for @stationVoiceOfArabs.
  ///
  /// In en, this message translates to:
  /// **'Voice of the Arabs Radio'**
  String get stationVoiceOfArabs;

  /// No description provided for @stationGeneralProg.
  ///
  /// In en, this message translates to:
  /// **'General Program Radio'**
  String get stationGeneralProg;

  /// No description provided for @stationYouthSports.
  ///
  /// In en, this message translates to:
  /// **'Youth & Sports Radio'**
  String get stationYouthSports;

  /// No description provided for @onlineMusicTitle.
  ///
  /// In en, this message translates to:
  /// **'Online Music'**
  String get onlineMusicTitle;

  /// No description provided for @onlineMusicSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Discover & listen to online music'**
  String get onlineMusicSubtitle;

  /// No description provided for @onlineBadge.
  ///
  /// In en, this message translates to:
  /// **'ONLINE'**
  String get onlineBadge;

  /// No description provided for @genreAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get genreAll;

  /// No description provided for @genreMahraganat.
  ///
  /// In en, this message translates to:
  /// **'Mahraganat & Shaabi'**
  String get genreMahraganat;

  /// No description provided for @genreArabicPop.
  ///
  /// In en, this message translates to:
  /// **'Egyptian Pop'**
  String get genreArabicPop;

  /// No description provided for @genreTarab.
  ///
  /// In en, this message translates to:
  /// **'Tarab & Classics'**
  String get genreTarab;

  /// No description provided for @genreRap.
  ///
  /// In en, this message translates to:
  /// **'Egyptian Rap'**
  String get genreRap;

  /// No description provided for @genreUnderground.
  ///
  /// In en, this message translates to:
  /// **'Indie & Underground'**
  String get genreUnderground;

  /// No description provided for @genreSufi.
  ///
  /// In en, this message translates to:
  /// **'Sufi & Inshad'**
  String get genreSufi;

  /// No description provided for @genreNubian.
  ///
  /// In en, this message translates to:
  /// **'Nubian & Folk'**
  String get genreNubian;

  /// No description provided for @genrePop.
  ///
  /// In en, this message translates to:
  /// **'Pop'**
  String get genrePop;

  /// No description provided for @genreElectronic.
  ///
  /// In en, this message translates to:
  /// **'Electronic'**
  String get genreElectronic;

  /// No description provided for @genreRock.
  ///
  /// In en, this message translates to:
  /// **'Rock'**
  String get genreRock;

  /// No description provided for @genreMetal.
  ///
  /// In en, this message translates to:
  /// **'Metal'**
  String get genreMetal;

  /// No description provided for @genreAlternative.
  ///
  /// In en, this message translates to:
  /// **'Alternative'**
  String get genreAlternative;

  /// No description provided for @genreExperimental.
  ///
  /// In en, this message translates to:
  /// **'Experimental'**
  String get genreExperimental;

  /// No description provided for @genrePunk.
  ///
  /// In en, this message translates to:
  /// **'Punk'**
  String get genrePunk;

  /// No description provided for @genreFolk.
  ///
  /// In en, this message translates to:
  /// **'Folk'**
  String get genreFolk;

  /// No description provided for @genreAmbient.
  ///
  /// In en, this message translates to:
  /// **'Ambient'**
  String get genreAmbient;

  /// No description provided for @genreSoundtrack.
  ///
  /// In en, this message translates to:
  /// **'Soundtrack'**
  String get genreSoundtrack;

  /// No description provided for @genreWorld.
  ///
  /// In en, this message translates to:
  /// **'World Music'**
  String get genreWorld;

  /// No description provided for @genreJazz.
  ///
  /// In en, this message translates to:
  /// **'Jazz'**
  String get genreJazz;

  /// No description provided for @genreAcoustic.
  ///
  /// In en, this message translates to:
  /// **'Acoustic'**
  String get genreAcoustic;

  /// No description provided for @genreFunk.
  ///
  /// In en, this message translates to:
  /// **'Funk'**
  String get genreFunk;

  /// No description provided for @genreRb.
  ///
  /// In en, this message translates to:
  /// **'R&B / Soul'**
  String get genreRb;

  /// No description provided for @genreDevotional.
  ///
  /// In en, this message translates to:
  /// **'Devotional'**
  String get genreDevotional;

  /// No description provided for @genreClassical.
  ///
  /// In en, this message translates to:
  /// **'Classical'**
  String get genreClassical;

  /// No description provided for @genreReggae.
  ///
  /// In en, this message translates to:
  /// **'Reggae'**
  String get genreReggae;

  /// No description provided for @genrePodcasts.
  ///
  /// In en, this message translates to:
  /// **'Podcasts'**
  String get genrePodcasts;

  /// No description provided for @genreCountry.
  ///
  /// In en, this message translates to:
  /// **'Country'**
  String get genreCountry;

  /// No description provided for @genreSpokenWord.
  ///
  /// In en, this message translates to:
  /// **'Spoken Word'**
  String get genreSpokenWord;

  /// No description provided for @genreComedy.
  ///
  /// In en, this message translates to:
  /// **'Comedy'**
  String get genreComedy;

  /// No description provided for @genreBlues.
  ///
  /// In en, this message translates to:
  /// **'Blues'**
  String get genreBlues;

  /// No description provided for @genreKids.
  ///
  /// In en, this message translates to:
  /// **'Kids'**
  String get genreKids;

  /// No description provided for @genreAudiobooks.
  ///
  /// In en, this message translates to:
  /// **'Audiobooks'**
  String get genreAudiobooks;

  /// No description provided for @genreLatin.
  ///
  /// In en, this message translates to:
  /// **'Latin'**
  String get genreLatin;

  /// No description provided for @genreLoFi.
  ///
  /// In en, this message translates to:
  /// **'Lo-Fi'**
  String get genreLoFi;

  /// No description provided for @genreHyperpop.
  ///
  /// In en, this message translates to:
  /// **'Hyperpop'**
  String get genreHyperpop;

  /// No description provided for @genreDancehall.
  ///
  /// In en, this message translates to:
  /// **'Dancehall'**
  String get genreDancehall;

  /// No description provided for @genreTechno.
  ///
  /// In en, this message translates to:
  /// **'Techno'**
  String get genreTechno;

  /// No description provided for @genreTrap.
  ///
  /// In en, this message translates to:
  /// **'Trap'**
  String get genreTrap;

  /// No description provided for @genreHouse.
  ///
  /// In en, this message translates to:
  /// **'House'**
  String get genreHouse;

  /// No description provided for @genreTechHouse.
  ///
  /// In en, this message translates to:
  /// **'Tech House'**
  String get genreTechHouse;

  /// No description provided for @genreDeepHouse.
  ///
  /// In en, this message translates to:
  /// **'Deep House'**
  String get genreDeepHouse;

  /// No description provided for @genreDisco.
  ///
  /// In en, this message translates to:
  /// **'Disco'**
  String get genreDisco;

  /// No description provided for @genreElectro.
  ///
  /// In en, this message translates to:
  /// **'Electro'**
  String get genreElectro;

  /// No description provided for @genreJungle.
  ///
  /// In en, this message translates to:
  /// **'Jungle'**
  String get genreJungle;

  /// No description provided for @genreProgressiveHouse.
  ///
  /// In en, this message translates to:
  /// **'Progressive House'**
  String get genreProgressiveHouse;

  /// No description provided for @genreHardstyle.
  ///
  /// In en, this message translates to:
  /// **'Hardstyle'**
  String get genreHardstyle;

  /// No description provided for @genreGlitchHop.
  ///
  /// In en, this message translates to:
  /// **'Glitch Hop'**
  String get genreGlitchHop;

  /// No description provided for @genreTrance.
  ///
  /// In en, this message translates to:
  /// **'Trance'**
  String get genreTrance;

  /// No description provided for @genreFutureBass.
  ///
  /// In en, this message translates to:
  /// **'Future Bass'**
  String get genreFutureBass;

  /// No description provided for @genreFutureHouse.
  ///
  /// In en, this message translates to:
  /// **'Future House'**
  String get genreFutureHouse;

  /// No description provided for @genreTropicalHouse.
  ///
  /// In en, this message translates to:
  /// **'Tropical House'**
  String get genreTropicalHouse;

  /// No description provided for @genreDowntempo.
  ///
  /// In en, this message translates to:
  /// **'Downtempo'**
  String get genreDowntempo;

  /// No description provided for @genreDrumAndBass.
  ///
  /// In en, this message translates to:
  /// **'Drum & Bass'**
  String get genreDrumAndBass;

  /// No description provided for @genreDubstep.
  ///
  /// In en, this message translates to:
  /// **'Dubstep'**
  String get genreDubstep;

  /// No description provided for @genreJerseyClub.
  ///
  /// In en, this message translates to:
  /// **'Jersey Club'**
  String get genreJerseyClub;

  /// No description provided for @genreVaporwave.
  ///
  /// In en, this message translates to:
  /// **'Vaporwave'**
  String get genreVaporwave;

  /// No description provided for @genreMoombahton.
  ///
  /// In en, this message translates to:
  /// **'Moombahton'**
  String get genreMoombahton;

  /// No description provided for @searchOnlineMusicHint.
  ///
  /// In en, this message translates to:
  /// **'Search songs, artists, albums, or any vibe on your mind...'**
  String get searchOnlineMusicHint;

  /// No description provided for @playbackSpeed.
  ///
  /// In en, this message translates to:
  /// **'Playback Speed'**
  String get playbackSpeed;

  /// No description provided for @speedNormal.
  ///
  /// In en, this message translates to:
  /// **'Normal (1.0x)'**
  String get speedNormal;

  /// No description provided for @speedLabel.
  ///
  /// In en, this message translates to:
  /// **'{speed}x'**
  String speedLabel(String speed);

  /// No description provided for @connectionError.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection'**
  String get connectionError;

  /// No description provided for @timeoutError.
  ///
  /// In en, this message translates to:
  /// **'Request timed out. Please try again'**
  String get timeoutError;

  /// No description provided for @unauthorizedError.
  ///
  /// In en, this message translates to:
  /// **'Please log in again'**
  String get unauthorizedError;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server error. Please try again later'**
  String get serverError;

  /// No description provided for @invalidDataError.
  ///
  /// In en, this message translates to:
  /// **'Invalid response data'**
  String get invalidDataError;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get unknownError;

  /// No description provided for @soundSystemAlert.
  ///
  /// In en, this message translates to:
  /// **'Audio System Alert'**
  String get soundSystemAlert;

  /// No description provided for @retryAction.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retryAction;

  /// No description provided for @dismissAction.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get dismissAction;

  /// No description provided for @onlineAudioTitle.
  ///
  /// In en, this message translates to:
  /// **'Online Audio Streaming'**
  String get onlineAudioTitle;

  /// No description provided for @onlineAudioRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'Online audio streaming requires an internet connection. Please check your network and try again.'**
  String get onlineAudioRequiredMessage;

  /// No description provided for @offlineNoInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'No Internet Connection'**
  String get offlineNoInternetTitle;

  /// No description provided for @pasteAudioUrlTitle.
  ///
  /// In en, this message translates to:
  /// **'Play Direct Audio URL'**
  String get pasteAudioUrlTitle;

  /// No description provided for @pasteAudioUrlHint.
  ///
  /// In en, this message translates to:
  /// **'Paste audio URL here (MP3, AAC, Stream...)'**
  String get pasteAudioUrlHint;

  /// No description provided for @pasteFromClipboard.
  ///
  /// In en, this message translates to:
  /// **'Paste from Clipboard'**
  String get pasteFromClipboard;

  /// No description provided for @playUrlAction.
  ///
  /// In en, this message translates to:
  /// **'Play Stream'**
  String get playUrlAction;

  /// No description provided for @latestOnlineSongs.
  ///
  /// In en, this message translates to:
  /// **'Latest Online Songs'**
  String get latestOnlineSongs;

  /// No description provided for @discoverNewMusic.
  ///
  /// In en, this message translates to:
  /// **'Discover new local & global music'**
  String get discoverNewMusic;

  /// No description provided for @onlineHighlights.
  ///
  /// In en, this message translates to:
  /// **'Online • Highlights'**
  String get onlineHighlights;

  /// No description provided for @onlineFeaturedArtist.
  ///
  /// In en, this message translates to:
  /// **'Online • Featured Artist'**
  String get onlineFeaturedArtist;

  /// No description provided for @trendingTracksTitle.
  ///
  /// In en, this message translates to:
  /// **'Trending Songs'**
  String get trendingTracksTitle;

  /// No description provided for @allTrendingTracks.
  ///
  /// In en, this message translates to:
  /// **'All Trending Songs'**
  String get allTrendingTracks;

  /// No description provided for @popularArtistsTitle.
  ///
  /// In en, this message translates to:
  /// **'Top Artists'**
  String get popularArtistsTitle;

  /// No description provided for @followersCount.
  ///
  /// In en, this message translates to:
  /// **'followers'**
  String get followersCount;

  /// No description provided for @listenAction.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get listenAction;

  /// No description provided for @discoverAudioTracks.
  ///
  /// In en, this message translates to:
  /// **'Discover Audio Tracks'**
  String get discoverAudioTracks;

  /// No description provided for @noTracksAvailable.
  ///
  /// In en, this message translates to:
  /// **'No tracks available right now'**
  String get noTracksAvailable;

  /// No description provided for @noTracksHint.
  ///
  /// In en, this message translates to:
  /// **'Search or select another genre of online music.'**
  String get noTracksHint;

  /// No description provided for @playTrackAction.
  ///
  /// In en, this message translates to:
  /// **'Play Audio Track'**
  String get playTrackAction;

  /// No description provided for @addToFavorites.
  ///
  /// In en, this message translates to:
  /// **'Add to Favorites'**
  String get addToFavorites;

  /// No description provided for @removeFromFavorites.
  ///
  /// In en, this message translates to:
  /// **'Remove from Favorites'**
  String get removeFromFavorites;

  /// No description provided for @addedToFavoritesMsg.
  ///
  /// In en, this message translates to:
  /// **'Added \"{title}\" to favorites'**
  String addedToFavoritesMsg(String title);

  /// No description provided for @removedFromFavoritesMsg.
  ///
  /// In en, this message translates to:
  /// **'Removed \"{title}\" from favorites'**
  String removedFromFavoritesMsg(String title);

  /// No description provided for @unableToStreamAudio.
  ///
  /// In en, this message translates to:
  /// **'Unable to stream audio track at the moment.'**
  String get unableToStreamAudio;

  /// No description provided for @shufflingMusicLibraryMsg.
  ///
  /// In en, this message translates to:
  /// **'Shuffling music library...'**
  String get shufflingMusicLibraryMsg;

  /// No description provided for @playbackHistory.
  ///
  /// In en, this message translates to:
  /// **'Playback History'**
  String get playbackHistory;

  /// No description provided for @recentlyPlayedTracks.
  ///
  /// In en, this message translates to:
  /// **'Recently played tracks'**
  String get recentlyPlayedTracks;

  /// No description provided for @yourFavorites.
  ///
  /// In en, this message translates to:
  /// **'Your favorites'**
  String get yourFavorites;

  /// No description provided for @scanCompleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Scan Complete'**
  String get scanCompleteTitle;

  /// No description provided for @scanningDeviceMediaTitle.
  ///
  /// In en, this message translates to:
  /// **'Scanning Device Media...'**
  String get scanningDeviceMediaTitle;

  /// No description provided for @scanningDeviceMediaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Indexing local FLAC, DSD, audio tracks & 4K video files'**
  String get scanningDeviceMediaSubtitle;

  /// No description provided for @pureAcousticEngine.
  ///
  /// In en, this message translates to:
  /// **'LOCAL AUDIO & VIDEO'**
  String get pureAcousticEngine;

  /// No description provided for @checkingUpdates.
  ///
  /// In en, this message translates to:
  /// **'Checking Updates...'**
  String get checkingUpdates;

  /// No description provided for @checkForUpdates.
  ///
  /// In en, this message translates to:
  /// **'Check for Updates'**
  String get checkForUpdates;

  /// No description provided for @craftedWithPrecision.
  ///
  /// In en, this message translates to:
  /// **'Crafted with precision for audiophiles worldwide.\n© {year} Maxler Acoustic Audio.'**
  String craftedWithPrecision(String year);

  /// No description provided for @shareAppMessage.
  ///
  /// In en, this message translates to:
  /// **'Check out Maxler Player - Premium Offline Acoustic Player: {url}'**
  String shareAppMessage(String url);

  /// No description provided for @updateUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Maxler Player v{version} is up to date • Latest Acoustic Engine'**
  String updateUpToDate(String version);

  /// No description provided for @playingTrackMsg.
  ///
  /// In en, this message translates to:
  /// **'Playing \"{title}\"'**
  String playingTrackMsg(String title);

  /// No description provided for @updatedAliasMsg.
  ///
  /// In en, this message translates to:
  /// **'Updated user alias to \"{alias}\"'**
  String updatedAliasMsg(String alias);

  /// No description provided for @cameraPluginError.
  ///
  /// In en, this message translates to:
  /// **'Please stop and rebuild the app (Full Restart) to register new native camera & gallery plugins.'**
  String get cameraPluginError;

  /// No description provided for @cameraAccessFailed.
  ///
  /// In en, this message translates to:
  /// **'Camera access failed: {error}'**
  String cameraAccessFailed(String error);

  /// No description provided for @galleryAccessFailed.
  ///
  /// In en, this message translates to:
  /// **'Gallery access failed: {error}'**
  String galleryAccessFailed(String error);

  /// No description provided for @musicLabel.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get musicLabel;

  /// No description provided for @videoLabel.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get videoLabel;

  /// No description provided for @freeSpaceLabel.
  ///
  /// In en, this message translates to:
  /// **'Free Space'**
  String get freeSpaceLabel;

  /// No description provided for @availableLabel.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get availableLabel;

  /// No description provided for @highResDigitalBroadcast.
  ///
  /// In en, this message translates to:
  /// **'High-Res Digital Broadcast'**
  String get highResDigitalBroadcast;

  /// No description provided for @stationsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} Stations'**
  String stationsCount(String count);

  /// No description provided for @availableStations.
  ///
  /// In en, this message translates to:
  /// **'Available Stations'**
  String get availableStations;

  /// No description provided for @signalPercentage.
  ///
  /// In en, this message translates to:
  /// **'{percent}% Signal'**
  String signalPercentage(String percent);

  /// No description provided for @liveBroadcast.
  ///
  /// In en, this message translates to:
  /// **'Live Broadcast'**
  String get liveBroadcast;

  /// No description provided for @selectStation.
  ///
  /// In en, this message translates to:
  /// **'Select Station'**
  String get selectStation;

  /// No description provided for @stationFrequencyDesc.
  ///
  /// In en, this message translates to:
  /// **'{frequency} MHz • Greater Cairo'**
  String stationFrequencyDesc(String frequency);

  /// No description provided for @digitalPrecisionTuning.
  ///
  /// In en, this message translates to:
  /// **'Digital Precision Tuning'**
  String get digitalPrecisionTuning;

  /// No description provided for @filterByRegion.
  ///
  /// In en, this message translates to:
  /// **'Filter by Region & Country:'**
  String get filterByRegion;

  /// No description provided for @topArtists.
  ///
  /// In en, this message translates to:
  /// **'Top Artists'**
  String get topArtists;

  /// No description provided for @listenNow.
  ///
  /// In en, this message translates to:
  /// **'Listen'**
  String get listenNow;

  /// No description provided for @nowPlayingHeader.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get nowPlayingHeader;

  /// No description provided for @playerSleepTimerLabel.
  ///
  /// In en, this message translates to:
  /// **'Sleep timer'**
  String get playerSleepTimerLabel;

  /// No description provided for @playerPlaybackQueue.
  ///
  /// In en, this message translates to:
  /// **'Playback queue ({count})'**
  String playerPlaybackQueue(String count);

  /// No description provided for @playerMute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get playerMute;

  /// No description provided for @playerUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get playerUnmute;

  /// No description provided for @playerPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get playerPause;

  /// No description provided for @playerShuffle.
  ///
  /// In en, this message translates to:
  /// **'Shuffle'**
  String get playerShuffle;

  /// No description provided for @playerPreviousTrack.
  ///
  /// In en, this message translates to:
  /// **'Previous track'**
  String get playerPreviousTrack;

  /// No description provided for @playerNextTrack.
  ///
  /// In en, this message translates to:
  /// **'Next track'**
  String get playerNextTrack;

  /// No description provided for @playerRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat track'**
  String get playerRepeat;

  /// No description provided for @urlPastedSuccess.
  ///
  /// In en, this message translates to:
  /// **'URL pasted successfully'**
  String get urlPastedSuccess;

  /// No description provided for @soundcloudPageUrlNotice.
  ///
  /// In en, this message translates to:
  /// **'SoundCloud web page links cannot be played directly as streams.'**
  String get soundcloudPageUrlNotice;

  /// No description provided for @directStreamAdvice.
  ///
  /// In en, this message translates to:
  /// **'To stream directly in the app, use a direct MP3/AAC stream link or search for the track title.'**
  String get directStreamAdvice;

  /// No description provided for @externalDirectStream.
  ///
  /// In en, this message translates to:
  /// **'Direct stream from external URL'**
  String get externalDirectStream;

  /// No description provided for @externalStreamLabel.
  ///
  /// In en, this message translates to:
  /// **'External Stream (Direct Stream)'**
  String get externalStreamLabel;

  /// No description provided for @supportsDirectAudioLinks.
  ///
  /// In en, this message translates to:
  /// **'Supports streaming direct audio URLs (MP3, AAC, SoundCloud Streams)'**
  String get supportsDirectAudioLinks;

  /// No description provided for @trackNameOptionalHint.
  ///
  /// In en, this message translates to:
  /// **'Audio Track Title (Optional)'**
  String get trackNameOptionalHint;

  /// No description provided for @quranRecitationsAndListening.
  ///
  /// In en, this message translates to:
  /// **'Holy Quran Recitations & Listening'**
  String get quranRecitationsAndListening;

  /// No description provided for @allTrendingSongs.
  ///
  /// In en, this message translates to:
  /// **'All Trending Songs'**
  String get allTrendingSongs;

  /// No description provided for @noTrendingSongsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No trending songs available at the moment'**
  String get noTrendingSongsAvailable;

  /// No description provided for @deletePlaylistConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete playlist \"{title}\"? This cannot be undone.'**
  String deletePlaylistConfirm(String title);

  /// No description provided for @deletePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Delete Playlist'**
  String get deletePlaylist;

  /// No description provided for @deletedPlaylistMsg.
  ///
  /// In en, this message translates to:
  /// **'Deleted playlist \"{title}\"'**
  String deletedPlaylistMsg(String title);

  /// No description provided for @playlistTracksHeader.
  ///
  /// In en, this message translates to:
  /// **'PLAYLIST TRACKS ({count})'**
  String playlistTracksHeader(String count);

  /// No description provided for @addTracksToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Add Tracks to Playlist'**
  String get addTracksToPlaylist;

  /// No description provided for @searchTracksOrArtistsHint.
  ///
  /// In en, this message translates to:
  /// **'Search device tracks or artists...'**
  String get searchTracksOrArtistsHint;

  /// No description provided for @noAudioTracksFoundDevice.
  ///
  /// In en, this message translates to:
  /// **'No audio tracks found on device storage'**
  String get noAudioTracksFoundDevice;

  /// No description provided for @noTracksMatchQuery.
  ///
  /// In en, this message translates to:
  /// **'No tracks match your search query'**
  String get noTracksMatchQuery;

  /// No description provided for @addedTrackToPlaylistMsg.
  ///
  /// In en, this message translates to:
  /// **'Added \"{track}\" to {playlist}'**
  String addedTrackToPlaylistMsg(String track, String playlist);

  /// No description provided for @added.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get added;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @createdPlaylistAndAddedTracks.
  ///
  /// In en, this message translates to:
  /// **'Created \"{name}\" and added tracks'**
  String createdPlaylistAndAddedTracks(String name);

  /// No description provided for @failedToCreatePlaylist.
  ///
  /// In en, this message translates to:
  /// **'Failed to create playlist: {error}'**
  String failedToCreatePlaylist(String error);

  /// No description provided for @failedToAddToPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Failed to add to playlist: {error}'**
  String failedToAddToPlaylist(String error);

  /// No description provided for @selectedCount.
  ///
  /// In en, this message translates to:
  /// **'Selected ({count})'**
  String selectedCount(String count);

  /// No description provided for @enterPlaylistNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter playlist name...'**
  String get enterPlaylistNameHint;

  /// No description provided for @selectTracksToAddHeader.
  ///
  /// In en, this message translates to:
  /// **'Select Audio Tracks to Add:'**
  String get selectTracksToAddHeader;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select All'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect All'**
  String get deselectAll;

  /// No description provided for @searchDeviceTracksHint.
  ///
  /// In en, this message translates to:
  /// **'Search device tracks...'**
  String get searchDeviceTracksHint;

  /// No description provided for @noIndexedTracksDevice.
  ///
  /// In en, this message translates to:
  /// **'No indexed tracks found on device storage'**
  String get noIndexedTracksDevice;

  /// No description provided for @noTracksMatchSearch.
  ///
  /// In en, this message translates to:
  /// **'No tracks match search'**
  String get noTracksMatchSearch;

  /// No description provided for @deleteVideoConfirm.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete \"{title}\" from device storage? This cannot be undone.'**
  String deleteVideoConfirm(String title);

  /// No description provided for @couldNotShareVideo.
  ///
  /// In en, this message translates to:
  /// **'Could not share video: {error}'**
  String couldNotShareVideo(String error);

  /// No description provided for @timerOff.
  ///
  /// In en, this message translates to:
  /// **'Off'**
  String get timerOff;

  /// No description provided for @timer15Min.
  ///
  /// In en, this message translates to:
  /// **'15 min'**
  String get timer15Min;

  /// No description provided for @timer30Min.
  ///
  /// In en, this message translates to:
  /// **'30 min'**
  String get timer30Min;

  /// No description provided for @timer45Min.
  ///
  /// In en, this message translates to:
  /// **'45 min'**
  String get timer45Min;

  /// No description provided for @timer60Min.
  ///
  /// In en, this message translates to:
  /// **'60 min'**
  String get timer60Min;

  /// No description provided for @timerEndOfTrack.
  ///
  /// In en, this message translates to:
  /// **'End of Current Track'**
  String get timerEndOfTrack;

  /// No description provided for @noCustomPlaylistsYet.
  ///
  /// In en, this message translates to:
  /// **'No Custom Playlists Yet'**
  String get noCustomPlaylistsYet;

  /// No description provided for @craftPersonalizedSets.
  ///
  /// In en, this message translates to:
  /// **'Craft your personalized acoustic sets and organize your offline music library.'**
  String get craftPersonalizedSets;

  /// No description provided for @createFirstPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Create Your First Playlist'**
  String get createFirstPlaylist;

  /// No description provided for @selectCoverSource.
  ///
  /// In en, this message translates to:
  /// **'Select Cover Source'**
  String get selectCoverSource;

  /// No description provided for @takeAPhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a Photo'**
  String get takeAPhoto;

  /// No description provided for @captureNewCoverWithCamera.
  ///
  /// In en, this message translates to:
  /// **'Capture new cover with camera'**
  String get captureNewCoverWithCamera;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get chooseFromGallery;

  /// No description provided for @selectImageFromStorage.
  ///
  /// In en, this message translates to:
  /// **'Select image from device storage'**
  String get selectImageFromStorage;

  /// No description provided for @tuneCustomFrequency.
  ///
  /// In en, this message translates to:
  /// **'Tune Custom Frequency'**
  String get tuneCustomFrequency;

  /// No description provided for @frequencyMhz.
  ///
  /// In en, this message translates to:
  /// **'Frequency: {freq} MHz'**
  String frequencyMhz(String freq);

  /// No description provided for @stationName.
  ///
  /// In en, this message translates to:
  /// **'Station Name'**
  String get stationName;

  /// No description provided for @saveAndTune.
  ///
  /// In en, this message translates to:
  /// **'Save & Tune Station'**
  String get saveAndTune;

  /// No description provided for @loadingCaps.
  ///
  /// In en, this message translates to:
  /// **'LOADING...'**
  String get loadingCaps;

  /// No description provided for @nowPlayingStatus.
  ///
  /// In en, this message translates to:
  /// **'Now Playing'**
  String get nowPlayingStatus;

  /// No description provided for @connectingStatus.
  ///
  /// In en, this message translates to:
  /// **'Connecting...'**
  String get connectingStatus;

  /// No description provided for @selectedStatus.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selectedStatus;

  /// No description provided for @streamUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Stream Unavailable'**
  String get streamUnavailable;

  /// No description provided for @radioCategoryReligious.
  ///
  /// In en, this message translates to:
  /// **'Religious'**
  String get radioCategoryReligious;

  /// No description provided for @radioCategoryNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get radioCategoryNews;

  /// No description provided for @radioCategoryCulture.
  ///
  /// In en, this message translates to:
  /// **'Culture'**
  String get radioCategoryCulture;

  /// No description provided for @radioCategorySports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get radioCategorySports;

  /// No description provided for @radioCategoryMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get radioCategoryMusic;

  /// No description provided for @radioCategoryEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get radioCategoryEntertainment;

  /// No description provided for @radioCategoryGeneral.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get radioCategoryGeneral;

  /// No description provided for @streamUnavailableForStation.
  ///
  /// In en, this message translates to:
  /// **'Stream is unavailable for this station.'**
  String get streamUnavailableForStation;

  /// No description provided for @unableToPlayStationTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Unable to play station. Try again.'**
  String get unableToPlayStationTryAgain;

  /// No description provided for @customFmStation.
  ///
  /// In en, this message translates to:
  /// **'Custom FM Station'**
  String get customFmStation;

  /// No description provided for @fmTunerTitle.
  ///
  /// In en, this message translates to:
  /// **'FM TUNER'**
  String get fmTunerTitle;

  /// No description provided for @radioPresetsLabel.
  ///
  /// In en, this message translates to:
  /// **'Presets:'**
  String get radioPresetsLabel;

  /// No description provided for @eachStepIncrement.
  ///
  /// In en, this message translates to:
  /// **'Each step represents 0.1 MHz increment'**
  String get eachStepIncrement;

  /// No description provided for @editCustomStation.
  ///
  /// In en, this message translates to:
  /// **'Edit Custom Station'**
  String get editCustomStation;

  /// No description provided for @updateStation.
  ///
  /// In en, this message translates to:
  /// **'Update Station'**
  String get updateStation;

  /// No description provided for @updatedStationMsg.
  ///
  /// In en, this message translates to:
  /// **'Updated station {name}'**
  String updatedStationMsg(String name);

  /// No description provided for @tunedToStation.
  ///
  /// In en, this message translates to:
  /// **'Tuned to {name} ({freq} MHz)'**
  String tunedToStation(String name, String freq);

  /// No description provided for @defaultQuranTrackTitle.
  ///
  /// In en, this message translates to:
  /// **'Surah Al-Anbiya (Verse 18)'**
  String get defaultQuranTrackTitle;

  /// No description provided for @defaultQuranTrackArtist.
  ///
  /// In en, this message translates to:
  /// **'Sheikh Abdul Basit bin Abdul Samad'**
  String get defaultQuranTrackArtist;

  /// No description provided for @defaultQuranTrackAlbum.
  ///
  /// In en, this message translates to:
  /// **'Holy Quran Recitations'**
  String get defaultQuranTrackAlbum;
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
