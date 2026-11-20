/// Step 1: Understand What We Are Testing
/// In a clean architecture Flutter app, we test business logic components separately from the UI:
/// - Use Cases: Handle specific business actions (like recording song playback history).
/// - BLoCs / Cubits: Handle screen state changes and user interactions.
///
/// We follow the AAA (Arrange, Act, Assert) pattern and BDD (Behavior-Driven Development)
/// naming convention (`given... when... then...`) in every test.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:maxler_player/core/database/usecase/record_play_use_case.dart';
import '../../../helpers/mocks.dart';

void main() {
  late MockDatabaseRepository mockDatabaseRepository;
  late RecordPlayUseCase recordPlayUseCase;

  setUp(() {
    mockDatabaseRepository = MockDatabaseRepository();
    recordPlayUseCase = RecordPlayUseCase(mockDatabaseRepository);
  });

  group('RecordPlayUseCase', () {
    test(
      'given valid songId when execute is called then delegates to DatabaseRepository',
      () async {
        // 1. ARRANGE
        const songId = '1';
        when(() => mockDatabaseRepository.recordPlay(songId: songId))
            .thenAnswer((_) async {});

        // 2. ACT
        await recordPlayUseCase.execute(songId: songId);

        // 3. ASSERT
        verify(() => mockDatabaseRepository.recordPlay(songId: songId)).called(1);
      },
    );
  });
}
