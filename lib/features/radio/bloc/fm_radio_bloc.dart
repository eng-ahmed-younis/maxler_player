import 'package:bloc/bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:just_audio/just_audio.dart';
import 'package:maxler_player/core/ui_models/radio/radio_playback_status.dart';
import 'package:maxler_player/core/ui_models/radio/radio_station.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_event.dart';

import 'fm_radio_state.dart';

@injectable
class FmRadioBloc extends Bloc<FmRadioEvent, FmRadioState> {
  final _player = AudioPlayer();
  int _playRequestId = 0;
  double _previousVolume = 1.0;

  FmRadioBloc() : super(const FmRadioState()) {
    on<FetchStations>(_fetchStations);
    on<ChangeEffect>(_changeEffect);
    on<RadioStationPressed>(_onRadioStationPressed);
    on<ToggleMute>(_onToggleMute);
    on<SetVolume>(_onSetVolume);
    on<NextStation>(_onNextStation);
    on<PreviousStation>(_onPreviousStation);
  }

  void _fetchStations(FetchStations event, Emitter<FmRadioState> emit) {
    emit(
      state.copyWith(
        stations: event.radioStations,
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
      emit(state.copyWith(playbackError: 'البث غير متاح لهذه المحطة'));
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

      if (!isCurrent()) return;
      emit(state.copyWith(
        playbackStatus: RadioPlaybackStatus.playing,
        playbackError: null,
      ));
    } catch (_) {
      if (!isCurrent()) return;

      emit(state.copyWith(
        playbackStatus: RadioPlaybackStatus.failure,
        playbackError: 'تعذّر تشغيل المحطة. حاول مرة تانية.',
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
