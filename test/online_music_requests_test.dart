import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maxler_player/core/constants/online_media/online_music_region.dart';
import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/core/network/client/api_client.dart';
import 'package:maxler_player/core/network/endpoints/api_endpoints.dart';
import 'package:maxler_player/core/service/audio/api/audio_player_service.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/datasource/remote/impl/online_audio_remote_datasource_impl.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/search_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/data/dto/request/trending_tracks_request.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_track.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/model/online_user.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/repository/online_audio_repository.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/usecase/get_trending_artists_use_case.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/usecase/get_trending_tracks_use_case.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/domain/usecase/search_online_tracks_use_case.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_bloc.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_event.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_state.dart';
import 'package:mocktail/mocktail.dart';

class MockOnlineAudioRepository extends Mock implements OnlineAudioRepository {}

class MockAudioPlayerService extends Mock implements AudioPlayerService {}

class MockApiClient extends Mock implements ApiClient {}

void main() {
  setUpAll(() {
    registerFallbackValue(const SearchTracksRequest(query: ''));
    registerFallbackValue(const TrendingTracksRequest());
    registerFallbackValue(CancelToken());
  });

  test('A region change cancels search and ignores a late response', () async {
    final repository = MockOnlineAudioRepository();
    final oldRequest = Completer<CancelToken>();
    final oldResponse = Completer<Result<List<OnlineTrack>>>();
    _stubInitialRequests(repository);
    when(
      () => repository.searchTracks(
        request: any(named: 'request'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) {
      final request =
          invocation.namedArguments[#request] as SearchTracksRequest;
      if (request.query == 'first') {
        oldRequest.complete(
          invocation.namedArguments[#cancelToken] as CancelToken,
        );
        return oldResponse.future;
      }
      return Future.value(Success([_track(request.query)]));
    });
    final bloc = _createBloc(repository);
    addTearDown(bloc.close);

    bloc.add(const SearchOnlineTracks('first'));
    final token = await oldRequest.future;
    final regionReady = bloc.stream.firstWhere(
      (state) =>
          state.status == OnlineMusicStatus.success &&
          state.selectedRegion == OnlineMusicRegion.ksa,
    );
    bloc.add(const SelectRegionFilter(OnlineMusicRegion.ksa));
    final regionState = await regionReady;

    expect(token.isCancelled, isTrue);
    expect(regionState.tracks.single.id, OnlineMusicRegion.ksa.searchQuery);
    oldResponse.complete(Success([_track('first')]));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.tracks, regionState.tracks);
  });

  test('Search pagination uses the query and discards a stale page', () async {
    final repository = MockOnlineAudioRepository();
    final pendingPage = Completer<Result<List<OnlineTrack>>>();
    final pageToken = Completer<CancelToken>();
    _stubInitialRequests(repository);
    when(
      () => repository.searchTracks(
        request: any(named: 'request'),
        cancelToken: any(named: 'cancelToken'),
      ),
    ).thenAnswer((invocation) {
      final request =
          invocation.namedArguments[#request] as SearchTracksRequest;
      if (request.offset > 0) {
        expect(request.query, 'first');
        expect(request.offset, 10);
        pageToken.complete(
          invocation.namedArguments[#cancelToken] as CancelToken,
        );
        return pendingPage.future;
      }
      return Future.value(
        Success(
          request.query == 'first'
              ? List.generate(10, (index) => _track('$index'))
              : [_track('second')],
        ),
      );
    });
    final bloc = _createBloc(repository);
    addTearDown(bloc.close);

    final firstPage = bloc.stream.firstWhere(
      (state) => state.tracks.length == 10,
    );
    bloc.add(const SearchOnlineTracks('first'));
    await firstPage;
    bloc.add(const FetchMoreOnlineTracks());
    final token = await pageToken.future;

    final newQuery = bloc.stream.firstWhere(
      (state) => state.tracks.length == 1 && state.tracks.single.id == 'second',
    );
    bloc.add(const SearchOnlineTracks('second'));
    await newQuery;
    expect(token.isCancelled, isTrue);
    pendingPage.complete(Success([_track('stale')]));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.tracks.single.id, 'second');
    expect(bloc.state.isFetchingMore, isFalse);
  });

  test(
    'Track cache keeps 32 pages and evicts the least recently used',
    () async {
      final client = MockApiClient();
      final source = OnlineAudioRemoteDataSourceImpl(client);
      var requestCount = 0;
      when(
        () => client.get<Map<String, dynamic>>(
          ApiEndpoints.searchTracks,
          queryParameters: any(named: 'queryParameters'),
          cancelToken: null,
        ),
      ).thenAnswer((_) async {
        requestCount++;
        return Response(
          requestOptions: RequestOptions(path: ApiEndpoints.searchTracks),
          data: {'data': []},
        );
      });

      Future<void> search(int index) async {
        await source.searchTracks(
          request: SearchTracksRequest(query: 'track $index'),
        );
      }

      for (var index = 0; index < 32; index++) {
        await search(index);
      }
      await search(0);
      expect(requestCount, 32);
      await search(32);
      await search(0);
      expect(requestCount, 33);
      await search(1);
      expect(requestCount, 34);
    },
  );
}

void _stubInitialRequests(MockOnlineAudioRepository repository) {
  when(
    () => repository.getTrendingTracks(
      request: any(named: 'request'),
      cancelToken: any(named: 'cancelToken'),
    ),
  ).thenAnswer((_) async => const Success(<OnlineTrack>[]));
  when(() => repository.getTrendingArtists(limit: 10, cancelToken: null))
      .thenAnswer((_) async => const Success(<OnlineUser>[]));
}

OnlineMusicBloc _createBloc(MockOnlineAudioRepository repository) =>
    OnlineMusicBloc(
      GetTrendingTracksUseCase(repository),
      GetTrendingArtistsUseCase(repository),
      SearchOnlineTracksUseCase(repository),
      MockAudioPlayerService(),
    );

OnlineTrack _track(String id) => OnlineTrack(
  id: id,
  title: id,
  artistName: 'Test artist',
  durationMs: 1000,
  streamUrl: 'https://example.test/$id',
);
