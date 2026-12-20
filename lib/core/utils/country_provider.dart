import 'dart:ui';
import 'package:maxler_player/core/constants/online_media/regional_music_config.dart';

abstract final class CountryProvider {
  static String get countryCode {
    final rawCode = PlatformDispatcher.instance.locale.countryCode;
    final normalized = RegionalMusicConfig.normalizeCountryCode(rawCode);
    return normalized.isNotEmpty ? normalized : 'US';
  }

  static String get languageCode {
    return PlatformDispatcher.instance.locale.languageCode;
  }
}
