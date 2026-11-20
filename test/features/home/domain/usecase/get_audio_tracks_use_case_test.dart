/// Step 1: Understand What We Are Testing
/// In a clean architecture Flutter app, we test business logic components separately from the UI:
/// - Use Cases: Handle specific business actions (like fetching audio tracks).
/// - BLoCs / Cubits: Handle screen state changes and user interactions.
///
/// We follow the AAA (Arrange, Act, Assert) pattern and BDD (Behavior-Driven Development)
/// naming convention (`given... when... then...`) in every test.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import '../../../../helpers/mocks.dart';
import '../../../../helpers/fake_media_data.dart';

void main() {
  // we need to inject dependencies [HomeRepository] into the use case
  late MockHomeRepository mockHomeRepository;
  late GetAudioTracksUseCase getAudioTracksUseCase;

  // setUp() runs before each test,
  // while tearDown() runs after each test. They help initialize and clean up test resources.
  setUp(() {
    mockHomeRepository = MockHomeRepository();
    getAudioTracksUseCase = GetAudioTracksUseCase(mockHomeRepository);
  });

  // group many of related tests
  group('GetAudioTracksUseCase', () {
    // Test following BDD naming convention: given [context] when [action] then [result]
    test('given valid sort parameters when execute is called then returns list of audio tracks', () async {
      // 1. ARRANGE
      final mockTracks = FakeMediaData.mockAudioTracks;

      // Define the behavior of a mock
      when(
        () => mockHomeRepository.getAudioTracks(
          sortType: AudioSortType.title,
          sortOrder: AudioSortOrder.ascending,
        ),
      ).thenAnswer((_) async => mockTracks);
      //	Provide a response when called

      // 2. ACT
      final result = await getAudioTracksUseCase.execute(
        sortType: AudioSortType.title,
        sortOrder: AudioSortOrder.ascending,
      );

      // 3. ASSERT
      expect(result, equals(mockTracks));

      // Check number of times a method was called
      verify(
        () => mockHomeRepository.getAudioTracks(
          sortType: AudioSortType.title,
          sortOrder: AudioSortOrder.ascending,
        ),
      ).called(1);
    });

    // Test following BDD naming convention: given [context] when [action] then [result]
    test('given existing artist when byArtist is called then returns filtered audio tracks', () async {
      // 1. ARRANGE
      final mockArtistTracks = [FakeMediaData.mockAudioTracks.first];

      when(() => mockHomeRepository.getAudioTracksByArtist('Target Artist'))
          .thenAnswer((_) async => mockArtistTracks);

      // 2. ACT
      final result = await getAudioTracksUseCase.byArtist('Target Artist');

      // 3. ASSERT
      expect(result, equals(mockArtistTracks));
      verify(() => mockHomeRepository.getAudioTracksByArtist('Target Artist'))
          .called(1);
    });
  }); //  end of group
}
