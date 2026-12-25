// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get privacyLocalDisclosure =>
      'يستخدم ماكسلر إذن الوسائط لتصفّح ملفات جهازك وتشغيلها. تُحفظ قوائم التشغيل والسجل وإعدادات الملف الشخصي داخل التطبيق. تتصل ميزات الموسيقى أونلاين والراديو والروابط بمزوّديها عند استخدامها.';

  @override
  String get profileLocalUser => 'مستخدم محلي';

  @override
  String get profilePhotoSaved => 'تم تحديث صورة الملف الشخصي.';

  @override
  String get profileSaveFailed => 'تعذّر حفظ التغييرات.';

  @override
  String get profileStorageUnavailable => 'معلومات مساحة الجهاز غير متاحة.';

  @override
  String get profileIndexedMedia => 'الوسائط المفهرسة';

  @override
  String get profileMediaSummaryUnavailable =>
      'معلومات الوسائط المفهرسة غير متاحة.';

  @override
  String profileFreeOfTotal(Object free, Object total) {
    return '$free غ.ب متاحة من $total غ.ب';
  }

  @override
  String profileGigabytes(Object size) {
    return '$size غ.ب';
  }

  @override
  String get clearAudioCacheFailed => 'تعذّر مسح ذاكرة الصوت المؤقتة.';

  @override
  String get exportPlaylistFile => 'تصدير قائمة التشغيل بصيغة M3U8';

  @override
  String get playlistCoverSaveFailed => 'تعذّر حفظ غلاف قائمة التشغيل.';

  @override
  String get playlistExportFailed => 'تعذّر تصدير قائمة التشغيل.';

  @override
  String get unableToPlayAudio => 'تعذّر تشغيل هذا الصوت.';

  @override
  String get videoFileUpdateFailed => 'تعذّر تعديل ملف الفيديو.';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get getStarted => 'البدء';

  @override
  String get skipForNow => 'تخطي الآن';

  @override
  String get onboarding1Title1 => 'موسيقاك،\n';

  @override
  String get onboarding1Title2 => 'دائماً معك.';

  @override
  String get onboarding1Subtitle =>
      'قم بتشغيل الأغاني المخزنة على جهازك في أي وقت\nبصوت محلي فائق الوضوح.';

  @override
  String get onboarding2Badge => 'مركز الوسائط المحلي';

  @override
  String get onboarding2Title => 'مقاطع الفيديو الخاصة بك،\nجاهزة فوراً';

  @override
  String get onboarding2Subtitle =>
      'شاهد مقاطع الفيديو المحلية الخاصة بك بسلاسة.\nفك تشفير بدون تأخير، ودعم معدل إطارات عالٍ، وإيماءات بديهية بيد واحدة.';

  @override
  String get onboarding3Step => 'الخطوة ٣ من ٣';

  @override
  String get onboarding3Title => 'الوسائط الخاصة بك تبقى خاصة';

  @override
  String get onboarding3Subtitle =>
      'يقوم تطبيق ماكسلر بتشغيل الملفات مباشرة من جهازك.';

  @override
  String get onboarding3Feature1Title => '١٠٠٪ بدون إنترنت';

  @override
  String get onboarding3Feature1Subtitle =>
      'تعمل جميع عمليات التشغيل محليًا. تتم فهرسة الملفات بدقة على جهازك.';

  @override
  String get onboarding3Feature2Title => 'بدون رفع للسحابة';

  @override
  String get onboarding3Feature2Subtitle =>
      'لا يوجد مزامنة خارجية، ولا عمليات في الخلفية، ولا نقل بيانات عن بُعد.';

  @override
  String get onboarding3Feature3Title => 'تحكم كامل بالجهاز';

  @override
  String get onboarding3Feature3Subtitle =>
      'بدون تتبع، وبدون حزم تحليلات، وبدون مراقبة لسلوك الاستماع.';

  @override
  String get exploreDemo => 'استكشف وضع التجربة بدون إنترنت';

  @override
  String get permissionAppTitle => 'مشغل ماكسلر';

  @override
  String get permissionAppSubtitle => 'محرك الصوت والفيديو';

  @override
  String get permissionTitle => 'السماح بالوصول للوسائط';

  @override
  String get permissionSubtitle =>
      'لتشغيل ملفات الموسيقى والفيديو المحلية، يحتاج مشغل ماكسلر إلى الوصول لمساحة تخزين جهازك.';

  @override
  String get permissionFeature1Title => 'ملفات محلية فقط';

  @override
  String get permissionFeature1Subtitle =>
      'يقوم المشغل بمسح أغانيك وفيديوهاتك. تبقى وسائطك بنسبة ١٠٠٪ على جهازك.';

  @override
  String get permissionFeature2Title => 'مسح سريع ومثالي';

  @override
  String get permissionFeature2Subtitle =>
      'يفهرس تنسيقات الصوت ومكتبات الفيديو فوراً وبدون أي تأخير.';

  @override
  String get permissionFeature3Title => 'ضمان الخصوصية الكاملة';

  @override
  String get permissionFeature3Subtitle =>
      'بدون تتبع، وبدون رفع سحابي، ولا يتطلب أي حساب.';

  @override
  String get permissionInfoPrefix =>
      'يمكنك تغيير أو إلغاء الوصول في أي وقت من خلال ';

  @override
  String get permissionInfoHighlight => 'إعدادات الجهاز';

  @override
  String get allowMediaAccess => 'السماح بالوصول للوسائط';

  @override
  String get continueWithoutPermission => 'المتابعة بدون إذن';

  @override
  String get maxlerBrandSubtitle => 'ماكسلر للصوتيات والسينما';

  @override
  String get homeTitle => 'الرئيسية';

  @override
  String get onDeviceBadge => '١٠٠٪ على الجهاز';

  @override
  String get goodEvening => 'مساء الخير';

  @override
  String get goodMorning => 'صباح الخير';

  @override
  String get goodAfternoon => 'مساء الخير';

  @override
  String tracksAndVideosCount(String tracks, String videos) {
    return '$tracks مقطع صوتی · $videos فيديو';
  }

  @override
  String get shuffleMusic => 'تشغيل عشوائي';

  @override
  String get rescanStorage => 'إعادة مسح التخزين';

  @override
  String rescanSuccessMessage(String tracks, String videos) {
    return 'اكتمل مسح التخزين • تم استدعاء $tracks مقطعاً و $videos فيديو';
  }

  @override
  String get profileContinueListening => 'متابعة الاستماع';

  @override
  String get continueWatching => 'متابعة المشاهدة';

  @override
  String inProgress(String count) {
    return '$count قيد التقدم';
  }

  @override
  String get jumpBackIn => 'العودة للاستماع';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get deviceStorageAndVaults => 'تخزين الجهاز والخزائن';

  @override
  String get directAccess => 'وصول مباشر';

  @override
  String get hiResFlacs => 'ملفات FLAC عالية الدقة';

  @override
  String get moviesAndShows => 'أفلام وعروض';

  @override
  String get recordings => 'تسجيلات';

  @override
  String get favorites => 'المفضلة';

  @override
  String tracksCount(String count) {
    return '$count مقطع صوتی';
  }

  @override
  String filesCount(String count) {
    return '$count ملفات';
  }

  @override
  String filesAndSize(String files, String size) {
    return '$files ملفات · $size';
  }

  @override
  String get heavyRotation => 'الأكثر استماعاً';

  @override
  String get thisMonth => 'هذا الشهر';

  @override
  String songsCount(String count) {
    return '$count أغنية';
  }

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navMusic => 'الموسيقى';

  @override
  String get navVideos => 'الفيديوهات';

  @override
  String get navPlaylists => 'قوائم التشغيل';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get allSongs => 'كل المقاطع';

  @override
  String get albums => 'الألبومات';

  @override
  String get artists => 'الفنانون';

  @override
  String get offlineSanctuary => 'ملاذ بدون إنترنت';

  @override
  String get welcomeToMaxler => 'مرحباً بك في ماكسلر';

  @override
  String get welcomeSubtitle => 'تصفّح ملفات الصوت والفيديو على جهازك وشغّلها.';

  @override
  String get scanDeviceStorage => 'مسح تخزين الجهاز';

  @override
  String get selectSpecificFolders => 'تحديد مجلدات معينة';

  @override
  String get scanStorageNote =>
      'يفحص فقط التخزين المؤقت المحلي، وملفات FLAC/DSD، ومستودعات الفيديو.';

  @override
  String get vaultLocations => 'مواقع الخزائن';

  @override
  String mountedCount(String count) {
    return '$count مثبتة';
  }

  @override
  String get internalStorage => 'التخزين الداخلي';

  @override
  String get internalStorageDesc => '١٢٨ ج.ب • الرئيسي';

  @override
  String get microSdCard => 'بطاقة MicroSD';

  @override
  String get microSdCardDesc => '٥١٢ ج.ب • قابلة للإزالة';

  @override
  String get downloadsFolder => 'مجلد التنزيلات';

  @override
  String get downloadsFolderDesc => 'المجلد الوارد القياسي';

  @override
  String get audiobooksPodcasts => 'كتب صوتية / بودكاست';

  @override
  String get audiobooksPodcastsDesc => 'خزينة الكلمة المنطوقة';

  @override
  String get mediaCategories => 'فئات الوسائط';

  @override
  String get readyForIndexing => 'جاهز للفهرسة';

  @override
  String get musicAudioTracks => 'الموسيقى والمقاطع الصوتية';

  @override
  String get musicAudioDesc =>
      'مسح الأغاني والألبومات المحلية والتسجيلات عالية الدقة';

  @override
  String get indexAudio => '+ فهرسة الصوت';

  @override
  String get moviesVideoDeck => 'منصة الأفلام والفيديو';

  @override
  String get moviesVideoDesc =>
      'تشغيل الأفلام ومقاطع السينما وتسجيلات 4K على الجهاز';

  @override
  String get browseVideos => '+ تصفح الفيديوهات';

  @override
  String get openLocalMediaTitle => 'فتح ملف';

  @override
  String get mediaLinkTitle => 'تشغيل من رابط';

  @override
  String get mediaLinkDescription =>
      'الصق رابطًا مباشرًا لملف صوت أو فيديو أو بث.';

  @override
  String get mediaLinkField => 'رابط الوسائط';

  @override
  String get mediaLinkPaste => 'لصق الرابط';

  @override
  String get mediaLinkAuto => 'تلقائي';

  @override
  String get mediaLinkAudio => 'صوت';

  @override
  String get mediaLinkInvalid =>
      'أدخل رابط وسائط صالحًا يبدأ بـ HTTP أو HTTPS.';

  @override
  String get mediaLinkChooseType => 'اختر صوت أو فيديو لفتح الرابط.';

  @override
  String get mediaLinkOpenYouTube => 'فتح في يوتيوب';

  @override
  String get mediaLinkYouTubeFailed => 'تعذّر فتح رابط يوتيوب.';

  @override
  String get openLocalMediaHeading => 'تشغيل صوت أو فيديو';

  @override
  String get openLocalMediaDescription =>
      'اختر ملفًا للتشغيل من مدير ملفات جهازك.';

  @override
  String get openLocalMediaBrowse => 'تصفّح الملفات';

  @override
  String get openLocalMediaWaiting => 'جارٍ فتح الملف…';

  @override
  String get openLocalMediaUnsupported => 'اختر ملف صوت أو فيديو بصيغة مدعومة.';

  @override
  String get openLocalMediaUnavailable =>
      'تعذّر فتح الملف. حاول مرة تانية أو اختر ملفًا آخر.';

  @override
  String get playlistsQueue => 'قوائم التشغيل والطابور';

  @override
  String get playlistsQueueDesc =>
      'استيراد قوائم التشغيل الحالية أو بدء قائمة جديدة';

  @override
  String get importM3u => '+ استيراد M3U';

  @override
  String get voiceNotesSpokenWord => 'الملاحظات الصوتية والكلمة المنطوقة';

  @override
  String get voiceNotesDesc =>
      'المحاضرات، البودكاست، الكتب الصوتية والمذكرات الصوتية';

  @override
  String get exploreAction => 'استكشاف';

  @override
  String get craftsmanshipPrinciplesTitle => 'مبادئ إتقان ماكسلر';

  @override
  String get craftsmanshipSubtitle => 'مصمم خصيصاً لعشاق الصوت النقي';

  @override
  String get principle1 => '١٠٠٪ خاص • بدون حسابات، بدون تتبع، أو مزامنة خوادم';

  @override
  String get principle2 => 'تنسيقات غير مضغوطة: DSD, DXD, FLAC, ALAC, WAV, APE';

  @override
  String get principle3 =>
      'معالجة صوتية دقيقة مع معادل صوتي ١٠ نطاقات ومُنحنيات النغمة';

  @override
  String get homeStartPlaying => 'ابدأ التشغيل';

  @override
  String get homeLibraryEmpty =>
      'لم يتم العثور على ملفات صوت أو فيديو. افتح ملفًا مباشرة أو أعد المسح.';

  @override
  String get homeLibraryAccessNeeded =>
      'افتح ملفًا واحدًا، أو اسمح بالوصول للوسائط لمسح مكتبتك.';

  @override
  String get homeLibraryScanFailed =>
      'تعذّر مسح مكتبتك. افتح ملفًا مباشرة أو أعد المحاولة.';

  @override
  String get showAsList => 'عرض كقائمة';

  @override
  String get showAsGrid => 'عرض كشبكة';

  @override
  String get playlistsEmptyHint =>
      'اضغط «قائمة جديدة» لجمع المقاطع اللي تحب تسمعها مع بعض.';

  @override
  String get playerReady => 'المشغل جاهز';

  @override
  String get selectTrackOrScan => 'اختر مقطعاً أو قم بمسح التخزين';

  @override
  String get selectTrack => 'تحديد مقطع';

  @override
  String get searchTracksHint =>
      'البحث في الأغاني المحلية، الفنانين، الألبومات، ملفات FLAC و DSD عالية الدقة والمقاطع الصوتية المفهرسة...';

  @override
  String get searchVideosHint => 'البحث في الفيديوهات، الأفلام، المقاطع...';

  @override
  String get noVideosFound => 'لم يتم العثور على فيديوهات تطابق بحثك';

  @override
  String get filterAllFiles => 'جميع الملفات';

  @override
  String get filterAudioFlac => 'صوتيات / FLAC';

  @override
  String get filterVideos => 'الفيديوهات';

  @override
  String get filterFolders => 'المجلدات';

  @override
  String get musicLibrary => 'مكتبة الموسيقى';

  @override
  String tracksAndAlbumsCount(String tracks, String albums) {
    return '$tracks مقطوعة • $albums ألبوم';
  }

  @override
  String get sortAudioLibrary => 'ترتيب مكتبة الموسيقى';

  @override
  String get sortOrder => 'ترتيب التصاعدي/التنازلي';

  @override
  String get sortCriteria => 'معيار الترتيب';

  @override
  String get applySort => 'تطبيق الترتيب';

  @override
  String get sortAscending => 'تصاعدي';

  @override
  String get sortDescending => 'تنازلي';

  @override
  String get sortDateAdded => 'تاريخ الإضافة';

  @override
  String get sortTitle => 'العنوان (أ-ي)';

  @override
  String get sortArtist => 'اسم الفنان';

  @override
  String get sortAlbum => 'اسم الألبوم';

  @override
  String get sortDuration => 'المدة';

  @override
  String get sortFileSize => 'حجم الملف';

  @override
  String get nowPlayingTitle => 'جاري التشغيل الآن';

  @override
  String playingFrom(String source) {
    return 'يتم التشغيل من $source';
  }

  @override
  String get losslessBadge => 'بدون فقدان';

  @override
  String sleepTimer(String minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get lyrics => 'الكلمات';

  @override
  String swipeUpForNext(String count) {
    return 'اسحب للأعلى لقائمة التالي ($count)';
  }

  @override
  String get allCollections => 'جميع المجموعات';

  @override
  String get pureAudio => 'صوتيات نقية';

  @override
  String get cinemaAndVideo => 'سينما وفيديو';

  @override
  String get dateModified => 'تاريخ التعديل';

  @override
  String get newPlaylist => 'قائمة جديدة';

  @override
  String get smartCrates => 'الصناديق الذكية';

  @override
  String get onDeviceUpper => '١٠٠٪ على الجهاز';

  @override
  String favoritesCountSpec(String count) {
    return '$count مقطع • خزينة عالية الدقة';
  }

  @override
  String get recentlyAdded => 'المضافة مؤخراً';

  @override
  String recentlyAddedCountSpec(String count) {
    return '$count مقطع • آخر ٣٠ يوماً';
  }

  @override
  String get mostPlayed => 'الأكثر تشغيلاً';

  @override
  String mostPlayedCountSpec(String count) {
    return '$count مقطع • استماع مكثف';
  }

  @override
  String get hiResLossless => 'صوتيات بدون فقدان';

  @override
  String hiResLosslessCountSpec(String count) {
    return '$count مقطع • 24-bit / 96kHz+';
  }

  @override
  String customPlaylistsHeader(String count) {
    return 'قوائم مخصصة ($count)';
  }

  @override
  String get batchEdit => 'تعديل دفعة واحدة';

  @override
  String get localMetadataBackup => 'نسخ احتياطي للبيانات';

  @override
  String get localMetadataBackupDesc =>
      'تصدير قواعد القوائم الذكية إلى ملفات M3U أو JSON';

  @override
  String get onDeviceDecoding => 'تفكيك التشفير ١٠٠٪ على الجهاز';

  @override
  String get unableToPlayVideo => 'تعذر تشغيل الفيديو';

  @override
  String get videoInaccessible => 'ملف الفيديو أو البث الحالي غير متاح.';

  @override
  String get goBack => 'الرجوع';

  @override
  String get retry => 'إعادة المحاولة';

  @override
  String get muted => 'مكتوم';

  @override
  String get audioOn => 'الصوت يعمل';

  @override
  String get lock => 'قفل';

  @override
  String get unlockControls => 'إلغاء قفل عناصر التحكم';

  @override
  String get addedToPlaylist => 'تمت الإضافة إلى قائمة التشغيل';

  @override
  String get addToPlaylist => 'إضافة إلى قائمة التشغيل';

  @override
  String viewArtist(String artist) {
    return 'عرض الفنان ($artist)';
  }

  @override
  String get viewAlbum => 'عرض الألبوم';

  @override
  String get playTrack => 'تشغيل المقطع';

  @override
  String get playVideo => 'تشغيل الفيديو';

  @override
  String get shareVideo => 'مشاركة الفيديو';

  @override
  String get renameVideo => 'إعادة تسمية الفيديو';

  @override
  String get deleteVideo => 'حذف الفيديو';

  @override
  String get trackInformation => 'معلومات المقطع';

  @override
  String get cancel => 'إلغاء';

  @override
  String get close => 'إغلاق';

  @override
  String get delete => 'حذف';

  @override
  String get rename => 'إعادة تسمية';

  @override
  String get enterNewName => 'أدخل الاسم الجديد';

  @override
  String get audioFormatSpecs => 'تنسيق الصوت ومواصفات الوسائط';

  @override
  String get shareTrack => 'مشاركة المقطع';

  @override
  String get deleteFromDeviceStorage => 'حذف من ذاكرة الجهاز';

  @override
  String get audioEngineAndDsp => 'محرك الصوت ومعالجة الإشارات';

  @override
  String get appearanceAndLanguage => 'المظهر واللغة';

  @override
  String get appLanguage => 'لغة التطبيق';

  @override
  String get aboutMaxlerPlayer => 'حول ماكسلر بلاير';

  @override
  String get aboutMaxlerPlayerDesc => 'الإصدار 1.0.0 • محرك صوتي نقي';

  @override
  String get shareMaxlerPlayer => 'مشاركة ماكسلر بلاير';

  @override
  String get scanToDownload => 'امسح الرمز لتحميل التطبيق';

  @override
  String versionInfo(String version) {
    return 'الإصدار $version';
  }

  @override
  String get followUs => 'تابعنا';

  @override
  String get profileTitle => 'الملف الشخصي';

  @override
  String get profileUserName => 'أليكس (مستخدم محلي)';

  @override
  String get profileUserSubtitle =>
      'مستودع التخزين المحلي • معزول بلا إنترنت 100%';

  @override
  String get editLocalAlias => 'تعديل الاسم المستعار المحلي';

  @override
  String get localVaultStorage => 'مستودع التخزين المحلي';

  @override
  String get indexed => 'مفهرس';

  @override
  String percentFull(String percent) {
    return '$percent% ممتلئ';
  }

  @override
  String get internalStorageSub => '/ 512 جيجابايت تخزين داخلي';

  @override
  String get profileLosslessMusic => 'موسيقى بدون فقدان\n42.0 جيجابايت';

  @override
  String get profileCinemaAndVideo => 'السينما والفيديو\n82.5 جيجابايت';

  @override
  String get profileFreeSpace => 'مساحة فارغة\n387.5 جيجابايت';

  @override
  String get profileTracks => 'مقاطع';

  @override
  String get profileTracksSubtitle => '~28 ميجابايت • 24/96 FLAC';

  @override
  String get profileVideos => 'فيديوهات';

  @override
  String get profileVideosSubtitle => '~2.1 جيجابايت • 4K/1080p';

  @override
  String get profilePlaylists => 'قوائم التشغيل';

  @override
  String get profilePlaylistsSubtitle => 'M3U8 غير متصل';

  @override
  String get usbOtgaAccess => 'وصول مباشر للعتاد عبر USB-C OTG';

  @override
  String get mixerBypass => 'تجاوز المازج:';

  @override
  String get mixerBypassVal => 'نشط (تجاوز نظام فلينجر للصوت)';

  @override
  String get acousticPreferences => 'التفضيلات الصوتية';

  @override
  String get dspEngine => 'محرك المعالجة DSP';

  @override
  String get bitExactPass => 'تمرير مطابق للبت';

  @override
  String get hardwareEqOff => 'معادل الأجهزة مطفأ (بدون مرشح)';

  @override
  String get coreDecoder => 'المحلل الرئيسي';

  @override
  String get ffmpegCore => 'FFmpeg Core 6.1';

  @override
  String get ffmpegFormats => 'FLAC • DSD128 • ALAC • Opus';

  @override
  String get hwAccActive => 'تسريع الأجهزة • NEON SIMD نشط';

  @override
  String get vaultOperations => 'عمليات المستودع';

  @override
  String get mountedVaultDirs => 'مجلدات المستودع المثبتة';

  @override
  String get mountedDirsValue =>
      '/storage/emulated/0/Music, /Movies (2 مسارات)';

  @override
  String get backupExportPlaylists => 'نسخ احتياطي وتصدير قوائم التشغيل';

  @override
  String get backupExportValue => 'تصدير قوائم التشغيل كملفات M3U8';

  @override
  String get rescanMediaDirectory => 'إعادة مسح مجلد الوسائط';

  @override
  String get rescanMediaValue => 'تحديث مكتبة الصوت والفيديو';

  @override
  String get scanNow => 'امسح الآن';

  @override
  String get vaultPrivacyGuarantee => 'ضمان خصوصية المستودع';

  @override
  String get oneHundredPercentLocal => 'محلي 100%';

  @override
  String get vaultPrivacyDesc =>
      'يعمل ماكسلر بلاير بمعزل تام على هذا الجهاز. بدون تحليلات، بدون قياس عن بعد، بدون حسابات سحابية، وبدون اتصالات شبكية. مكتبتك وسجل استماعك يظلان ملكاً لك وحدك.';

  @override
  String get historyTitle => 'سجل الاستماع والمشاهدة';

  @override
  String get recentActivity => 'النشاط الأخير';

  @override
  String get clearHistory => 'مسح السجل';

  @override
  String get noHistoryYet => 'لم يتم تسجيل أي نشاط بعد';

  @override
  String get historySubtitle => 'مقاطعك الصوتية ومقاطع الفيديو المشاهدة مؤخراً';

  @override
  String get pureAcousticEngineBadge => 'مشغّل وسائط محلي';

  @override
  String get checkingUpdate => 'جاري التحقق...';

  @override
  String get checkUpdate => 'التحقق من التحديث';

  @override
  String get linkCopiedToClipboard => 'تم نسخ الرابط للحافظة!';

  @override
  String get communityAndSupport => 'المجتمع والدعم';

  @override
  String get rateAndReview => 'قيم ومراجعة ماكسلر بلاير';

  @override
  String get rateAndReviewSub => 'ادعم تطوير محرك الصوت على المتجر';

  @override
  String get reportIssue => 'الإبلاغ عن مشكلة / ملاحظات';

  @override
  String get reportIssueSub => 'خط مباشر لفريق هندسة ماكسلر';

  @override
  String get privacyPolicy => 'سياسة الخصوصية وبدون إنترنت';

  @override
  String get privacyPolicySub => 'تعرف على المزيد حول عزل المستودع المحلي';

  @override
  String get officialWebsite => 'الموقع الرسمي والوثائق';

  @override
  String get acousticCraftsmanshipTitle => 'الحرفية الصوتية والهندسة';

  @override
  String get losslessAudioEngineTitle => 'محرك الصوت بدون فقدان';

  @override
  String get losslessAudioEngineSub =>
      'شغّل ملفات الصوت بدون فقدان بالصيغ المدعومة على جهازك.';

  @override
  String get cinemaVaultTitle => 'مستودع السينما و HDR';

  @override
  String get cinemaVaultSub =>
      'تشغيل Dolby Vision و 4K بدون إنترنت مع إدارة تخزين مؤقت خالية من التأخير.';

  @override
  String get offlinePrivacyTitle => 'المكتبة المحلية والبث عبر الإنترنت';

  @override
  String get offlinePrivacySub =>
      'تُخزَّن مكتبتك المحلية على جهازك. يستخدم البحث والبث عبر الإنترنت اتصالًا بالشبكة.';

  @override
  String get engineAndArchitectureHeading => 'المحرك والهندسة المعمارية';

  @override
  String get losslessCodecTitle => 'حزمة الترميز بدون فقدان';

  @override
  String get losslessCodecSub =>
      'تشغيل أصلي لملفات FLAC عهدة 24-bit/192kHz، DSD، WAV و 4K HDR';

  @override
  String get scanning => 'جاري المسح...';

  @override
  String musicStorageInfo(Object count, Object gb) {
    return 'الموسيقى: $gb جيجابايت ($count مقطع)';
  }

  @override
  String videoStorageInfo(Object count, Object gb) {
    return 'الفيديو: $gb جيجابايت ($count فيديو)';
  }

  @override
  String freeStorageInfo(Object gb) {
    return 'المساحة الحرة: $gb جيجابايت';
  }

  @override
  String get editLocalAliasHint => 'أدخل الاسم المستعار المحلي...';

  @override
  String get save => 'حفظ';

  @override
  String get selectProfilePhoto => 'اختر صورة الملف الشخصي';

  @override
  String get remove => 'إزالة';

  @override
  String get takePhoto => 'التقاط صورة';

  @override
  String get useCamera => 'استخدام الكاميرا';

  @override
  String get chooseGallery => 'اختيار من المعرض';

  @override
  String get selectFromDevice => 'اختر من الجهاز';

  @override
  String get acousticPresets => 'التصاميم الصوتية';

  @override
  String get presetHeadphones => 'سماعات الرأس';

  @override
  String get presetVinyl => 'أسطوانة';

  @override
  String get presetTube => 'مضخم صممي';

  @override
  String get presetMic => 'ميكروفون';

  @override
  String get presetCassette => 'كاسيت';

  @override
  String get presetWave => 'موجة صوتية';

  @override
  String get settingsSubtitle => 'تكوين محرك الصوت، خزائن التخزين، والتفضيلات';

  @override
  String get gaplessPlayback => 'تشغيل بدون فواصل';

  @override
  String get gaplessPlaybackDesc =>
      'القضاء على الصمت بين مسارات الألبومات للحفلات الحية';

  @override
  String get storageAndMediaVault => 'التخزين ومستودع الوسائط';

  @override
  String get clearTempAudioCache => 'مسح التخزين المؤقت للصوت';

  @override
  String get clearTempAudioCacheDesc =>
      'تفريغ ملفات التخزين المؤقت وفهارس الموجات الصوتية';

  @override
  String get oledPureBlackTheme => 'مظهر أسود نقي (OLED)';

  @override
  String get oledPureBlackThemeDesc => 'خلفية داكنة للغاية محسنة لشاشات AMOLED';

  @override
  String get gaplessEnabledMsg => 'تم تفعيل التشغيل بدون فواصل';

  @override
  String get gaplessDisabledMsg => 'تم تعطيل التشغيل بدون فواصل';

  @override
  String get scanningDeviceStorageMsg => 'جاري مسح تخزين الجهاز للوسائط...';

  @override
  String get tempCacheClearedMsg => 'تم مسح التخزين المؤقت بنجاح';

  @override
  String get oledActiveMsg => 'مظهر الأسود النقي مفعل';

  @override
  String get standardDarkActiveMsg => 'المظهر الداكن العادي مفعل';

  @override
  String get losslessFavoritesVault => 'خزينة المفضلة بدون فقدان';

  @override
  String get favoritesVaultSub => 'المقاطع المختارة المحفوظة في ملاذك';

  @override
  String get searchFavoritesHint => 'البحث في الأغاني أو الفنانين المفضلة...';

  @override
  String get noSongsFound => 'لم يتم العثور على أغاني';

  @override
  String get noFavoriteSongsYet => 'لا توجد أغاني مفضلة بعد';

  @override
  String get searchFavoritesEmptySub => 'جرب مصطلح بحث مختلف للأغاني المفضلة.';

  @override
  String get favoriteEmptyDesc =>
      'انقر على رمز القلب على أي أغنية أو في شاشة التشغيل لإضافتها إلى خزينة المفضلة.';

  @override
  String get heavyRotationCrate => 'صندوق الاستماع المكثف';

  @override
  String get heavyRotationSub =>
      'أبرز المقاطع مرتبة حسب عدد مرات التشغيل على جهازك';

  @override
  String get playNumberOne => 'تشغيل المقطع الأول';

  @override
  String get searchMostPlayedHint => 'البحث في الأغاني الأكثر تشغيلاً...';

  @override
  String get noPlayHistoryYet => 'لا يوجد سجل تشغيل بعد';

  @override
  String get heavyRotationEmptyDesc =>
      'قم بتشغيل أغانيك المفضلة لترى تصنيفها في قائمة الاستماع المكثف!';

  @override
  String get recentlyAddedVault => 'خزينة المضاف مؤخراً';

  @override
  String get recentlyAddedSub => 'أحدث الإضافات الصوتية المفهرسة على جهازك';

  @override
  String get playNewest => 'تشغيل الأحدث';

  @override
  String get searchRecentlyAddedHint => 'البحث في المقاطع المضافة مؤخراً...';

  @override
  String get noMediaIndexed => 'لا توجد وسائط مفهرسة';

  @override
  String get scanStorageToLoad =>
      'قم بمَسح تخزين جهازك لتحميل المقاطع الصوتية المحلية.';

  @override
  String get hiResLosslessVault => 'مكتبة الصوت بدون فقدان';

  @override
  String get hiResLosslessSub => 'ملفات محلية بصيغ صوت بدون فقدان';

  @override
  String get searchHiResHint => 'ابحث في المقاطع بدون فقدان...';

  @override
  String get noHiResTracks => 'لا توجد مقاطع بصيغ بدون فقدان';

  @override
  String get hiResEmptyDesc =>
      'أضف ملفات FLAC أو ALAC أو DSD أو APE أو PCM إلى مكتبة الجهاز.';

  @override
  String get codecAllLossless => 'جميع الملفات النقية';

  @override
  String get themeModeLabel => 'وضع المظهر';

  @override
  String get themePaletteLabel => 'لوحة الألوان';

  @override
  String get themePalettePreview => 'معاينة';

  @override
  String get themePalettePreviewTitle => 'معاينة لوحات الألوان';

  @override
  String get themePaletteApply => 'تطبيق';

  @override
  String get themePaletteSaveFailed => 'تعذّر حفظ لوحة الألوان.';

  @override
  String get themePaletteClassic => 'كلاسيكي';

  @override
  String get themePalettePrism => 'بريزم';

  @override
  String get themePaletteClassicDescription =>
      'اللمسات الذهبية الأصلية لماكسلر';

  @override
  String get themePalettePrismDescription => 'لمسات بنفسجية وفيروزية ومرجانية';

  @override
  String get themePaletteAurora => 'أورورا';

  @override
  String get themePaletteAuroraDescription =>
      'أزرق بارد وأخضر نعناعي وبنفسجي فاتح';

  @override
  String get themePaletteMosaic => 'موزاييك';

  @override
  String get themePaletteMosaicDescription => 'لمسات وردية وزرقاء وعنبرية';

  @override
  String get themePaletteSunset => 'سانسِت';

  @override
  String get themePaletteSunsetDescription =>
      'درجات دافئة من البرتقالي والوردي والعسلي';

  @override
  String get themeSystem => 'النظام';

  @override
  String get themeLight => 'فاتح';

  @override
  String get themeDark => 'داكن';

  @override
  String themeModeChangedMsg(Object mode) {
    return 'تم تغيير وضع المظهر إلى $mode';
  }

  @override
  String get offlineMusicBanner => '١٠٠٪ موسيقى بدون إنترنت';

  @override
  String get bitPerfectPlayback => 'تشغيل عالي الدقة';

  @override
  String get deviceStorageLabel => 'ذاكرة الجهاز';

  @override
  String get losslessMaster => 'تسجيل صوتی\nنقي عالي الدقة';

  @override
  String get hardwareAccel => 'تسريع العتاد';

  @override
  String get scenePreview => 'معاينة المشهد';

  @override
  String get ultraHd => 'فائق الدقة';

  @override
  String get multiTrack => 'متعدد المسارات';

  @override
  String get universalFormat => 'شامل التوافق';

  @override
  String get brandNameMain => 'ماكسلر';

  @override
  String get brandNameSub => 'مشغل';

  @override
  String get moreTitle => 'المزيد';

  @override
  String get customUtilitiesAndModules => 'أدوات وموديولات مخصصة';

  @override
  String get slotReservedForFutureModules =>
      'مساحة مخصصة لإضافة الموديولات القادمة';

  @override
  String get fmRadioTitle => 'راديو FM';

  @override
  String get fmRadioSubtitle => 'محطات الراديو المحلية وعبر الإنترنت';

  @override
  String get searchRadioStationsHint => 'البحث في محطات الراديو...';

  @override
  String get noStationsFound => 'لم يتم العثور على محطات راديو';

  @override
  String get liveRadio => 'راديو مباشر';

  @override
  String get liveBadge => 'مباشر';

  @override
  String get stationQuran => 'إذاعة القرآن الكريم';

  @override
  String get stationMixFm => 'ميكس إف إم';

  @override
  String get stationRadioHits => 'راديو هيتس';

  @override
  String get stationRadioMasr => 'راديو مصر';

  @override
  String get stationMiddleEast => 'إذاعة الشرق الأوسط';

  @override
  String get stationRadio9090 => 'الراديو 9090';

  @override
  String get stationCulture => 'إذاعة البرنامج الثقافي';

  @override
  String get stationNrj => 'NRJ مصر';

  @override
  String get stationMegaFm => 'ميجا إف إم';

  @override
  String get stationOnSport => 'أون سبورت إف إم';

  @override
  String get stationShaabyFm => 'شعبي إف إم';

  @override
  String get stationRadioCairo => 'راديو القاهرة إف إم';

  @override
  String get stationMusicProg => 'إذاعة البرنامج الموسيقي';

  @override
  String get stationNogoumFm => 'نجوم إف إم';

  @override
  String get stationGreaterCairo => 'إذاعة القاهرة الكبرى';

  @override
  String get stationNileFm => 'نايل إف إم';

  @override
  String get stationNaghamFm => 'نغم إف إم';

  @override
  String get stationAghani => 'إذاعة الأغاني';

  @override
  String get stationVoiceOfArabs => 'إذاعة صوت العرب';

  @override
  String get stationGeneralProg => 'إذاعة البرنامج العام';

  @override
  String get stationYouthSports => 'إذاعة الشباب والرياضة';

  @override
  String get onlineMusicTitle => 'الموسيقى عبر الإنترنت';

  @override
  String get onlineMusicSubtitle => 'اكتشف واستمع إلى الموسيقى عبر الإنترنت';

  @override
  String get onlineBadge => 'أونلاين';

  @override
  String get genreAll => 'كل المزيكا';

  @override
  String get genreMahraganat => 'مهرجانات وشعبي مصري';

  @override
  String get genreArabicPop => 'بوب مصري حديث';

  @override
  String get genreTarab => 'طرب أصيل وجميل';

  @override
  String get genreRap => 'راب مصري وسين';

  @override
  String get genreUnderground => 'أندرغراوند ومستقلة';

  @override
  String get genreSufi => 'حضرة وتواشيح وذكر';

  @override
  String get genreNubian => 'فلكلور نوبي وصعيدي';

  @override
  String get genrePop => 'بوب عالمي';

  @override
  String get genreElectronic => 'إلكترونيكا ومزيكا إلكترونية';

  @override
  String get genreRock => 'روك وميتال';

  @override
  String get genreMetal => 'هارد ميتال';

  @override
  String get genreAlternative => 'موسيقى بديلة';

  @override
  String get genreExperimental => 'مزيكا تجريبية';

  @override
  String get genrePunk => 'بانك روك';

  @override
  String get genreFolk => 'تراث وفلكلور';

  @override
  String get genreAmbient => 'مزيكا هادئة ومحيطية';

  @override
  String get genreSoundtrack => 'موسيقى أفلام ومسلسلات';

  @override
  String get genreWorld => 'مزيكا عالمية';

  @override
  String get genreJazz => 'جاز وبلوز';

  @override
  String get genreAcoustic => 'أكوستيك وجيتار';

  @override
  String get genreFunk => 'فانك وديسكو';

  @override
  String get genreRb => 'آر أند بي (R&B)';

  @override
  String get genreDevotional => 'أغاني وأناشيد دينية';

  @override
  String get genreClassical => 'موسيقى كلاسيكية';

  @override
  String get genreReggae => 'ريغي وكراتيبين';

  @override
  String get genrePodcasts => 'بودكاست وبرامج';

  @override
  String get genreCountry => 'كانتري وفلكلور ريفي';

  @override
  String get genreSpokenWord => 'شعر وكلمة منطوقة';

  @override
  String get genreComedy => 'مونولوج ومسرحيات كوميدية';

  @override
  String get genreBlues => 'بلوز وجاز عتيق';

  @override
  String get genreKids => 'أغاني أطفال زمان';

  @override
  String get genreAudiobooks => 'كتب صوتية وروايات';

  @override
  String get genreLatin => 'موسيقى لاتينية';

  @override
  String get genreLoFi => 'لو-فاي للمذاكرة والرواق';

  @override
  String get genreHyperpop => 'هايبوب حديث';

  @override
  String get genreDancehall => 'دانس هول حماسي';

  @override
  String get genreTechno => 'تكنو ودي جي';

  @override
  String get genreTrap => 'تراب وسين راب';

  @override
  String get genreHouse => 'هاوس دبيس';

  @override
  String get genreTechHouse => 'تيك هاوس سهرانين';

  @override
  String get genreDeepHouse => 'ديب هاوس رائق';

  @override
  String get genreDisco => 'ديسكو السبعينات والثمانينات';

  @override
  String get genreElectro => 'إلكترو دانس';

  @override
  String get genreJungle => 'جانجل ودرم أند بيس';

  @override
  String get genreProgressiveHouse => 'بروجريسيف هاوس';

  @override
  String get genreHardstyle => 'هارد ستايل حماسي';

  @override
  String get genreGlitchHop => 'جليتش هوب';

  @override
  String get genreTrance => 'ترانس إلكتروني';

  @override
  String get genreFutureBass => 'فيوتشر بيس';

  @override
  String get genreFutureHouse => 'فيوتشر هاوس';

  @override
  String get genreTropicalHouse => 'تروبيكال هاوس صيفي';

  @override
  String get genreDowntempo => 'داون تيمبو هادئ';

  @override
  String get genreDrumAndBass => 'درام أند بيس';

  @override
  String get genreDubstep => 'دبستيب قوي';

  @override
  String get genreJerseyClub => 'جيرسي كلوب';

  @override
  String get genreVaporwave => 'فابور ويف ريترو';

  @override
  String get genreMoombahton => 'مومباتون لاتيني';

  @override
  String get searchOnlineMusicHint =>
      'دور على أغنيتك، الفنان، أو الألبوم اللي في بالك دلوقتي...';

  @override
  String get playbackSpeed => 'سرعة التشغيل';

  @override
  String get speedNormal => 'عادية (1.0x)';

  @override
  String speedLabel(String speed) {
    return '${speed}x';
  }

  @override
  String get connectionError => 'تأكد من اتصالك بالإنترنت يا بطل.';

  @override
  String get timeoutError => 'انتهت مهلة الاتصال، جرب تاني بعد شوية.';

  @override
  String get unauthorizedError => 'مطلوب تسجيل الدخول مرة تاني.';

  @override
  String get serverError => 'حصل مشكلة في السيرفر، جرب كمان شوية.';

  @override
  String get invalidDataError => 'البيانات اللي راجعة من السيرفر مش مظبوطة.';

  @override
  String get unknownError => 'حصل خطأ غير متوقع، جرب تاني.';

  @override
  String get soundSystemAlert => 'تنبيه النظام الصوتي';

  @override
  String get retryAction => 'إعادة المحاولة';

  @override
  String get dismissAction => 'حسناً';

  @override
  String get onlineAudioTitle => 'التشغيل الصوتي أونلاين';

  @override
  String get onlineAudioRequiredMessage =>
      'عشان تسمع المزيكا أونلاين لازم يكون فيه إنترنت. اتأكد من الاتصال وجرب تاني يا بطل.';

  @override
  String get offlineNoInternetTitle => 'لا يوجد اتصال بالإنترنت';

  @override
  String get pasteAudioUrlTitle => 'تشغيل رابط صوتي مباشر';

  @override
  String get pasteAudioUrlHint =>
      'أدخل أو الصق رابط الصوت هنا (MP3, AAC, Stream...)';

  @override
  String get pasteFromClipboard => 'لصق من الحافظة';

  @override
  String get playUrlAction => 'تشغيل الرابط';

  @override
  String get latestOnlineSongs => 'أحدث الأغاني أونلاين';

  @override
  String get discoverNewMusic => 'اكتشف جديد الموسيقى العالمية والمحلية';

  @override
  String get onlineHighlights => 'أونلاين • مختارات';

  @override
  String get onlineFeaturedArtist => 'أونلاين • الفنان المميز';

  @override
  String get trendingTracksTitle => 'الأغاني الرائجة';

  @override
  String get allTrendingTracks => 'جميع الأغاني الرائجة';

  @override
  String get popularArtistsTitle => 'أبرز الفنانين';

  @override
  String get followersCount => 'متابع';

  @override
  String get listenAction => 'استماع';

  @override
  String get discoverAudioTracks => 'اكتشف المقاطع الصوتية';

  @override
  String get noTracksAvailable => 'لا توجد أغاني متاحة حالياً';

  @override
  String get noTracksHint => 'دور أو اختار نوع تاني من المزيكا أونلاين.';

  @override
  String get playTrackAction => 'تشغيل المقطع الصوتي';

  @override
  String get addToFavorites => 'إضافة إلى المفضلة';

  @override
  String get removeFromFavorites => 'إزالة من المفضلة';

  @override
  String addedToFavoritesMsg(String title) {
    return 'تمت إضافة \"$title\" للمفضلة';
  }

  @override
  String removedFromFavoritesMsg(String title) {
    return 'تمت إزالة \"$title\" من المفضلة';
  }

  @override
  String get unableToStreamAudio => 'تعذّر بث المقطع الصوتي حالياً.';

  @override
  String get shufflingMusicLibraryMsg =>
      'جاري تبديل وتشغيل المكتبة الموسيقية...';

  @override
  String get playbackHistory => 'سجل التشغيل';

  @override
  String get recentlyPlayedTracks => 'المقاطع المشغلة مؤخراً';

  @override
  String get yourFavorites => 'المفضلة الخاصة بك';

  @override
  String get scanCompleteTitle => 'اكتمل مسح الجهاز';

  @override
  String get scanningDeviceMediaTitle => 'جاري مسح وسائط الجهاز...';

  @override
  String get scanningDeviceMediaSubtitle =>
      'فهرسة ملفات FLAC، DSD، الصوتيات ومقاطع الفيديو محلياً';

  @override
  String get pureAcousticEngine => 'الصوت والفيديو المحلي';

  @override
  String get checkingUpdates => 'جاري التحقق من التحديثات...';

  @override
  String get checkForUpdates => 'التحقق من وجود تحديثات';

  @override
  String craftedWithPrecision(String year) {
    return 'صُمم بدقة لعشاق الصوتيات حول العالم.\n© $year Maxler Acoustic Audio.';
  }

  @override
  String shareAppMessage(String url) {
    return 'جرب تطبيق Maxler Player - مشغل الصوتيات الأوفلاين الفاخر: $url';
  }

  @override
  String updateUpToDate(String version) {
    return 'تطبيق Maxler Player إصدار v$version محدث لأحدث نسخة • أحدث محرك صوتي';
  }

  @override
  String playingTrackMsg(String title) {
    return 'جاري تشغيل \"$title\"';
  }

  @override
  String updatedAliasMsg(String alias) {
    return 'تم تحديث اسم المستخدم إلى \"$alias\"';
  }

  @override
  String get cameraPluginError =>
      'يرجى إعادة تشغيل التطبيق بالكامل لتفعيل إضافات الكاميرا والمعرض.';

  @override
  String cameraAccessFailed(String error) {
    return 'فشل الوصول إلى الكاميرا: $error';
  }

  @override
  String galleryAccessFailed(String error) {
    return 'فشل الوصول إلى المعرض: $error';
  }

  @override
  String get musicLabel => 'الموسيقى';

  @override
  String get videoLabel => 'الفيديو';

  @override
  String get freeSpaceLabel => 'المساحة الحرة';

  @override
  String get availableLabel => 'متاحة';

  @override
  String get highResDigitalBroadcast => 'بث رقمي عالي الدقة';

  @override
  String stationsCount(String count) {
    return '$count محطات';
  }

  @override
  String get availableStations => 'المحطات المتاحة';

  @override
  String signalPercentage(String percent) {
    return '$percent% إشارة';
  }

  @override
  String get liveBroadcast => 'بث حي مباشر';

  @override
  String get selectStation => 'اختر محطة';

  @override
  String stationFrequencyDesc(String frequency) {
    return '$frequency ميغاهرتز • القاهرة الكبرى';
  }

  @override
  String get digitalPrecisionTuning => 'توليف رقمي دقيق';

  @override
  String get filterByRegion => 'تصفية حسب الدولة والمنطقة:';

  @override
  String get topArtists => 'أبرز الفنانين';

  @override
  String get listenNow => 'استماع';

  @override
  String get nowPlayingHeader => 'جاري التشغيل الآن';

  @override
  String get playerSleepTimerLabel => 'مؤقت النوم';

  @override
  String playerPlaybackQueue(String count) {
    return 'قائمة التشغيل ($count)';
  }

  @override
  String get playerMute => 'كتم الصوت';

  @override
  String get playerUnmute => 'إلغاء كتم الصوت';

  @override
  String get playerPause => 'إيقاف مؤقت';

  @override
  String get playerShuffle => 'تشغيل عشوائي';

  @override
  String get playerPreviousTrack => 'المقطع السابق';

  @override
  String get playerNextTrack => 'المقطع التالي';

  @override
  String get playerRepeat => 'تكرار المقطع';

  @override
  String get urlPastedSuccess => 'تم لصق الرابط بنجاح';

  @override
  String get soundcloudPageUrlNotice =>
      'رابط ساوند كلاود هذا هو رابط صفحة ويب وليس ملف صوتي مباشر.';

  @override
  String get directStreamAdvice =>
      'لتشغيل الصوت مباشرة في التطبيق استخدم رابط مباشر (Direct MP3/Stream) أو ابحث عن اسم الأغنية في شريط البحث.';

  @override
  String get externalDirectStream => 'بث مباشر من رابط خارجي';

  @override
  String get externalStreamLabel => 'رابط خارجي (Direct Stream)';

  @override
  String get supportsDirectAudioLinks =>
      'يدعم تشغيل أحدث روابط الصوت المباشرة (MP3, AAC, SoundCloud, Streams)';

  @override
  String get trackNameOptionalHint => 'اسم المقطع الصوتي (اختياري)';

  @override
  String get quranRecitationsAndListening => 'تلاوات القرآن الكريم والاستماع';

  @override
  String get allTrendingSongs => 'جميع الأغاني الرائجة';

  @override
  String get noTrendingSongsAvailable => 'لا توجد أغاني قائمة حالياً';

  @override
  String deletePlaylistConfirm(String title) {
    return 'هل أنت متأكد من حذف قائمة التشغيل \"$title\"؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String get deletePlaylist => 'حذف قائمة التشغيل';

  @override
  String deletedPlaylistMsg(String title) {
    return 'تم حذف قائمة التشغيل \"$title\"';
  }

  @override
  String playlistTracksHeader(String count) {
    return 'مقاطع القائمة ($count)';
  }

  @override
  String get addTracksToPlaylist => 'إضافة مقاطع صوتية للقائمة';

  @override
  String get searchTracksOrArtistsHint => 'ابحث عن الأغنية أو الفنان...';

  @override
  String get noAudioTracksFoundDevice =>
      'لا توجد مقاطع صوتية متوفرة على الجهاز';

  @override
  String get noTracksMatchQuery => 'لم يتم العثور على أغانٍ تطابق بحثك';

  @override
  String addedTrackToPlaylistMsg(String track, String playlist) {
    return 'تمت إضافة \"$track\" إلى $playlist';
  }

  @override
  String get added => 'تمت الإضافة';

  @override
  String get add => 'إضافة';

  @override
  String createdPlaylistAndAddedTracks(String name) {
    return 'تم إنشاء \"$name\" وإضافة المقاطع بنجاح';
  }

  @override
  String failedToCreatePlaylist(String error) {
    return 'فشل إنشاء قائمة التشغيل: $error';
  }

  @override
  String failedToAddToPlaylist(String error) {
    return 'فشل الإضافة إلى قائمة التشغيل: $error';
  }

  @override
  String selectedCount(String count) {
    return 'تم تحديد $count';
  }

  @override
  String get enterPlaylistNameHint => 'أدخل اسم قائمة التشغيل...';

  @override
  String get selectTracksToAddHeader => 'اختر الأغاني للإضافة للقائمة:';

  @override
  String get selectAll => 'تحديد الكل';

  @override
  String get deselectAll => 'إلغاء التحديد';

  @override
  String get searchDeviceTracksHint => 'ابحث في أغاني الجهاز...';

  @override
  String get noIndexedTracksDevice => 'لا توجد أغانٍ مفهرسة على الجهاز';

  @override
  String get noTracksMatchSearch => 'لا توجد نتائج تطابق البحث';

  @override
  String deleteVideoConfirm(String title) {
    return 'هل أنت متأكد من حذف \"$title\" من ذاكرة الجهاز؟ لا يمكن التراجع عن هذا الإجراء.';
  }

  @override
  String couldNotShareVideo(String error) {
    return 'تعذر مشاركة الفيديو: $error';
  }

  @override
  String get timerOff => 'إيقاف';

  @override
  String get timer15Min => '15 دقيقة';

  @override
  String get timer30Min => '30 دقيقة';

  @override
  String get timer45Min => '45 دقيقة';

  @override
  String get timer60Min => '60 دقيقة';

  @override
  String get timerEndOfTrack => 'نهاية المقطع الحالي';

  @override
  String get noCustomPlaylistsYet => 'لا توجد قوائم تشغيل مخصصة بعد';

  @override
  String get craftPersonalizedSets =>
      'قم بتصميم مجموعاتك الصوتية المخصصة وقم بتنظيم مكتبة الموسيقى غير المتصلة بالإنترنت.';

  @override
  String get createFirstPlaylist => 'أنشئ قائمة التشغيل الأولى الخاصة بك';

  @override
  String get selectCoverSource => 'اختر مصدر الغلاف';

  @override
  String get takeAPhoto => 'التقاط صورة';

  @override
  String get captureNewCoverWithCamera => 'التقاط غلاف جديد باستخدام الكاميرا';

  @override
  String get chooseFromGallery => 'اختر من المعرض';

  @override
  String get selectImageFromStorage => 'اختر صورة من ذاكرة الجهاز';

  @override
  String get tuneCustomFrequency => 'ضبط تردد مخصص';

  @override
  String frequencyMhz(String freq) {
    return 'التردد: $freq ميجاهرتز';
  }

  @override
  String get stationName => 'اسم المحطة';

  @override
  String get saveAndTune => 'حفظ وضبط المحطة';

  @override
  String get loadingCaps => 'جاري التحميل...';

  @override
  String get nowPlayingStatus => 'قيد التشغيل';

  @override
  String get connectingStatus => 'جاري الاتصال...';

  @override
  String get selectedStatus => 'مختار';

  @override
  String get streamUnavailable => 'البث غير متاح';

  @override
  String get radioCategoryReligious => 'ديني';

  @override
  String get radioCategoryNews => 'أخبار';

  @override
  String get radioCategoryCulture => 'ثقافة';

  @override
  String get radioCategorySports => 'رياضة';

  @override
  String get radioCategoryMusic => 'موسيقى';

  @override
  String get radioCategoryEntertainment => 'ترفيه';

  @override
  String get radioCategoryGeneral => 'عام';

  @override
  String get streamUnavailableForStation => 'البث غير متاح لهذه المحطة.';

  @override
  String get unableToPlayStationTryAgain =>
      'تعذّر تشغيل المحطة. حاول مرة أخرى.';

  @override
  String get customFmStation => 'محطة إف إم مخصصة';

  @override
  String get fmTunerTitle => 'موالف إف إم';

  @override
  String get radioPresetsLabel => 'المحطات المجهزة:';

  @override
  String get eachStepIncrement => 'كل خطوة تمثل زيادة 0.1 ميجاهرتز';

  @override
  String get editCustomStation => 'تعديل المحطة المخصصة';

  @override
  String get updateStation => 'تحديث المحطة';

  @override
  String updatedStationMsg(String name) {
    return 'تم تحديث المحطة $name';
  }

  @override
  String tunedToStation(String name, String freq) {
    return 'تم الضبط على $name ($freq ميجاهرتز)';
  }

  @override
  String get defaultQuranTrackTitle => 'سورة الأنبياء (الآية 18)';

  @override
  String get defaultQuranTrackArtist => 'الشيخ عبد الباسط عبد الصمد';

  @override
  String get defaultQuranTrackAlbum => 'تلاوات القرآن الكريم';
}
