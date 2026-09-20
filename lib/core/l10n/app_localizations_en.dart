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

  @override
  String get maxlerBrandSubtitle => 'MAXLER AUDIO & CINEMA';

  @override
  String get homeTitle => 'Home';

  @override
  String get onDeviceBadge => '100% ON-DEVICE';

  @override
  String get goodEvening => 'Good evening';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String tracksAndVideosCount(String tracks, String videos) {
    return '$tracks tracks · $videos videos';
  }

  @override
  String get shuffleMusic => 'Shuffle Music';

  @override
  String get rescanStorage => 'Rescan Storage';

  @override
  String get continueWatching => 'Continue Watching';

  @override
  String inProgress(String count) {
    return '$count in progress';
  }

  @override
  String get jumpBackIn => 'Jump Back In';

  @override
  String get seeAll => 'See all';

  @override
  String get deviceStorageAndVaults => 'Device Storage & Vaults';

  @override
  String get directAccess => 'DIRECT ACCESS';

  @override
  String get hiResFlacs => 'Hi-Res FLACs';

  @override
  String get moviesAndShows => 'Movies & Shows';

  @override
  String get recordings => 'Recordings';

  @override
  String get favorites => 'Favorites';

  @override
  String tracksCount(String count) {
    return '$count tracks';
  }

  @override
  String filesCount(String count) {
    return '$count files';
  }

  @override
  String filesAndSize(String files, String size) {
    return '$files files · $size';
  }

  @override
  String get heavyRotation => 'Heavy Rotation';

  @override
  String get thisMonth => 'This Month';

  @override
  String songsCount(String count) {
    return '$count songs';
  }

  @override
  String get navHome => 'Home';

  @override
  String get navMusic => 'Music';

  @override
  String get navVideos => 'Videos';

  @override
  String get navPlaylists => 'Playlists';

  @override
  String get navSettings => 'Settings';

  @override
  String get offlineSanctuary => 'OFFLINE SANCTUARY';

  @override
  String get welcomeToMaxler => 'Welcome to Maxler';

  @override
  String get welcomeSubtitle =>
      'Local Media Hub • 100% Offline, bit-perfect, and zero-tracking playback engineered for pure acoustic warmth.';

  @override
  String get scanDeviceStorage => 'Scan Device Storage';

  @override
  String get selectSpecificFolders => 'Select Specific Folders';

  @override
  String get scanStorageNote =>
      'Scans only on-device caches, FLAC/DSD files, and video repositories.';

  @override
  String get vaultLocations => 'Vault Locations';

  @override
  String mountedCount(String count) {
    return '$count Mounted';
  }

  @override
  String get internalStorage => 'Internal Storage';

  @override
  String get internalStorageDesc => '128 GB • Root';

  @override
  String get microSdCard => 'MicroSD Card';

  @override
  String get microSdCardDesc => '512 GB • Removable';

  @override
  String get downloadsFolder => 'Downloads Folder';

  @override
  String get downloadsFolderDesc => 'Standard Incoming';

  @override
  String get audiobooksPodcasts => 'Audiobooks / Podcasts';

  @override
  String get audiobooksPodcastsDesc => 'Spoken Word Vault';

  @override
  String get mediaCategories => 'Media Categories';

  @override
  String get readyForIndexing => 'Ready for Indexing';

  @override
  String get musicAudioTracks => 'Music & Audio Tracks';

  @override
  String get musicAudioDesc =>
      'Scan local songs, albums & hi-res acoustic rips';

  @override
  String get indexAudio => '+ Index Audio';

  @override
  String get moviesVideoDeck => 'Movies & Video Deck';

  @override
  String get moviesVideoDesc =>
      'Play on-device movies, cinema clips & 4K recordings';

  @override
  String get browseVideos => '+ Browse Videos';

  @override
  String get playlistsQueue => 'Playlists & Queue';

  @override
  String get playlistsQueueDesc =>
      'Import existing playlists or start an empty set';

  @override
  String get importM3u => '+ Import M3U';

  @override
  String get voiceNotesSpokenWord => 'Voice Notes & Spoken Word';

  @override
  String get voiceNotesDesc => 'Lectures, podcasts, audiobooks & voice memos';

  @override
  String get exploreAction => 'Explore';

  @override
  String get craftsmanshipPrinciplesTitle => 'Maxler Craftsmanship Principles';

  @override
  String get craftsmanshipSubtitle => 'Designed exclusively for purists';

  @override
  String get principle1 =>
      '100% Private • No accounts, telemetry, or server syncing';

  @override
  String get principle2 =>
      'Uncompressed formats: DSD, DXD, FLAC, ALAC, WAV, APE';

  @override
  String get principle3 =>
      'Precision DSP with 10-band graphic EQ & tone curves';

  @override
  String get noTracksStoredYet => 'No Tracks Stored Yet?';

  @override
  String get acousticTestDesc =>
      'Generate synthetic acoustic frequency test files to inspect your audio hardware or DAC output right now.';

  @override
  String get runNoiseTest => 'Run 1kHz & Pink Noise Test';

  @override
  String get playerReady => 'Player Ready';

  @override
  String get selectTrackOrScan => 'Select a track or scan storage';

  @override
  String get selectTrack => 'Select Track';

  @override
  String get searchTracksHint => 'Search songs, artists, albums, FLAC, DSD...';

  @override
  String get filterAllFiles => 'All Files';

  @override
  String get filterAudioFlac => 'Audio / FLAC';

  @override
  String get filterVideos => 'Videos';

  @override
  String get filterFolders => 'Folders';

  @override
  String get nowPlayingTitle => 'NOW PLAYING';

  @override
  String playingFrom(String source) {
    return 'Playing from $source';
  }

  @override
  String get losslessBadge => 'LOSSLESS';

  @override
  String get eqPreset => 'EQ Bass+';

  @override
  String sleepTimer(String minutes) {
    return '$minutes min';
  }

  @override
  String get lyrics => 'Lyrics';

  @override
  String swipeUpForNext(String count) {
    return 'Swipe up for Up Next ($count)';
  }

  @override
  String get allCollections => 'All Collections';

  @override
  String get pureAudio => 'Pure Audio';

  @override
  String get cinemaAndVideo => 'Cinema & Video';

  @override
  String get dateModified => 'Date Modified';

  @override
  String get newPlaylist => 'New Playlist';

  @override
  String get smartCrates => 'SMART CRATES';

  @override
  String get onDeviceUpper => '100% ON-DEVICE';

  @override
  String favoritesCountSpec(String count) {
    return '$count tracks • Lossless Vault';
  }

  @override
  String get recentlyAdded => 'Recently Added';

  @override
  String recentlyAddedCountSpec(String count) {
    return '$count tracks • Last 30 Days';
  }

  @override
  String get mostPlayed => 'Most Played';

  @override
  String mostPlayedCountSpec(String count) {
    return '$count tracks • Heavy Rotation';
  }

  @override
  String get hiResLossless => 'Hi-Res Lossless';

  @override
  String hiResLosslessCountSpec(String count) {
    return '$count tracks • 24-bit / 96kHz+';
  }

  @override
  String customPlaylistsHeader(String count) {
    return 'CUSTOM PLAYLISTS ($count)';
  }

  @override
  String get batchEdit => 'Batch Edit';

  @override
  String get localMetadataBackup => 'Local Metadata Backup';

  @override
  String get localMetadataBackupDesc =>
      'Export smart crate rules & playlist files to .M3U or JSON';
}
