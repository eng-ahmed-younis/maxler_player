/// Step 1: Understand What We Are Testing
/// In a clean architecture Flutter app, we test core feature BLoCs (like MusicBloc) separately from UI:
/// - MusicBloc: Manages loading, sorting, filtering, and playback state for music tracks.
///
/// We follow the AAA (Arrange, Act, Assert) pattern and BDD (Behavior-Driven Development) 
/// naming convention (`given... when... then...`) in every test.
library;

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_order.dart';
import 'package:maxler_player/core/constants/sort/audio_sort_type.dart';
import 'package:maxler_player/features/music/bloc/music_bloc.dart';
import 'package:maxler_player/features/music/bloc/music_state.dart';
import 'package:maxler_player/features/music/bloc/music_event.dart';

import '../../../helpers/mocks.dart';
import '../../../helpers/fake_media_data.dart';

void main() {
  // setUpAll() runs ONCE before all tests in this file.
  // Ideal for global test configuration like registering mocktail fallback values.
  setUpAll(() {
    // Required by Mocktail when using `any()` matchers with custom types/enums (like AudioSortType).
    // This registers a safe dummy fallback value so Dart's sound null-safety doesn't throw a StateError
    // when Mocktail evaluates matcher expressions behind the scenes.
    registerFallbackValue(AudioSortType.title);
    registerFallbackValue(AudioSortOrder.ascending);
  });

  late MockGetAudioTracksUseCase mockGetAudioTracksUseCase;
  late MockAudioPlayerService mockAudioPlayerService;
  late MockRecordPlayUseCase mockRecordPlayUseCase;

  // setUp() runs BEFORE EACH test in this file.
  // Ideal for resetting and instantiating fresh mocks to ensure test isolation.
  setUp(() {
    mockGetAudioTracksUseCase = MockGetAudioTracksUseCase();
    mockAudioPlayerService = MockAudioPlayerService();
    mockRecordPlayUseCase = MockRecordPlayUseCase();

    // Default stubbing for streams & properties accessed in MusicBloc constructor
    when(() => mockAudioPlayerService.volume).thenReturn(1.0);
    when(() => mockAudioPlayerService.playerStateStream)
        .thenAnswer((_) => const Stream.empty());
    when(() => mockAudioPlayerService.volumeStream)
        .thenAnswer((_) => const Stream.empty());
  });

  group('MusicBloc', () {
    blocTest<MusicBloc, MusicState>(
      'given audio tracks exist when LoadMusicEvent is added then emits loading and success states with tracks',
      build: () {
        // build: Tell the mock to return fake tracks when execute() is called.
        // Then create a real MusicBloc and pass the mock into it.
        when(() {
          return mockGetAudioTracksUseCase.execute(
            sortType: any(named: 'sortType'),
            sortOrder: any(named: 'sortOrder'),
          );
        }).thenAnswer((_) async => FakeMediaData.mockAudioTracks);

        return MusicBloc(
          mockGetAudioTracksUseCase,
          mockAudioPlayerService,
          mockRecordPlayUseCase,
        );
      },
      act: (bloc) => bloc.add(const LoadMusicEvent()),
      // Note: expect must include ALL states emitted by the BLoC in exact chronological order.
      // If the BLoC emits 2 states (e.g. loading then success), listing only 1 state will cause the test to fail.
      expect: () => [
        // State 1: Loading state
        const MusicState(volume: 1.0, status: MusicStatus.loading),
        // State 2: Success state with loaded tracks
        MusicState(
          volume: 1.0,
          status: MusicStatus.success,
          audioTracks: FakeMediaData.mockAudioTracks,
          filteredTracks: FakeMediaData.mockAudioTracks,
          audioCount: FakeMediaData.mockAudioTracks.length,
          activePlayingTrack: FakeMediaData.mockAudioTracks.first,
        ),
      ],
    );

    blocTest<MusicBloc, MusicState>(
      'given initial grid view state when ToggleGridViewEvent is added then toggles isGridView',
      build: () => MusicBloc(
        mockGetAudioTracksUseCase,
        mockAudioPlayerService,
        mockRecordPlayUseCase,
      ),
      act: (bloc) => bloc.add(const ToggleGridViewEvent()),
      expect: () => [
        const MusicState(volume: 1.0, isGridView: true),
      ],
    );
  });
}
