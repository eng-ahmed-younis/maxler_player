import 'package:mocktail/mocktail.dart';
import 'package:maxler_player/core/database/api/database_repository.dart';
import 'package:maxler_player/core/database/usecase/record_play_use_case.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/features/home/domain/repository/home_repository.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';

/// Shared mock repository and services for unit tests across test files.
class MockHomeRepository extends Mock implements HomeRepository {}

class MockDatabaseRepository extends Mock implements DatabaseRepository {}

class MockGetAudioTracksUseCase extends Mock implements GetAudioTracksUseCase {}

class MockAudioPlayerService extends Mock implements AudioPlayerService {}

class MockRecordPlayUseCase extends Mock implements RecordPlayUseCase {}
