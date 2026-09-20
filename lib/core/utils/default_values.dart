import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/constants/sort/video_sort_order.dart';
import 'package:maxler_player/core/constants/sort/video_sort_type.dart';

abstract final class DefaultValues {
  static const String string = '';
  static const bool boolean = false;
  static const int integer = 0;
  static const double doubleValue = 0.0;

  static const AudioSortType defaultAudioSortType = AudioSortType.dateAdded;
  static const AudioSortOrder defaultAudioSortOrder = AudioSortOrder.descending;
  static const VideoSortType defaultVideoSortType = VideoSortType.dateAdded;
  static const VideoSortOrder defaultVideoSortOrder = VideoSortOrder.descending;
}
