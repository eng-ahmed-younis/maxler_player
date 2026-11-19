import 'package:flutter/material.dart';

enum RadioStationCategory {
  religious,
  news,
  culture,
  sports,
  music,
  entertainment,
  general;

  IconData get icon {
    switch (this) {
      case RadioStationCategory.religious:
        return Icons.mosque_rounded;
      case RadioStationCategory.news:
        return Icons.newspaper_rounded;
      case RadioStationCategory.culture:
        return Icons.theater_comedy_rounded;
      case RadioStationCategory.sports:
        return Icons.sports_soccer_rounded;
      case RadioStationCategory.music:
        return Icons.music_note_rounded;
      case RadioStationCategory.entertainment:
        return Icons.celebration_rounded;
      case RadioStationCategory.general:
        return Icons.radio_rounded;
    }
  }
}
