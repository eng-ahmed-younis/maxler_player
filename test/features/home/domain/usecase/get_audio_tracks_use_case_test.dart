/**
 * Step 1: Understand What We Are Testing
 * In a clean architecture Flutter app, we test business logic components separately from the UI:
 * - Use Cases: Handle specific business actions (like fetching audio tracks).
 * - BLoCs / Cubits: Handle screen state changes and user interactions.
 *
 * We follow the AAA (Arrange, Act, Assert) pattern in every test.
 */
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/features/home/domain/repository/home_repository.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';

class MockHomeRepository extends Mock implements HomeRepository {}

void main() {
  late MockHomeRepository mockHomeRepository;
  late GetAudioTracksUseCase getAudioTracksUseCase;

  // setUp() runs before each test,
  // while tearDown() runs after each test. They help initialize and clean up test resources.
  setUp(() {
    mockHomeRepository = MockHomeRepository();
    getAudioTracksUseCase = GetAudioTracksUseCase(mockHomeRepository);
  });

  group('GetAudioTracksUseCase', () {
    test(
        'execute returns list of audio tracks from repository with AAA pattern', () async {
      // 1. ARRANGE
      final List<LocalAudioTrack> mockTracks = [
        const LocalAudioTrack(
          id: 1,
          title: 'Song A',
          artist: 'Artist A',
          album: 'Album A',
          durationMs: 180000,
          path: '/path/song1.mp3',
          fileSize: 1024,
          fileFormat: 'mp3',
        ),
        const LocalAudioTrack(
          id: 2,
          title: 'Song B',
          artist: 'Artist B',
          album: 'Album B',
          durationMs: 200000,
          path: '/path/song2.mp3',
          fileSize:2048,
          fileFormat: 'mp3',
        )
      ];

      // Define the behavior of a mock
      when(() =>
          mockHomeRepository.getAudioTracks(
            sortType: AudioSortType.title,
            sortOrder: AudioSortOrder.ascending,
          )).thenAnswer((_) async => mockTracks);
      //	Provide a response when called

      // 2. ACT
      final result = await getAudioTracksUseCase.execute(
        sortType: AudioSortType.title,
        sortOrder: AudioSortOrder.ascending,
      );

      // 3. ASSERT
      expect(result, equals(mockTracks));

      // Check number of times a method was called
      verify(() =>
          mockHomeRepository.getAudioTracks(
            sortType: AudioSortType.title,
            sortOrder: AudioSortOrder.ascending,
          )).called(1);
    });

    test(
        'byArtist returns filtered audio tracks from repository with AAA pattern', () async {
      // 1. ARRANGE
      final List<LocalAudioTrack> mockArtistTracks = [
        const LocalAudioTrack(
          id: 2,
          title: 'Song B',
          artist: 'Target Artist',
          album: 'Album B',
          durationMs: 200000,
          path: '/path/song2.mp3',
          fileSize: 2048,
          fileFormat: 'mp3',
        ),
      ];

      when(() => mockHomeRepository.getAudioTracksByArtist('Target Artist'))
          .thenAnswer((_) async => mockArtistTracks);

      // 2. ACT
      final result = await getAudioTracksUseCase.byArtist('Target Artist');

      // 3. ASSERT
      expect(result, equals(mockArtistTracks));
      verify(() => mockHomeRepository.getAudioTracksByArtist('Target Artist'))
          .called(1);
    });
  });
}
