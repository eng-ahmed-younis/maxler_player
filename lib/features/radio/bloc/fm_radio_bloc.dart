import 'dart:async';
import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:maxler_player/core/constants/more/fm_radio_presets.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/service/audio/impl/audio_player_handler.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/ui_models/radio/radio_playback_status.dart';
import 'package:maxler_player/core/ui_models/radio/radio_station.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_event.dart';

import 'fm_radio_state.dart';

@lazySingleton
class FmRadioBloc extends Bloc<FmRadioEvent, FmRadioState> {
  final StorageService _storageService;
  final _player = AudioPlayer();
  int _playRequestId = 0;
  double _previousVolume = 1.0;

  FmRadioBloc(this._storageService) : super(const FmRadioState()) {
    on<FetchStations>(_fetchStations);
    on<ChangeEffect>(_changeEffect);
    on<RadioStationPressed>(_onRadioStationPressed);
    on<ToggleMute>(_onToggleMute);
    on<SetVolume>(_onSetVolume);
    on<NextStation>(_onNextStation);
    on<PreviousStation>(_onPreviousStation);
    on<AddCustomStation>(_onAddCustomStation);
    on<EditCustomStation>(_onEditCustomStation);

    _setupNotificationCallbacks();
  }

  void _setupNotificationCallbacks() {
    try {
      if (serviceLocator.isRegistered<AudioPlayerHandler>()) {
        final handler = serviceLocator<AudioPlayerHandler>();
        final oldNext = handler.onSkipToNext;
        final oldPrev = handler.onSkipToPrevious;

        handler.onSkipToNext = () async {
          if (handler.activeMode == ActiveMediaMode.radio) {
            add(const NextStation());
          } else if (oldNext != null) {
            await oldNext();
          }
        };

        handler.onSkipToPrevious = () async {
          if (handler.activeMode == ActiveMediaMode.radio) {
            add(const PreviousStation());
          } else if (oldPrev != null) {
            await oldPrev();
          }
        };
      }
    } catch (_) {}
  }

  Future<void> _onAddCustomStation(
    AddCustomStation event,
    Emitter<FmRadioState> emit,
  ) async {
    final currentStations = List<RadioStation>.from(state.stations ?? []);

    final newStation = RadioStation(
      id: 'custom_${event.frequencyKhz}_${DateTime.now().millisecondsSinceEpoch}',
      name: event.name,
      frequencyKhz: event.frequencyKhz,
      streamUrl: FmRadioPresets.resolveStreamUrlForFrequency(event.frequencyKhz),
      icon: Icons.radio_rounded,
    );

    final updated = [newStation, ...currentStations];
    emit(state.copyWith(stations: updated));

    add(RadioStationPressed(newStation.id));

    try {
      final customStations = updated.where((s) => s.id.startsWith('custom_')).toList();
      final encoded = jsonEncode(customStations.map((s) => s.toJson()).toList());
      await _storageService.setString(LocalStorageKeys.customRadioStationsKey, encoded);
    } catch (_) {}
  }

  Future<void> _onEditCustomStation(
    EditCustomStation event,
    Emitter<FmRadioState> emit,
  ) async {
    final currentStations = List<RadioStation>.from(state.stations ?? []);
    final index = currentStations.indexWhere((s) => s.id == event.stationId);
    if (index != -1) {
      final oldStation = currentStations[index];
      final updatedStation = RadioStation(
        id: oldStation.id,
        name: event.newName,
        frequencyKhz: event.newFrequencyKhz,
        streamUrl: FmRadioPresets.resolveStreamUrlForFrequency(event.newFrequencyKhz),
        icon: oldStation.icon,
      );
      currentStations[index] = updatedStation;
      emit(state.copyWith(
        stations: currentStations,
        effectId: DateTime.now().millisecondsSinceEpoch,
      ));

      // Instantly tune & broadcast audio with the updated station details
      await _playStationDirectly(updatedStation, emit);

      try {
        final customStations = currentStations.where((s) => s.id.startsWith('custom_')).toList();
        final encoded = jsonEncode(customStations.map((s) => s.toJson()).toList());
        await _storageService.setString(LocalStorageKeys.customRadioStationsKey, encoded);
      } catch (_) {}
    }
  }

  Future<void> _playStationDirectly(
    RadioStation station,
    Emitter<FmRadioState> emit,
  ) async {
    final streamUrl = station.streamUrl;

    if (streamUrl == null) {
      emit(state.copyWith(playbackError: 'stream_unavailable'));
      return;
    }

    final requestId = ++_playRequestId;
    bool isCurrent() => !emit.isDone && requestId == _playRequestId;

    emit(state.copyWith(
      selectedStationId: station.id,
      playbackStatus: RadioPlaybackStatus.connecting,
      playbackError: null,
    ));

    try {
      await _player.stop();
      if (!isCurrent()) return;

      await _player.setUrl(streamUrl.toString());
      if (!isCurrent()) return;

      // Apply active volume
      await _player.setVolume(state.volume);

      // Start audio playback
      _player.play();

      try {
        if (serviceLocator.isRegistered<AudioPlayerHandler>()) {
          final handler = serviceLocator<AudioPlayerHandler>();
          await handler.attachRadioPlayer(station: station, radioPlayer: _player);
        }
      } catch (_) {}

      if (!isCurrent()) return;
      emit(state.copyWith(
        playbackStatus: RadioPlaybackStatus.playing,
        playbackError: null,
      ));
    } catch (_) {
      if (!isCurrent()) return;

      emit(state.copyWith(
        playbackStatus: RadioPlaybackStatus.failure,
        playbackError: 'unable_to_play_station',
      ));
    }
  }

  Future<void> _fetchStations(FetchStations event, Emitter<FmRadioState> emit) async {
    List<RadioStation> customStations = [];
    try {
      final jsonString = await _storageService.getString(LocalStorageKeys.customRadioStationsKey);
      if (jsonString != null && jsonString.isNotEmpty) {
        final List decoded = jsonDecode(jsonString);
        customStations = decoded.map((e) => RadioStation.fromJson(e as Map<String, dynamic>)).toList();
      }
    } catch (_) {}

    final combined = [...customStations, ...event.radioStations];
    emit(
      state.copyWith(
        stations: combined,
        effectId: DateTime.now().millisecondsSinceEpoch,
      ),
    );
  }

  void _changeEffect(ChangeEffect event, Emitter<FmRadioState> emit) {
    emit(
      state.copyWith(
        effectId: event.effectId,
      ),
    );
  }

  Future<void> _onToggleMute(
    ToggleMute event,
    Emitter<FmRadioState> emit,
  ) async {
    if (state.isMuted) {
      await _player.setVolume(_previousVolume);
      emit(state.copyWith(isMuted: false, volume: _previousVolume));
    } else {
      _previousVolume = _player.volume > 0 ? _player.volume : 1.0;
      await _player.setVolume(0.0);
      emit(state.copyWith(isMuted: true, volume: 0.0));
    }
  }

  Future<void> _onSetVolume(
    SetVolume event,
    Emitter<FmRadioState> emit,
  ) async {
    await _player.setVolume(event.volume);
    _previousVolume = event.volume > 0 ? event.volume : _previousVolume;
    emit(state.copyWith(
      volume: event.volume,
      isMuted: event.volume == 0.0,
    ));
  }

  Future<void> _onNextStation(
    NextStation event,
    Emitter<FmRadioState> emit,
  ) async {
    final stations = state.stations;
    if (stations == null || stations.isEmpty) return;

    final currentIndex = state.selectedStationId == null
        ? -1
        : stations.indexWhere((s) => s.id == state.selectedStationId);

    final nextIndex = (currentIndex + 1) % stations.length;
    add(RadioStationPressed(stations[nextIndex].id));
  }

  Future<void> _onPreviousStation(
    PreviousStation event,
    Emitter<FmRadioState> emit,
  ) async {
    final stations = state.stations;
    if (stations == null || stations.isEmpty) return;

    final currentIndex = state.selectedStationId == null
        ? 0
        : stations.indexWhere((s) => s.id == state.selectedStationId);

    final prevIndex = (currentIndex - 1 + stations.length) % stations.length;
    add(RadioStationPressed(stations[prevIndex].id));
  }

  Future<void> _onRadioStationPressed(
    RadioStationPressed event,
    Emitter<FmRadioState> emit,
  ) async {
    // 1. لو الضغطة على المحطة الحالية، نقوم بتبديل التشغيل/الإيقاف المؤقت
    if (state.selectedStationId == event.stationId) {
      if (_player.playing) {
        await _player.pause();
        emit(state.copyWith(
          playbackStatus: RadioPlaybackStatus.paused,
        ));
      } else if (state.playbackStatus == RadioPlaybackStatus.paused) {
        emit(state.copyWith(
          playbackStatus: RadioPlaybackStatus.playing,
        ));
        _player.play();
      }
      return;
    }

    // 2. البحث عن المحطة المطلوبة
    RadioStation? station;
    for (final item in state.stations ?? const <RadioStation>[]) {
      if (item.id == event.stationId) {
        station = item;
        break;
      }
    }

    final streamUrl = station?.streamUrl;

    if (station == null || streamUrl == null) {
      emit(state.copyWith(playbackError: 'stream_unavailable'));
      return;
    }

    final requestId = ++_playRequestId;
    bool isCurrent() => !emit.isDone && requestId == _playRequestId;

    emit(state.copyWith(
      selectedStationId: station.id,
      playbackStatus: RadioPlaybackStatus.connecting,
      playbackError: null,
    ));

    try {
      await _player.stop();
      if (!isCurrent()) return;

      await _player.setUrl(streamUrl.toString());
      if (!isCurrent()) return;

      // تطبيق مستوى الصوت الحالي
      await _player.setVolume(state.volume);

      // البدء بالتشغيل
      _player.play();

      try {
        if (serviceLocator.isRegistered<AudioPlayerHandler>()) {
          final handler = serviceLocator<AudioPlayerHandler>();
          await handler.attachRadioPlayer(station: station, radioPlayer: _player);
        }
      } catch (_) {}

      if (!isCurrent()) return;
      emit(state.copyWith(
        playbackStatus: RadioPlaybackStatus.playing,
        playbackError: null,
      ));
    } catch (_) {
      if (!isCurrent()) return;

      emit(state.copyWith(
        playbackStatus: RadioPlaybackStatus.failure,
        playbackError: 'unable_to_play',
      ));
    }
  }

  @override
  Future<void> close() async {
    _playRequestId++;

    final blocClose = super.close();
    try {
      await _player.dispose();
    } finally {
      await blocClose;
    }
  }
}
