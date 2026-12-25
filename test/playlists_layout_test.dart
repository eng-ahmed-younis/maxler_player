import 'dart:async';

import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:maxler_player/core/database/usecase/get_most_played_use_case.dart';
import 'package:maxler_player/core/database/usecase/watch_favorites_use_case.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/l10n/app_localizations.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/api/local_video_service.dart';
import 'package:maxler_player/core/service/media/impl/video_thumbnail_loader.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/theme/app_theme.dart';
import 'package:maxler_player/features/home/domain/usecase/get_audio_tracks_use_case.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_event.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';
import 'package:maxler_player/features/playlists/playlists_screen.dart';
import 'package:maxler_player/features/videos/videos_screen.dart';
import 'package:mocktail/mocktail.dart';

class _Home extends MockBloc<HomeEvent, HomeState> implements HomeBloc {}

class _Playlists extends MockBloc<PlaylistsEvent, PlaylistsState>
    implements PlaylistsBloc {}

class _Audio extends Mock implements GetAudioTracksUseCase {}

class _Favorites extends Mock implements WatchFavoritesUseCase {}

class _History extends Mock implements GetMostPlayedUseCase {}

class _Videos extends Mock implements LocalVideoService {}

class _Thumbnails extends Mock implements VideoThumbnailLoader {}

class _Storage extends Mock implements StorageService {}

void main() {
  testWidgets('Arabic smart crates align in the grid and toggle to a list', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(412, 892);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final home = _Home();
    final bloc = _Playlists();
    final controller = StreamController<PlaylistsState>();
    addTearDown(controller.close);
    whenListen(
      home,
      const Stream<HomeState>.empty(),
      initialState: const HomeState(),
    );
    const initial = PlaylistsState(status: PlaylistsStatus.success);
    whenListen(bloc, controller.stream, initialState: initial);
    when(() => bloc.add(const PlaylistsEvent.toggleViewMode()))
        .thenAnswer((_) => controller.add(initial.copyWith(isGridView: false)));

    final audio = _Audio();
    final favorites = _Favorites();
    final history = _History();
    when(audio.execute).thenAnswer((_) async => []);
    when(favorites.execute).thenAnswer((_) => Stream.value([]));
    when(history.watch).thenAnswer((_) => Stream.value([]));
    serviceLocator.registerSingleton<GetAudioTracksUseCase>(audio);
    serviceLocator.registerSingleton<WatchFavoritesUseCase>(favorites);
    serviceLocator.registerSingleton<GetMostPlayedUseCase>(history);
    addTearDown(() => serviceLocator.unregister<GetAudioTracksUseCase>());
    addTearDown(() => serviceLocator.unregister<WatchFavoritesUseCase>());
    addTearDown(() => serviceLocator.unregister<GetMostPlayedUseCase>());

    await tester.pumpWidget(
      MultiBlocProvider(
        providers: [
          BlocProvider<HomeBloc>.value(value: home),
          BlocProvider<PlaylistsBloc>.value(value: bloc),
        ],
        child: ScreenUtilInit(
          designSize: const Size(412, 892),
          builder: (_, _) => MaterialApp(
            theme: AppThemes.dark(),
            locale: const Locale('ar'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(body: PlaylistsScreen()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    final grid = find.byKey(const ValueKey('smart-crates-grid'));
    final cards = find.descendant(of: grid, matching: find.byType(Material));
    final rows = cards.evaluate().map((element) {
      return (element.renderObject! as RenderBox).size.height;
    });
    expect(rows.toSet(), hasLength(1));
    expect(tester.takeException(), isNull);

    await tester.tap(find.byTooltip('عرض كقائمة'));
    await tester.pumpAndSettle();
    verify(() => bloc.add(const PlaylistsEvent.toggleViewMode())).called(1);
    expect(find.byKey(const ValueKey('smart-crates-list')), findsOneWidget);
    expect(find.byTooltip('عرض كشبكة'), findsOneWidget);
  });

  testWidgets('changing video layout preserves the current page and search', (
    tester,
  ) async {
    final home = _Home();
    final videos = _Videos();
    final thumbnails = _Thumbnails();
    final storage = _Storage();
    const video = LocalVideoFile(
      id: 'sample',
      title: 'Sample clip',
      durationMs: 25000,
      path: '/sample.mp4',
      fileSize: 1000,
      resolution: 'HD',
      mimeType: 'video/mp4',
    );
    const key = LocalStorageKeys.videosGridViewKey;
    whenListen(
      home,
      const Stream<HomeState>.empty(),
      initialState: const HomeState(videoCount: 1),
    );
    when(() => videos.searchVideos(''))
        .thenAnswer((_) => Stream.value(video));
    when(() => videos.searchVideos('sample'))
        .thenAnswer((_) => Stream.value(video));
    when(() => thumbnails.load(video)).thenAnswer((_) async => null);
    when(() => storage.getBool(key)).thenAnswer((_) async => false);
    when(() => storage.setBool(key, true)).thenAnswer((_) async {});
    serviceLocator.registerSingleton<LocalVideoService>(videos);
    serviceLocator.registerSingleton<VideoThumbnailLoader>(thumbnails);
    serviceLocator.registerSingleton<StorageService>(storage);
    addTearDown(() => serviceLocator.unregister<LocalVideoService>());
    addTearDown(() => serviceLocator.unregister<VideoThumbnailLoader>());
    addTearDown(() => serviceLocator.unregister<StorageService>());

    await tester.pumpWidget(
      BlocProvider<HomeBloc>.value(
        value: home,
        child: ScreenUtilInit(
          designSize: const Size(412, 892),
          builder: (_, _) => MaterialApp(
            theme: AppThemes.dark(),
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const Scaffold(body: VideosScreen()),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('videos-list')), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'sample');
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Show as grid'));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('videos-grid')), findsOneWidget);
    expect(find.text('Sample clip'), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).controller?.text,
      'sample',
    );
    verify(() => videos.searchVideos('sample')).called(1);
    verify(() => storage.setBool(key, true)).called(1);
  });
}
