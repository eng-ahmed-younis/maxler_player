import 'package:equatable/equatable.dart';

import '../../../core/ui_models/radio/radio_playback_status.dart';
import '../../../core/ui_models/radio/radio_station.dart';
import '../../../core/utils/default_values.dart';

const _undefined = Object();

final class FmRadioState extends Equatable {
  final List<RadioStation>? stations;
  final int effectId;
  final String? selectedStationId;
  final RadioPlaybackStatus playbackStatus;
  final String? playbackError;
  final double volume;
  final bool isMuted;

  const FmRadioState({
    this.stations,
    this.effectId = DefaultValues.integer,
    this.selectedStationId,
    this.playbackStatus = RadioPlaybackStatus.idle,
    this.playbackError,
    this.volume = 1.0,
    this.isMuted = false,
  });

  FmRadioState copyWith({
    List<RadioStation>? stations,
    int? effectId,
    Object? selectedStationId = _undefined,
    RadioPlaybackStatus? playbackStatus,
    Object? playbackError = _undefined,
    double? volume,
    bool? isMuted,
  }) {
    return FmRadioState(
      stations: stations ?? this.stations,
      effectId: effectId ?? this.effectId,
      selectedStationId: selectedStationId == _undefined
          ? this.selectedStationId
          : selectedStationId as String?,
      playbackStatus: playbackStatus ?? this.playbackStatus,
      playbackError: playbackError == _undefined
          ? this.playbackError
          : playbackError as String?,
      volume: volume ?? this.volume,
      isMuted: isMuted ?? this.isMuted,
    );
  }

  @override
  List<Object?> get props => [
        stations,
        effectId,
        selectedStationId,
        playbackStatus,
        playbackError,
        volume,
        isMuted,
      ];
}
