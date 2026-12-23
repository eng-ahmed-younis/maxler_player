import 'package:flutter/material.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/ui_models/radio/radio_station.dart';
import 'package:maxler_player/core/ui_models/radio/radio_station_category.dart';

abstract final class FmRadioPresets {
  static final Map<String, Uri> _streamUrls = {
    'quran_radio': Uri.parse('https://stream.radiojar.com/8s5u8sp448uvh'),
    'mix_fm': Uri.parse('https://stream-29.zeno.fm/na3vpvn10qruv'),
    'radio_hits': Uri.parse('https://radiohits882.radioca.st/;'),
    'radio_masr': Uri.parse('https://live.radiomasr.net/RADIOMASR'),
    'middle_east': Uri.parse('https://live.radiomasr.net/RADIOMASR'),
    'radio_9090': Uri.parse('https://9090streaming.mobtada.com/9090FMEGYPT'),
    'culture': Uri.parse('https://megafm927.radioca.st/stream'),
    'nrj': Uri.parse('https://nrjstreaming.ahmed-melege.com/nrjegypt'),
    'mega_fm': Uri.parse('https://megafm927.radioca.st/stream'),
    'on_sport': Uri.parse('https://carina.streamerr.co:2020/stream/OnSportFM'),
    'shaaby_fm': Uri.parse('https://radio95.radioca.st/;'),
    'radio_cairo': Uri.parse('https://radiohits882.radioca.st/;'),
    'music_programme': Uri.parse('https://audio.nrpstream.com/listen/nogoumfm/radio.mp3'),
    'nogoum_fm': Uri.parse('https://audio.nrpstream.com/listen/nogoumfm/radio.mp3'),
    'greater_cairo': Uri.parse('https://live.radiomasr.net/RADIOMASR'),
    'nile_fm': Uri.parse('https://audio.nrpstream.com/listen/nile_fm/radio.mp3'),
    'nagham_fm': Uri.parse('https://ahmsamir.radioca.st/stream'),
    'aghani': Uri.parse('https://radiohits882.radioca.st/;'),
    'voice_of_arabs': Uri.parse('https://live.radiomasr.net/RADIOMASR'),
    'general_programme': Uri.parse('https://live.radiomasr.net/RADIOMASR'),
    'youth_sports': Uri.parse('https://carina.streamerr.co:2020/stream/OnSportFM'),
  };

  static List<RadioStation> getCairoStations(AppLocalizations l10n) => [
        _station('quran_radio', l10n.stationQuran, 98200,
            RadioStationCategory.religious, Icons.mosque_rounded),
        _station('mix_fm', l10n.stationMixFm, 87800,
            RadioStationCategory.music, Icons.graphic_eq_rounded),
        _station('radio_hits', l10n.stationRadioHits, 88200,
            RadioStationCategory.music, Icons.queue_music_rounded),
        _station('radio_masr', l10n.stationRadioMasr, 88700,
            RadioStationCategory.news, Icons.newspaper_rounded),
        _station('middle_east', l10n.stationMiddleEast, 89500,
            RadioStationCategory.culture, Icons.public_rounded),
        _station('radio_9090', l10n.stationRadio9090, 90900,
            RadioStationCategory.entertainment, Icons.podcasts_rounded),
        _station('culture', l10n.stationCulture, 91500,
            RadioStationCategory.culture, Icons.theater_comedy_rounded),
        _station('nrj', l10n.stationNrj, 92100,
            RadioStationCategory.music, Icons.bolt_rounded),
        _station('mega_fm', l10n.stationMegaFm, 92700,
            RadioStationCategory.music, Icons.speaker_rounded),
        _station('on_sport', l10n.stationOnSport, 93700,
            RadioStationCategory.sports, Icons.sports_soccer_rounded),
        _station('shaaby_fm', l10n.stationShaabyFm, 95000,
            RadioStationCategory.music, Icons.audiotrack_rounded),
        _station('radio_cairo', l10n.stationRadioCairo, 95400,
            RadioStationCategory.general, Icons.location_city_rounded),
        _station('music_programme', l10n.stationMusicProg, 98800,
            RadioStationCategory.music, Icons.library_music_rounded),
        _station('nogoum_fm', l10n.stationNogoumFm, 100600,
            RadioStationCategory.entertainment, Icons.star_rounded),
        _station('greater_cairo', l10n.stationGreaterCairo, 102200,
            RadioStationCategory.news, Icons.location_city_rounded),
        _station('nile_fm', l10n.stationNileFm, 104200,
            RadioStationCategory.music, Icons.waves_rounded),
        _station('nagham_fm', l10n.stationNaghamFm, 105300,
            RadioStationCategory.music, Icons.tune_rounded),
        _station('aghani', l10n.stationAghani, 105800,
            RadioStationCategory.music, Icons.mic_external_on_rounded),
        _station('voice_of_arabs', l10n.stationVoiceOfArabs, 106300,
            RadioStationCategory.culture,Icons.record_voice_over_rounded),
        _station('general_programme', l10n.stationGeneralProg, 107400,
            RadioStationCategory.general, Icons.radio_rounded),
        _station('youth_sports', l10n.stationYouthSports, 108000,
            RadioStationCategory.sports, Icons.fitness_center_rounded),
      ];

  static Uri resolveStreamUrlForFrequency(int frequencyKhz) {
    final mhz = frequencyKhz / 1000;
    if (mhz < 88.5) {
      return _streamUrls['mix_fm']!;
    } else if (mhz < 90.0) {
      return _streamUrls['radio_hits']!;
    } else if (mhz < 92.0) {
      return _streamUrls['radio_9090']!;
    } else if (mhz < 94.0) {
      return _streamUrls['nrj']!;
    } else if (mhz < 97.0) {
      return _streamUrls['shaaby_fm']!;
    } else if (mhz < 100.0) {
      return _streamUrls['quran_radio']!;
    } else if (mhz < 102.0) {
      return _streamUrls['nogoum_fm']!;
    } else if (mhz < 105.0) {
      return _streamUrls['nile_fm']!;
    } else if (mhz < 107.0) {
      return _streamUrls['nagham_fm']!;
    } else {
      return _streamUrls['radio_masr']!;
    }
  }

  static RadioStation _station(
    String id,
    String name,
    int frequencyKhz,
    RadioStationCategory category,
    IconData icon,
  ) =>
      RadioStation(
        id: id,
        name: name,
        frequencyKhz: frequencyKhz,
        category: category,
        icon: icon,
        // ضمان توفر رابط بث لكل المحطات (مع استخدام رابط احتياطي في حال لم يكن معرفاً)
        streamUrl: _streamUrls[id] ?? _streamUrls['radio_hits'],
      );
}
