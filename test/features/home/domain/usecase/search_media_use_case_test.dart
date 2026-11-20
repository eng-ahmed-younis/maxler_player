/// Step 1: Understand What We Are Testing
/// In a clean architecture Flutter app, we test business logic components separately from the UI:
/// - Use Cases: Handle specific business actions (like searching media).
/// - BLoCs / Cubits: Handle screen state changes and user interactions.
///
/// We follow the AAA (Arrange, Act, Assert) pattern and BDD (Behavior-Driven Development)
/// naming convention (`given... when... then...`) in every test.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:maxler_player/features/home/domain/usecase/search_media_use_case.dart';

import '../../../../helpers/mocks.dart';
import '../../../../helpers/fake_media_data.dart';

void main() {
  late MockHomeRepository mockHomeRepository;
  late SearchMediaUseCase searchMediaUseCase;

  setUp(() {
    mockHomeRepository = MockHomeRepository();
    searchMediaUseCase = SearchMediaUseCase(mockHomeRepository);
  });

  group('SearchMediaUseCase', () {
    test('given search query when execute is called then returns audio result match search query', () async {
      // 1. ARRANGE (prepare data and mocks to perform test)
      const specificQuery = 'Song A';

      // Directly specify the exact string you expect
      when(() => mockHomeRepository.searchAudio(specificQuery))
          .thenAnswer((_) async => [FakeMediaData.mockAudioTracks.first]);

      // 2. ACT
      final result = await searchMediaUseCase.searchAudioOnly(specificQuery);


      // 3. ASSERT
      expect(result.length, equals(1));
      expect(result.first.title, equals('Song A'));
      verify(() => mockHomeRepository.searchAudio(specificQuery)).called(1);


    });

    test('given query when searchAudioOnly is called then returns matching audio tracks', () async {
      // 1. ARRANGE
      const query = 'song';
      final mockAudioTracks = FakeMediaData.mockAudioTracks;

      when(() => mockHomeRepository.searchAudio(query))
          .thenAnswer((_) async => mockAudioTracks);

      // 2. ACT
      final result = await searchMediaUseCase.searchAudioOnly(query);

      // 3. ASSERT
      expect(result, equals(mockAudioTracks));
      verify(() => mockHomeRepository.searchAudio(query)).called(1);
    });
  });
}
