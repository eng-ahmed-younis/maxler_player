// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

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
  String get offlineSanctuary => 'ملاذ بدون إنترنت';

  @override
  String get welcomeToMaxler => 'مرحباً بك في ماكسلر';

  @override
  String get welcomeSubtitle =>
      'مركز الوسائط المحلي • ١٠٠٪ بدون إنترنت، تشغيل عالي الدقة وخالي من التتبع مصمم لنقاء صوتي تام.';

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
  String get noTracksStoredYet => 'لا توجد مقاطع مخزنة بعد؟';

  @override
  String get acousticTestDesc =>
      'قم بإنشاء ملفات اختبار الترددات الصوتية لفحص عتاد الصوت أو مخرج DAC الآن.';

  @override
  String get runNoiseTest => 'تشغيل اختبار 1kHz والضوضاء الوردية';

  @override
  String get playerReady => 'المشغل جاهز';

  @override
  String get selectTrackOrScan => 'اختر مقطعاً أو قم بمسح التخزين';

  @override
  String get selectTrack => 'تحديد مقطع';

  @override
  String get searchTracksHint =>
      'البحث في الأغاني، الفنانين، الألبومات، FLAC...';

  @override
  String get filterAllFiles => 'جميع الملفات';

  @override
  String get filterAudioFlac => 'صوتيات / FLAC';

  @override
  String get filterVideos => 'الفيديوهات';

  @override
  String get filterFolders => 'المجلدات';

  @override
  String get nowPlayingTitle => 'جاري التشغيل الآن';

  @override
  String playingFrom(String source) {
    return 'يتم التشغيل من $source';
  }

  @override
  String get losslessBadge => 'بدون فقدان';

  @override
  String get eqPreset => 'معادل Bass+';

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
  String get hiResLossless => 'صوتيات فائقة الدقة';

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
}
