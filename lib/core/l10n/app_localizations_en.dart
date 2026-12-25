// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get privacyLocalDisclosure =>
      'Maxler uses device media access to browse and play your local files. Playlists, playback history and profile settings are stored in the app. Online music, radio and links connect to their providers when used.';

  @override
  String get profileLocalUser => 'Local user';

  @override
  String get profilePhotoSaved => 'Profile photo updated.';

  @override
  String get profileSaveFailed => 'Could not save your changes.';

  @override
  String get profileStorageUnavailable =>
      'Device storage information is unavailable.';

  @override
  String get profileIndexedMedia => 'Indexed media';

  @override
  String get profileMediaSummaryUnavailable =>
      'Indexed media information is unavailable.';

  @override
  String profileFreeOfTotal(Object free, Object total) {
    return '$free GB free of $total GB';
  }

  @override
  String profileGigabytes(Object size) {
    return '$size GB';
  }

  @override
  String get clearAudioCacheFailed => 'Unable to clear the audio cache.';

  @override
  String get exportPlaylistFile => 'Export playlist as M3U8';

  @override
  String get playlistCoverSaveFailed => 'Unable to save the playlist cover.';

  @override
  String get playlistExportFailed => 'Unable to export the playlist.';

  @override
  String get unableToPlayAudio => 'Unable to play this audio.';

  @override
  String get videoFileUpdateFailed => 'Unable to update the video file.';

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
  String rescanSuccessMessage(String tracks, String videos) {
    return 'Vault Scan Complete • Recalled $tracks tracks & $videos videos';
  }

  @override
  String get profileContinueListening => 'Continue Listening';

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
  String get allSongs => 'All Songs';

  @override
  String get albums => 'Albums';

  @override
  String get artists => 'Artists';

  @override
  String get offlineSanctuary => 'OFFLINE SANCTUARY';

  @override
  String get welcomeToMaxler => 'Welcome to Maxler';

  @override
  String get welcomeSubtitle =>
      'Browse and play audio and video stored on your device.';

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
  String get openLocalMediaTitle => 'Open a file';

  @override
  String get mediaLinkTitle => 'Play from a link';

  @override
  String get mediaLinkDescription =>
      'Paste a direct link to an audio file, video file, or stream.';

  @override
  String get mediaLinkField => 'Media link';

  @override
  String get mediaLinkPaste => 'Paste link';

  @override
  String get mediaLinkAuto => 'Auto';

  @override
  String get mediaLinkAudio => 'Audio';

  @override
  String get mediaLinkInvalid => 'Enter a valid HTTP or HTTPS media link.';

  @override
  String get mediaLinkChooseType => 'Choose Audio or Video to open this link.';

  @override
  String get mediaLinkOpenYouTube => 'Open in YouTube';

  @override
  String get mediaLinkYouTubeFailed => 'Could not open the YouTube link.';

  @override
  String get openLocalMediaHeading => 'Play audio or video';

  @override
  String get openLocalMediaDescription =>
      'Choose a file to play from your device’s file browser.';

  @override
  String get openLocalMediaBrowse => 'Browse files';

  @override
  String get openLocalMediaWaiting => 'Opening file…';

  @override
  String get openLocalMediaUnsupported =>
      'Choose a supported audio or video file.';

  @override
  String get openLocalMediaUnavailable =>
      'Couldn’t open the file. Try again or choose another file.';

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
  String get homeStartPlaying => 'Start playing';

  @override
  String get homeLibraryEmpty =>
      'No audio or video files were found. Open a file directly or scan again.';

  @override
  String get homeLibraryAccessNeeded =>
      'Open a single file, or allow media access to scan your library.';

  @override
  String get homeLibraryScanFailed =>
      'Your library couldn’t be scanned. Open a file directly or try scanning again.';

  @override
  String get showAsList => 'Show as list';

  @override
  String get showAsGrid => 'Show as grid';

  @override
  String get playlistsEmptyHint =>
      'Use New playlist to group tracks you want to play together.';

  @override
  String get playerReady => 'Player Ready';

  @override
  String get selectTrackOrScan => 'Select a track or scan storage';

  @override
  String get selectTrack => 'Select Track';

  @override
  String get searchTracksHint =>
      'Search local songs, artists, albums, high-resolution FLAC, DSD, WAV audio files and losslessly indexed tracks...';

  @override
  String get searchVideosHint => 'Search movies, videos, clips, 4K...';

  @override
  String get noVideosFound => 'No videos found matching your search';

  @override
  String get filterAllFiles => 'All Files';

  @override
  String get filterAudioFlac => 'Audio / FLAC';

  @override
  String get filterVideos => 'Videos';

  @override
  String get filterFolders => 'Folders';

  @override
  String get musicLibrary => 'Music Library';

  @override
  String tracksAndAlbumsCount(String tracks, String albums) {
    return '$tracks Tracks • $albums Albums';
  }

  @override
  String get sortAudioLibrary => 'Sort Audio Library';

  @override
  String get sortOrder => 'SORT ORDER';

  @override
  String get sortCriteria => 'SORT CRITERIA';

  @override
  String get applySort => 'Apply Sort';

  @override
  String get sortAscending => 'Ascending';

  @override
  String get sortDescending => 'Descending';

  @override
  String get sortDateAdded => 'Date Added';

  @override
  String get sortTitle => 'Title (A-Z)';

  @override
  String get sortArtist => 'Artist Name';

  @override
  String get sortAlbum => 'Album Name';

  @override
  String get sortDuration => 'Duration';

  @override
  String get sortFileSize => 'File Size';

  @override
  String get nowPlayingTitle => 'NOW PLAYING';

  @override
  String playingFrom(String source) {
    return 'Playing from $source';
  }

  @override
  String get losslessBadge => 'LOSSLESS';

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
  String get hiResLossless => 'Lossless Audio';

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

  @override
  String get onDeviceDecoding => '100% ON-DEVICE DECODING';

  @override
  String get unableToPlayVideo => 'Unable to Play Video';

  @override
  String get videoInaccessible =>
      'The video file or source stream is currently inaccessible.';

  @override
  String get goBack => 'Go Back';

  @override
  String get retry => 'Retry';

  @override
  String get muted => 'Muted';

  @override
  String get audioOn => 'Audio ON';

  @override
  String get lock => 'Lock';

  @override
  String get unlockControls => 'Unlock Controls';

  @override
  String get addedToPlaylist => 'Added to Playlist';

  @override
  String get addToPlaylist => 'Add to Playlist';

  @override
  String viewArtist(String artist) {
    return 'View Artist ($artist)';
  }

  @override
  String get viewAlbum => 'View Album';

  @override
  String get playTrack => 'Play Track';

  @override
  String get playVideo => 'Play Video';

  @override
  String get shareVideo => 'Share Video';

  @override
  String get renameVideo => 'Rename Video';

  @override
  String get deleteVideo => 'Delete Video';

  @override
  String get trackInformation => 'Track Information';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get delete => 'Delete';

  @override
  String get rename => 'Rename';

  @override
  String get enterNewName => 'Enter new name';

  @override
  String get audioFormatSpecs => 'Audio Format & Media Specs';

  @override
  String get shareTrack => 'Share Track';

  @override
  String get deleteFromDeviceStorage => 'Delete from Device Storage';

  @override
  String get audioEngineAndDsp => 'Audio Engine & DSP';

  @override
  String get appearanceAndLanguage => 'Appearance & Language';

  @override
  String get appLanguage => 'App Language';

  @override
  String get aboutMaxlerPlayer => 'About Maxler Player';

  @override
  String get aboutMaxlerPlayerDesc => 'Version 1.0.0 • Pure Acoustic Engine';

  @override
  String get shareMaxlerPlayer => 'Share Maxler Player';

  @override
  String get scanToDownload => 'Scan to download the app';

  @override
  String versionInfo(String version) {
    return 'Version $version';
  }

  @override
  String get followUs => 'Follow Us';

  @override
  String get profileTitle => 'Profile';

  @override
  String get profileUserName => 'Alex (Local User)';

  @override
  String get profileUserSubtitle =>
      'Local Storage Vault • Sandboxed 100% Offline';

  @override
  String get editLocalAlias => 'Edit Local Alias';

  @override
  String get localVaultStorage => 'Local Vault Storage';

  @override
  String get indexed => 'INDEXED';

  @override
  String percentFull(String percent) {
    return '$percent% Full';
  }

  @override
  String get internalStorageSub => '/ 512 GB Internal Storage';

  @override
  String get profileLosslessMusic => 'Lossless Music\n42.0 GB';

  @override
  String get profileCinemaAndVideo => 'Cinema & Video\n82.5 GB';

  @override
  String get profileFreeSpace => 'Free Space\n387.5 GB';

  @override
  String get profileTracks => 'Tracks';

  @override
  String get profileTracksSubtitle => '~28MB • 24/96 FLAC';

  @override
  String get profileVideos => 'Videos';

  @override
  String get profileVideosSubtitle => '~2.1GB • 4K/1080p';

  @override
  String get profilePlaylists => 'Playlists';

  @override
  String get profilePlaylistsSubtitle => 'M3U8 Offline';

  @override
  String get usbOtgaAccess => 'USB-C OTG Direct Hardware Access';

  @override
  String get mixerBypass => 'Mixer Bypass:';

  @override
  String get mixerBypassVal => 'Active (Bypassing OS Audio Flinger)';

  @override
  String get acousticPreferences => 'Acoustic Preferences';

  @override
  String get dspEngine => 'DSP ENGINE';

  @override
  String get bitExactPass => 'Bit-Exact Pass';

  @override
  String get hardwareEqOff => 'Hardware EQ Off (Zero Filter)';

  @override
  String get coreDecoder => 'CORE DECODER';

  @override
  String get ffmpegCore => 'FFmpeg Core 6.1';

  @override
  String get ffmpegFormats => 'FLAC • DSD128 • ALAC • Opus';

  @override
  String get hwAccActive => 'Hardware ACC • NEON SIMD Active';

  @override
  String get vaultOperations => 'Vault Operations';

  @override
  String get mountedVaultDirs => 'Mounted Vault Directories';

  @override
  String get mountedDirsValue => '/storage/emulated/0/Music, /Movies (2 paths)';

  @override
  String get backupExportPlaylists => 'Backup & Export Playlists';

  @override
  String get backupExportValue => 'Export playlists as M3U8 files';

  @override
  String get rescanMediaDirectory => 'Rescan Media Directory';

  @override
  String get rescanMediaValue => 'Refresh your audio and video library';

  @override
  String get scanNow => 'Scan Now';

  @override
  String get vaultPrivacyGuarantee => 'Vault Privacy Guarantee';

  @override
  String get oneHundredPercentLocal => '100% LOCAL';

  @override
  String get vaultPrivacyDesc =>
      'Maxler Player runs strictly isolated on this device. Zero analytics, no telemetry, no cloud accounts, and no network connections. Your library and listening history remain strictly yours.';

  @override
  String get historyTitle => 'Listening & Viewing History';

  @override
  String get recentActivity => 'Recent Activity';

  @override
  String get clearHistory => 'Clear History';

  @override
  String get noHistoryYet => 'No history recorded yet';

  @override
  String get historySubtitle =>
      'Your recently played tracks and watched videos';

  @override
  String get pureAcousticEngineBadge => 'LOCAL MEDIA PLAYER';

  @override
  String get checkingUpdate => 'Checking...';

  @override
  String get checkUpdate => 'Check Update';

  @override
  String get linkCopiedToClipboard => 'Link copied to clipboard!';

  @override
  String get communityAndSupport => 'COMMUNITY & SUPPORT';

  @override
  String get rateAndReview => 'Rate & Review Maxler Player';

  @override
  String get rateAndReviewSub => 'Support acoustic development on App Store';

  @override
  String get reportIssue => 'Report an Issue / Feedback';

  @override
  String get reportIssueSub => 'Direct line to Maxler engineering team';

  @override
  String get privacyPolicy => 'Privacy & Offline Policy';

  @override
  String get privacyPolicySub => 'Learn more about local vault isolation';

  @override
  String get officialWebsite => 'Official Website & Docs';

  @override
  String get acousticCraftsmanshipTitle =>
      'Acoustic Craftsmanship & Architecture';

  @override
  String get losslessAudioEngineTitle => 'Lossless Audio Engine';

  @override
  String get losslessAudioEngineSub =>
      'Play supported lossless audio files on compatible devices.';

  @override
  String get cinemaVaultTitle => 'Cinema Vault & HDR';

  @override
  String get cinemaVaultSub =>
      'Dolby Vision & 4K offline playback with zero-latency buffer management.';

  @override
  String get offlinePrivacyTitle => 'Local library and online streaming';

  @override
  String get offlinePrivacySub =>
      'Your local library is stored on your device. Online search and streaming use an internet connection.';

  @override
  String get engineAndArchitectureHeading => 'ENGINE & ARCHITECTURE';

  @override
  String get losslessCodecTitle => 'Lossless Codec Suite';

  @override
  String get losslessCodecSub =>
      'Native playback for 24-bit/192kHz FLAC, DSD, WAV & 4K HDR';

  @override
  String get scanning => 'Scanning...';

  @override
  String musicStorageInfo(Object count, Object gb) {
    return 'Music: $gb GB ($count tracks)';
  }

  @override
  String videoStorageInfo(Object count, Object gb) {
    return 'Video: $gb GB ($count videos)';
  }

  @override
  String freeStorageInfo(Object gb) {
    return 'Free: $gb GB';
  }

  @override
  String get editLocalAliasHint => 'Enter local alias...';

  @override
  String get save => 'Save';

  @override
  String get selectProfilePhoto => 'Select Profile Photo';

  @override
  String get remove => 'Remove';

  @override
  String get takePhoto => 'Take Photo';

  @override
  String get useCamera => 'Use camera';

  @override
  String get chooseGallery => 'Choose Gallery';

  @override
  String get selectFromDevice => 'Select from device';

  @override
  String get acousticPresets => 'ACOUSTIC PRESETS';

  @override
  String get presetHeadphones => 'Headphones';

  @override
  String get presetVinyl => 'Vinyl';

  @override
  String get presetTube => 'Tube Amp';

  @override
  String get presetMic => 'Studio Mic';

  @override
  String get presetCassette => 'Cassette';

  @override
  String get presetWave => 'Sound Wave';

  @override
  String get settingsSubtitle =>
      'Configure acoustic engine, storage vaults, and preferences';

  @override
  String get gaplessPlayback => 'Gapless Playback';

  @override
  String get gaplessPlaybackDesc =>
      'Eliminate silence between album tracks for live sessions';

  @override
  String get storageAndMediaVault => 'Storage & Media Vault';

  @override
  String get clearTempAudioCache => 'Clear Temporary Audio Cache';

  @override
  String get clearTempAudioCacheDesc =>
      'Remove temporary copies created for bundled audio';

  @override
  String get oledPureBlackTheme => 'OLED Pure Black Theme';

  @override
  String get oledPureBlackThemeDesc =>
      'Ultra-dark background optimized for AMOLED screens';

  @override
  String get gaplessEnabledMsg => 'Gapless Playback Enabled';

  @override
  String get gaplessDisabledMsg => 'Gapless Playback Disabled';

  @override
  String get scanningDeviceStorageMsg => 'Scanning device storage for media...';

  @override
  String get tempCacheClearedMsg =>
      'Temporary audio cache cleared successfully';

  @override
  String get oledActiveMsg => 'OLED Pure Black Active';

  @override
  String get standardDarkActiveMsg => 'Standard Dark Active';

  @override
  String get losslessFavoritesVault => 'Lossless Favorites Vault';

  @override
  String get favoritesVaultSub =>
      'Handpicked offline tracks saved to your sanctuary';

  @override
  String get searchFavoritesHint => 'Search favorite songs or artists...';

  @override
  String get noSongsFound => 'No Songs Found';

  @override
  String get noFavoriteSongsYet => 'No Favorite Songs Yet';

  @override
  String get searchFavoritesEmptySub =>
      'Try a different search query for your favorite songs.';

  @override
  String get favoriteEmptyDesc =>
      'Tap the heart icon on any song or in the Now Playing screen to add it to your Lossless Favorites Vault.';

  @override
  String get heavyRotationCrate => 'Heavy Rotation Crate';

  @override
  String get heavyRotationSub =>
      'Top tracks ranked by play count on your device';

  @override
  String get playNumberOne => 'Play #1 Track';

  @override
  String get searchMostPlayedHint => 'Search most played songs...';

  @override
  String get noPlayHistoryYet => 'No Play History Yet';

  @override
  String get heavyRotationEmptyDesc =>
      'Play your favorite offline songs to see them rank in Heavy Rotation!';

  @override
  String get recentlyAddedVault => 'Recently Added Vault';

  @override
  String get recentlyAddedSub =>
      'Latest audio additions indexed on your device';

  @override
  String get playNewest => 'Play Newest';

  @override
  String get searchRecentlyAddedHint => 'Search recently added tracks...';

  @override
  String get noMediaIndexed => 'No Media Indexed';

  @override
  String get scanStorageToLoad =>
      'Scan your device storage to load local audio tracks.';

  @override
  String get hiResLosslessVault => 'Lossless Audio Library';

  @override
  String get hiResLosslessSub => 'Local tracks in recognized lossless formats';

  @override
  String get searchHiResHint => 'Search lossless tracks...';

  @override
  String get noHiResTracks => 'No Lossless Tracks';

  @override
  String get hiResEmptyDesc =>
      'Add FLAC, ALAC, DSD, APE, or PCM files to your device library.';

  @override
  String get codecAllLossless => 'All Lossless';

  @override
  String get themeModeLabel => 'Theme Mode';

  @override
  String get themePaletteLabel => 'Color Palette';

  @override
  String get themePalettePreview => 'Preview';

  @override
  String get themePalettePreviewTitle => 'Preview color palettes';

  @override
  String get themePaletteApply => 'Apply';

  @override
  String get themePaletteSaveFailed => 'Could not save the color palette.';

  @override
  String get themePaletteClassic => 'Classic';

  @override
  String get themePalettePrism => 'Prism';

  @override
  String get themePaletteClassicDescription => 'Maxler’s original gold accents';

  @override
  String get themePalettePrismDescription => 'Violet, teal, and coral accents';

  @override
  String get themePaletteAurora => 'Aurora';

  @override
  String get themePaletteAuroraDescription => 'Cool blue, mint, and lavender';

  @override
  String get themePaletteMosaic => 'Mosaic';

  @override
  String get themePaletteMosaicDescription => 'Rose, cobalt, and amber accents';

  @override
  String get themePaletteSunset => 'Sunset';

  @override
  String get themePaletteSunsetDescription =>
      'Warm orange, pink, and honey tones';

  @override
  String get themeSystem => 'System';

  @override
  String get themeLight => 'Light';

  @override
  String get themeDark => 'Dark';

  @override
  String themeModeChangedMsg(Object mode) {
    return 'Theme mode changed to $mode';
  }

  @override
  String get offlineMusicBanner => '100% OFFLINE MUSIC';

  @override
  String get bitPerfectPlayback => 'Bit-perfect playback';

  @override
  String get deviceStorageLabel => 'Device Storage';

  @override
  String get losslessMaster => 'LOSSLESS\nMASTER';

  @override
  String get hardwareAccel => 'Hardware Accel';

  @override
  String get scenePreview => 'Scene Preview';

  @override
  String get ultraHd => 'Ultra HD';

  @override
  String get multiTrack => 'Multi-Track';

  @override
  String get universalFormat => 'Universal';

  @override
  String get brandNameMain => 'MAXLER';

  @override
  String get brandNameSub => 'Player';

  @override
  String get moreTitle => 'More';

  @override
  String get customUtilitiesAndModules => 'CUSTOM UTILITIES & MODULES';

  @override
  String get slotReservedForFutureModules => 'Slot reserved for future modules';

  @override
  String get fmRadioTitle => 'FM Radio';

  @override
  String get fmRadioSubtitle => 'Internet & Local FM Stations';

  @override
  String get searchRadioStationsHint => 'Search radio stations...';

  @override
  String get noStationsFound => 'No radio stations found';

  @override
  String get liveRadio => 'LIVE RADIO';

  @override
  String get liveBadge => 'LIVE';

  @override
  String get stationQuran => 'Holy Quran Radio';

  @override
  String get stationMixFm => 'Mix FM';

  @override
  String get stationRadioHits => 'Radio Hits';

  @override
  String get stationRadioMasr => 'Radio Masr';

  @override
  String get stationMiddleEast => 'Middle East Radio';

  @override
  String get stationRadio9090 => 'El Radio 9090';

  @override
  String get stationCulture => 'Cultural Program Radio';

  @override
  String get stationNrj => 'NRJ Egypt';

  @override
  String get stationMegaFm => 'Mega FM';

  @override
  String get stationOnSport => 'ON Sport FM';

  @override
  String get stationShaabyFm => 'Shaaby FM';

  @override
  String get stationRadioCairo => 'Radio Cairo FM';

  @override
  String get stationMusicProg => 'Music Program Radio';

  @override
  String get stationNogoumFm => 'Nogoum FM';

  @override
  String get stationGreaterCairo => 'Greater Cairo Radio';

  @override
  String get stationNileFm => 'Nile FM';

  @override
  String get stationNaghamFm => 'Nagham FM';

  @override
  String get stationAghani => 'Aghani Radio';

  @override
  String get stationVoiceOfArabs => 'Voice of the Arabs Radio';

  @override
  String get stationGeneralProg => 'General Program Radio';

  @override
  String get stationYouthSports => 'Youth & Sports Radio';

  @override
  String get onlineMusicTitle => 'Online Music';

  @override
  String get onlineMusicSubtitle => 'Discover & listen to online music';

  @override
  String get onlineBadge => 'ONLINE';

  @override
  String get genreAll => 'All';

  @override
  String get genreMahraganat => 'Mahraganat & Shaabi';

  @override
  String get genreArabicPop => 'Egyptian Pop';

  @override
  String get genreTarab => 'Tarab & Classics';

  @override
  String get genreRap => 'Egyptian Rap';

  @override
  String get genreUnderground => 'Indie & Underground';

  @override
  String get genreSufi => 'Sufi & Inshad';

  @override
  String get genreNubian => 'Nubian & Folk';

  @override
  String get genrePop => 'Pop';

  @override
  String get genreElectronic => 'Electronic';

  @override
  String get genreRock => 'Rock';

  @override
  String get genreMetal => 'Metal';

  @override
  String get genreAlternative => 'Alternative';

  @override
  String get genreExperimental => 'Experimental';

  @override
  String get genrePunk => 'Punk';

  @override
  String get genreFolk => 'Folk';

  @override
  String get genreAmbient => 'Ambient';

  @override
  String get genreSoundtrack => 'Soundtrack';

  @override
  String get genreWorld => 'World Music';

  @override
  String get genreJazz => 'Jazz';

  @override
  String get genreAcoustic => 'Acoustic';

  @override
  String get genreFunk => 'Funk';

  @override
  String get genreRb => 'R&B / Soul';

  @override
  String get genreDevotional => 'Devotional';

  @override
  String get genreClassical => 'Classical';

  @override
  String get genreReggae => 'Reggae';

  @override
  String get genrePodcasts => 'Podcasts';

  @override
  String get genreCountry => 'Country';

  @override
  String get genreSpokenWord => 'Spoken Word';

  @override
  String get genreComedy => 'Comedy';

  @override
  String get genreBlues => 'Blues';

  @override
  String get genreKids => 'Kids';

  @override
  String get genreAudiobooks => 'Audiobooks';

  @override
  String get genreLatin => 'Latin';

  @override
  String get genreLoFi => 'Lo-Fi';

  @override
  String get genreHyperpop => 'Hyperpop';

  @override
  String get genreDancehall => 'Dancehall';

  @override
  String get genreTechno => 'Techno';

  @override
  String get genreTrap => 'Trap';

  @override
  String get genreHouse => 'House';

  @override
  String get genreTechHouse => 'Tech House';

  @override
  String get genreDeepHouse => 'Deep House';

  @override
  String get genreDisco => 'Disco';

  @override
  String get genreElectro => 'Electro';

  @override
  String get genreJungle => 'Jungle';

  @override
  String get genreProgressiveHouse => 'Progressive House';

  @override
  String get genreHardstyle => 'Hardstyle';

  @override
  String get genreGlitchHop => 'Glitch Hop';

  @override
  String get genreTrance => 'Trance';

  @override
  String get genreFutureBass => 'Future Bass';

  @override
  String get genreFutureHouse => 'Future House';

  @override
  String get genreTropicalHouse => 'Tropical House';

  @override
  String get genreDowntempo => 'Downtempo';

  @override
  String get genreDrumAndBass => 'Drum & Bass';

  @override
  String get genreDubstep => 'Dubstep';

  @override
  String get genreJerseyClub => 'Jersey Club';

  @override
  String get genreVaporwave => 'Vaporwave';

  @override
  String get genreMoombahton => 'Moombahton';

  @override
  String get searchOnlineMusicHint =>
      'Search songs, artists, albums, or any vibe on your mind...';

  @override
  String get playbackSpeed => 'Playback Speed';

  @override
  String get speedNormal => 'Normal (1.0x)';

  @override
  String speedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String get connectionError => 'Check your internet connection';

  @override
  String get timeoutError => 'Request timed out. Please try again';

  @override
  String get unauthorizedError => 'Please log in again';

  @override
  String get serverError => 'Server error. Please try again later';

  @override
  String get invalidDataError => 'Invalid response data';

  @override
  String get unknownError => 'Something went wrong';

  @override
  String get soundSystemAlert => 'Audio System Alert';

  @override
  String get retryAction => 'Retry';

  @override
  String get dismissAction => 'OK';

  @override
  String get onlineAudioTitle => 'Online Audio Streaming';

  @override
  String get onlineAudioRequiredMessage =>
      'Online audio streaming requires an internet connection. Please check your network and try again.';

  @override
  String get offlineNoInternetTitle => 'No Internet Connection';

  @override
  String get pasteAudioUrlTitle => 'Play Direct Audio URL';

  @override
  String get pasteAudioUrlHint => 'Paste audio URL here (MP3, AAC, Stream...)';

  @override
  String get pasteFromClipboard => 'Paste from Clipboard';

  @override
  String get playUrlAction => 'Play Stream';

  @override
  String get latestOnlineSongs => 'Latest Online Songs';

  @override
  String get discoverNewMusic => 'Discover new local & global music';

  @override
  String get onlineHighlights => 'Online • Highlights';

  @override
  String get onlineFeaturedArtist => 'Online • Featured Artist';

  @override
  String get trendingTracksTitle => 'Trending Songs';

  @override
  String get allTrendingTracks => 'All Trending Songs';

  @override
  String get popularArtistsTitle => 'Top Artists';

  @override
  String get followersCount => 'followers';

  @override
  String get listenAction => 'Listen';

  @override
  String get discoverAudioTracks => 'Discover Audio Tracks';

  @override
  String get noTracksAvailable => 'No tracks available right now';

  @override
  String get noTracksHint => 'Search or select another genre of online music.';

  @override
  String get playTrackAction => 'Play Audio Track';

  @override
  String get addToFavorites => 'Add to Favorites';

  @override
  String get removeFromFavorites => 'Remove from Favorites';

  @override
  String addedToFavoritesMsg(String title) {
    return 'Added \"$title\" to favorites';
  }

  @override
  String removedFromFavoritesMsg(String title) {
    return 'Removed \"$title\" from favorites';
  }

  @override
  String get unableToStreamAudio =>
      'Unable to stream audio track at the moment.';

  @override
  String get shufflingMusicLibraryMsg => 'Shuffling music library...';

  @override
  String get playbackHistory => 'Playback History';

  @override
  String get recentlyPlayedTracks => 'Recently played tracks';

  @override
  String get yourFavorites => 'Your favorites';

  @override
  String get scanCompleteTitle => 'Scan Complete';

  @override
  String get scanningDeviceMediaTitle => 'Scanning Device Media...';

  @override
  String get scanningDeviceMediaSubtitle =>
      'Indexing local FLAC, DSD, audio tracks & 4K video files';

  @override
  String get pureAcousticEngine => 'LOCAL AUDIO & VIDEO';

  @override
  String get checkingUpdates => 'Checking Updates...';

  @override
  String get checkForUpdates => 'Check for Updates';

  @override
  String craftedWithPrecision(String year) {
    return 'Crafted with precision for audiophiles worldwide.\n© $year Maxler Acoustic Audio.';
  }

  @override
  String shareAppMessage(String url) {
    return 'Check out Maxler Player - Premium Offline Acoustic Player: $url';
  }

  @override
  String updateUpToDate(String version) {
    return 'Maxler Player v$version is up to date • Latest Acoustic Engine';
  }

  @override
  String playingTrackMsg(String title) {
    return 'Playing \"$title\"';
  }

  @override
  String updatedAliasMsg(String alias) {
    return 'Updated user alias to \"$alias\"';
  }

  @override
  String get cameraPluginError =>
      'Please stop and rebuild the app (Full Restart) to register new native camera & gallery plugins.';

  @override
  String cameraAccessFailed(String error) {
    return 'Camera access failed: $error';
  }

  @override
  String galleryAccessFailed(String error) {
    return 'Gallery access failed: $error';
  }

  @override
  String get musicLabel => 'Music';

  @override
  String get videoLabel => 'Video';

  @override
  String get freeSpaceLabel => 'Free Space';

  @override
  String get availableLabel => 'Available';

  @override
  String get highResDigitalBroadcast => 'High-Res Digital Broadcast';

  @override
  String stationsCount(String count) {
    return '$count Stations';
  }

  @override
  String get availableStations => 'Available Stations';

  @override
  String signalPercentage(String percent) {
    return '$percent% Signal';
  }

  @override
  String get liveBroadcast => 'Live Broadcast';

  @override
  String get selectStation => 'Select Station';

  @override
  String stationFrequencyDesc(String frequency) {
    return '$frequency MHz • Greater Cairo';
  }

  @override
  String get digitalPrecisionTuning => 'Digital Precision Tuning';

  @override
  String get filterByRegion => 'Filter by Region & Country:';

  @override
  String get topArtists => 'Top Artists';

  @override
  String get listenNow => 'Listen';

  @override
  String get nowPlayingHeader => 'Now Playing';

  @override
  String get playerSleepTimerLabel => 'Sleep timer';

  @override
  String playerPlaybackQueue(String count) {
    return 'Playback queue ($count)';
  }

  @override
  String get playerMute => 'Mute';

  @override
  String get playerUnmute => 'Unmute';

  @override
  String get playerPause => 'Pause';

  @override
  String get playerShuffle => 'Shuffle';

  @override
  String get playerPreviousTrack => 'Previous track';

  @override
  String get playerNextTrack => 'Next track';

  @override
  String get playerRepeat => 'Repeat track';

  @override
  String get urlPastedSuccess => 'URL pasted successfully';

  @override
  String get soundcloudPageUrlNotice =>
      'SoundCloud web page links cannot be played directly as streams.';

  @override
  String get directStreamAdvice =>
      'To stream directly in the app, use a direct MP3/AAC stream link or search for the track title.';

  @override
  String get externalDirectStream => 'Direct stream from external URL';

  @override
  String get externalStreamLabel => 'External Stream (Direct Stream)';

  @override
  String get supportsDirectAudioLinks =>
      'Supports streaming direct audio URLs (MP3, AAC, SoundCloud Streams)';

  @override
  String get trackNameOptionalHint => 'Audio Track Title (Optional)';

  @override
  String get quranRecitationsAndListening =>
      'Holy Quran Recitations & Listening';

  @override
  String get allTrendingSongs => 'All Trending Songs';

  @override
  String get noTrendingSongsAvailable =>
      'No trending songs available at the moment';

  @override
  String deletePlaylistConfirm(String title) {
    return 'Are you sure you want to delete playlist \"$title\"? This cannot be undone.';
  }

  @override
  String get deletePlaylist => 'Delete Playlist';

  @override
  String deletedPlaylistMsg(String title) {
    return 'Deleted playlist \"$title\"';
  }

  @override
  String playlistTracksHeader(String count) {
    return 'PLAYLIST TRACKS ($count)';
  }

  @override
  String get addTracksToPlaylist => 'Add Tracks to Playlist';

  @override
  String get searchTracksOrArtistsHint => 'Search device tracks or artists...';

  @override
  String get noAudioTracksFoundDevice =>
      'No audio tracks found on device storage';

  @override
  String get noTracksMatchQuery => 'No tracks match your search query';

  @override
  String addedTrackToPlaylistMsg(String track, String playlist) {
    return 'Added \"$track\" to $playlist';
  }

  @override
  String get added => 'Added';

  @override
  String get add => 'Add';

  @override
  String createdPlaylistAndAddedTracks(String name) {
    return 'Created \"$name\" and added tracks';
  }

  @override
  String failedToCreatePlaylist(String error) {
    return 'Failed to create playlist: $error';
  }

  @override
  String failedToAddToPlaylist(String error) {
    return 'Failed to add to playlist: $error';
  }

  @override
  String selectedCount(String count) {
    return 'Selected ($count)';
  }

  @override
  String get enterPlaylistNameHint => 'Enter playlist name...';

  @override
  String get selectTracksToAddHeader => 'Select Audio Tracks to Add:';

  @override
  String get selectAll => 'Select All';

  @override
  String get deselectAll => 'Deselect All';

  @override
  String get searchDeviceTracksHint => 'Search device tracks...';

  @override
  String get noIndexedTracksDevice =>
      'No indexed tracks found on device storage';

  @override
  String get noTracksMatchSearch => 'No tracks match search';

  @override
  String deleteVideoConfirm(String title) {
    return 'Are you sure you want to delete \"$title\" from device storage? This cannot be undone.';
  }

  @override
  String couldNotShareVideo(String error) {
    return 'Could not share video: $error';
  }

  @override
  String get timerOff => 'Off';

  @override
  String get timer15Min => '15 min';

  @override
  String get timer30Min => '30 min';

  @override
  String get timer45Min => '45 min';

  @override
  String get timer60Min => '60 min';

  @override
  String get timerEndOfTrack => 'End of Current Track';

  @override
  String get noCustomPlaylistsYet => 'No Custom Playlists Yet';

  @override
  String get craftPersonalizedSets =>
      'Craft your personalized acoustic sets and organize your offline music library.';

  @override
  String get createFirstPlaylist => 'Create Your First Playlist';

  @override
  String get selectCoverSource => 'Select Cover Source';

  @override
  String get takeAPhoto => 'Take a Photo';

  @override
  String get captureNewCoverWithCamera => 'Capture new cover with camera';

  @override
  String get chooseFromGallery => 'Choose from Gallery';

  @override
  String get selectImageFromStorage => 'Select image from device storage';

  @override
  String get tuneCustomFrequency => 'Tune Custom Frequency';

  @override
  String frequencyMhz(String freq) {
    return 'Frequency: $freq MHz';
  }

  @override
  String get stationName => 'Station Name';

  @override
  String get saveAndTune => 'Save & Tune Station';

  @override
  String get loadingCaps => 'LOADING...';

  @override
  String get nowPlayingStatus => 'Now Playing';

  @override
  String get connectingStatus => 'Connecting...';

  @override
  String get selectedStatus => 'Selected';

  @override
  String get streamUnavailable => 'Stream Unavailable';

  @override
  String get radioCategoryReligious => 'Religious';

  @override
  String get radioCategoryNews => 'News';

  @override
  String get radioCategoryCulture => 'Culture';

  @override
  String get radioCategorySports => 'Sports';

  @override
  String get radioCategoryMusic => 'Music';

  @override
  String get radioCategoryEntertainment => 'Entertainment';

  @override
  String get radioCategoryGeneral => 'General';

  @override
  String get streamUnavailableForStation =>
      'Stream is unavailable for this station.';

  @override
  String get unableToPlayStationTryAgain =>
      'Unable to play station. Try again.';

  @override
  String get customFmStation => 'Custom FM Station';

  @override
  String get fmTunerTitle => 'FM TUNER';

  @override
  String get radioPresetsLabel => 'Presets:';

  @override
  String get eachStepIncrement => 'Each step represents 0.1 MHz increment';

  @override
  String get editCustomStation => 'Edit Custom Station';

  @override
  String get updateStation => 'Update Station';

  @override
  String updatedStationMsg(String name) {
    return 'Updated station $name';
  }

  @override
  String tunedToStation(String name, String freq) {
    return 'Tuned to $name ($freq MHz)';
  }

  @override
  String get defaultQuranTrackTitle => 'Surah Al-Anbiya (Verse 18)';

  @override
  String get defaultQuranTrackArtist => 'Sheikh Abdul Basit bin Abdul Samad';

  @override
  String get defaultQuranTrackAlbum => 'Holy Quran Recitations';
}
