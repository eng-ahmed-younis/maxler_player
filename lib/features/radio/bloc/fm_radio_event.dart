import 'package:maxler_player/core/ui_models/radio/radio_station.dart';

sealed class FmRadioEvent {
  const FmRadioEvent();

  const factory FmRadioEvent.fetchStations({
    required List<RadioStation> radioStations,
  }) = FetchStations;

  const factory FmRadioEvent.changeEffect({
    required int effectId,
  }) = ChangeEffect;

  const factory FmRadioEvent.radioStationPressed(
    String stationId,
  ) = RadioStationPressed;

  const factory FmRadioEvent.toggleMute() = ToggleMute;

  const factory FmRadioEvent.setVolume(
    double volume,
  ) = SetVolume;

  const factory FmRadioEvent.nextStation() = NextStation;

  const factory FmRadioEvent.previousStation() = PreviousStation;

  const factory FmRadioEvent.addCustomStation({
    required String name,
    required int frequencyKhz,
  }) = AddCustomStation;

  const factory FmRadioEvent.editCustomStation({
    required String stationId,
    required String newName,
    required int newFrequencyKhz,
  }) = EditCustomStation;
}

class FetchStations extends FmRadioEvent {
  final List<RadioStation> radioStations;

  const FetchStations({required this.radioStations});
}

class ChangeEffect extends FmRadioEvent {
  final int effectId;
  const ChangeEffect({required this.effectId});
}

class RadioStationPressed extends FmRadioEvent {
  final String stationId;
  const RadioStationPressed(this.stationId);
}

class ToggleMute extends FmRadioEvent {
  const ToggleMute();
}

class SetVolume extends FmRadioEvent {
  final double volume;
  const SetVolume(this.volume);
}

class NextStation extends FmRadioEvent {
  const NextStation();
}

class PreviousStation extends FmRadioEvent {
  const PreviousStation();
}

class AddCustomStation extends FmRadioEvent {
  final String name;
  final int frequencyKhz;

  const AddCustomStation({required this.name, required this.frequencyKhz});
}

class EditCustomStation extends FmRadioEvent {
  final String stationId;
  final String newName;
  final int newFrequencyKhz;

  const EditCustomStation({
    required this.stationId,
    required this.newName,
    required this.newFrequencyKhz,
  });
}
