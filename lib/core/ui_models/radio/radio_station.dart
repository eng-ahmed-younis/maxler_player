import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:maxler_player/core/ui_models/radio/radio_station_category.dart';

/// موديل بيمثّل محطة راديو واحدة.
/// بيخزّن بيانات المحطة، لكن مش مسؤول عن تشغيل الصوت.
class RadioStation extends Equatable {
  const RadioStation({
    required this.id, // معرّف المحطة: لازم تبعته.
    required this.name, // اسم المحطة: لازم تبعته.
    required this.frequencyKhz, // التردد بالكيلوهرتز: لازم تبعته.
    this.category = RadioStationCategory.general, // تصنيف المحطة.
    this.streamUrl, // رابط البث: اختياري، ولو مبعتّوش هيكون null.
    this.icon, // أيقونة المحطة المخصصة (اختياري).
  });

  // معرّف فريد للمحطة، زي 'quran_radio'.
  final String id;

  // اسم المحطة اللي هيظهر للمستخدم، زي 'إذاعة القرآن الكريم'.
  final String name;

  // التردد مخزّن كرقم صحيح بالكيلوهرتز.
  final int frequencyKhz;

  // تصنيف المحطة (ديني، إخباري، ثقافي، رياضي، الخ).
  final RadioStationCategory category;

  // رابط البث على الإنترنت اللي بنبعته لمشغّل الصوت.
  final Uri? streamUrl;

  // أيقونة مخصصة للمحطة إذا وُجدت.
  final IconData? icon;

  // Getter بيحوّل التردد من kHz إلى MHz ويجهّزه للعرض كنص.
  String get frequencyLabel => (frequencyKhz / 1000).toStringAsFixed(1);

  /// ترجع الأيقونة المناسبة للمحطة: إما المحددة مسبقاً، أو حسب اسم/ID المحطة، أو حسب تصنيفها.
  IconData get resolvedIcon {
    if (icon != null) return icon!;

    final lowerId = id.toLowerCase();
    final lowerName = name.toLowerCase();

    if (lowerId.contains('quran') || lowerName.contains('القرآن')) {
      return Icons.mosque_rounded;
    }
    if (lowerId.contains('sport') || lowerName.contains('رياضة') || lowerName.contains('سبورت')) {
      return Icons.sports_soccer_rounded;
    }
    if (lowerId.contains('youth') || lowerName.contains('الشباب')) {
      return Icons.fitness_center_rounded;
    }
    if (lowerId.contains('culture') || lowerName.contains('الثقافي')) {
      return Icons.theater_comedy_rounded;
    }
    if (lowerId.contains('news') || lowerId == 'radio_masr' || lowerName.contains('راديو مصر')) {
      return Icons.newspaper_rounded;
    }
    if (lowerId == 'voice_of_arabs' || lowerName.contains('صوت العرب')) {
      return Icons.record_voice_over_rounded;
    }
    if (lowerId == 'middle_east' || lowerName.contains('الشرق الأوسط')) {
      return Icons.public_rounded;
    }
    if (lowerId == 'nogoum_fm' || lowerName.contains('نجوم')) {
      return Icons.star_rounded;
    }
    if (lowerId == 'nrj' || lowerName.contains('nrj')) {
      return Icons.bolt_rounded;
    }
    if (lowerId == 'nile_fm' || lowerName.contains('نايل')) {
      return Icons.waves_rounded;
    }
    if (lowerId == 'mix_fm' || lowerName.contains('ميكس')) {
      return Icons.graphic_eq_rounded;
    }
    if (lowerId == 'radio_hits' || lowerName.contains('هيتس')) {
      return Icons.queue_music_rounded;
    }
    if (lowerId == 'shaaby_fm' || lowerName.contains('شعبي')) {
      return Icons.audiotrack_rounded;
    }
    if (lowerId == 'music_programme' || lowerName.contains('الموسيقي')) {
      return Icons.library_music_rounded;
    }
    if (lowerId == 'aghani' || lowerName.contains('الأغاني')) {
      return Icons.mic_external_on_rounded;
    }
    if (lowerId == 'nagham_fm' || lowerName.contains('نغم')) {
      return Icons.tune_rounded;
    }
    if (lowerId == 'mega_fm' || lowerName.contains('ميجا')) {
      return Icons.speaker_rounded;
    }
    if (lowerId == 'radio_9090' || lowerName.contains('9090')) {
      return Icons.podcasts_rounded;
    }
    if (lowerId.contains('cairo') || lowerName.contains('القاهرة')) {
      return Icons.location_city_rounded;
    }

    return category.icon;
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'frequencyKhz': frequencyKhz,
      'streamUrl': streamUrl?.toString(),
    };
  }

  factory RadioStation.fromJson(Map<String, dynamic> json) {
    return RadioStation(
      id: json['id'] as String,
      name: json['name'] as String,
      frequencyKhz: json['frequencyKhz'] as int,
      streamUrl: json['streamUrl'] != null ? Uri.tryParse(json['streamUrl'] as String) : null,
      icon: Icons.radio_rounded,
    );
  }

  @override
  List<Object?> get props => [id, name, frequencyKhz, category, streamUrl, icon];
}
