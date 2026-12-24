// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:go_router/go_router.dart' as _i583;
import 'package:injectable/injectable.dart' as _i526;
import 'package:just_audio/just_audio.dart' as _i501;
import 'package:on_audio_query/on_audio_query.dart' as _i859;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../../app/app_startup_manager.dart' as _i181;
import '../../../app/cubit/app_cubit.dart' as _i491;
import '../../../features/about/bloc/about_bloc.dart' as _i247;
import '../../../features/favorites/bloc/favorites_bloc.dart' as _i449;
import '../../../features/hi_res/bloc/hi_res_bloc.dart' as _i981;
import '../../../features/history/bloc/history_bloc.dart' as _i785;
import '../../../features/home/data/datasource/home_local_datasource.dart'
    as _i846;
import '../../../features/home/data/repository/home_repository_impl.dart'
    as _i152;
import '../../../features/home/domain/repository/home_repository.dart'
    as _i1023;
import '../../../features/home/domain/usecase/get_audio_tracks_use_case.dart'
    as _i257;
import '../../../features/home/domain/usecase/get_media_counts_use_case.dart'
    as _i270;
import '../../../features/home/domain/usecase/get_recent_media_use_case.dart'
    as _i153;
import '../../../features/home/domain/usecase/get_video_files_use_case.dart'
    as _i685;
import '../../../features/home/domain/usecase/search_media_use_case.dart'
    as _i635;
import '../../../features/home/screens/bloc/home_bloc.dart' as _i528;
import '../../../features/most_played/bloc/most_played_bloc.dart' as _i318;
import '../../../features/music/bloc/music_bloc.dart' as _i248;
import '../../../features/on_board/bloc/on_board_bloc.dart' as _i547;
import '../../../features/online_media_streaming/online_audio/data/datasource/remote/api/online_audio_remote_datasource.dart'
    as _i164;
import '../../../features/online_media_streaming/online_audio/data/datasource/remote/impl/online_audio_remote_datasource_impl.dart'
    as _i991;
import '../../../features/online_media_streaming/online_audio/data/repository/online_audio_repository_impl.dart'
    as _i522;
import '../../../features/online_media_streaming/online_audio/domain/repository/online_audio_repository.dart'
    as _i549;
import '../../../features/online_media_streaming/online_audio/domain/usecase/get_feeling_lucky_tracks_use_case.dart'
    as _i262;
import '../../../features/online_media_streaming/online_audio/domain/usecase/get_latest_tracks_use_case.dart'
    as _i892;
import '../../../features/online_media_streaming/online_audio/domain/usecase/get_recommended_tracks_use_case.dart'
    as _i996;
import '../../../features/online_media_streaming/online_audio/domain/usecase/get_trending_artists_use_case.dart'
    as _i999;
import '../../../features/online_media_streaming/online_audio/domain/usecase/get_trending_tracks_use_case.dart'
    as _i695;
import '../../../features/online_media_streaming/online_audio/domain/usecase/search_online_tracks_use_case.dart'
    as _i8;
import '../../../features/online_media_streaming/online_audio/presentation/bloc/online_music_bloc.dart'
    as _i462;
import '../../../features/permissions/bloc/permission_bloc.dart' as _i775;
import '../../../features/player/bloc/now_playing_bloc.dart' as _i1047;
import '../../../features/playlist_details/bloc/playlist_details_bloc.dart'
    as _i137;
import '../../../features/playlists/bloc/playlists_bloc.dart' as _i760;
import '../../../features/profile/bloc/profile_bloc.dart' as _i128;
import '../../../features/radio/bloc/fm_radio_bloc.dart' as _i36;
import '../../../features/recently_added/bloc/recently_added_bloc.dart'
    as _i609;
import '../../../features/splash/bloc/splash_bloc.dart' as _i875;
import '../../database/api/database_repository.dart' as _i458;
import '../../database/app_database.dart' as _i234;
import '../../database/impl/database_repository_impl.dart' as _i988;
import '../../database/usecase/add_song_to_playlist_use_case.dart' as _i942;
import '../../database/usecase/clear_history_use_case.dart' as _i982;
import '../../database/usecase/create_playlist_use_case.dart' as _i206;
import '../../database/usecase/delete_playlist_use_case.dart' as _i1046;
import '../../database/usecase/get_all_playlists_use_case.dart' as _i424;
import '../../database/usecase/get_favorite_tracks_use_case.dart' as _i995;
import '../../database/usecase/get_most_played_use_case.dart' as _i90;
import '../../database/usecase/is_favorite_use_case.dart' as _i339;
import '../../database/usecase/record_play_use_case.dart' as _i535;
import '../../database/usecase/remove_song_from_playlist_use_case.dart'
    as _i113;
import '../../database/usecase/toggle_favorite_use_case.dart' as _i626;
import '../../database/usecase/watch_favorites_use_case.dart' as _i955;
import '../../database/usecase/watch_playlist_songs_use_case.dart' as _i896;
import '../../network/client/api_client.dart' as _i12;
import '../../network/network.dart' as _i602;
import '../audio/api/audio_player_service.dart' as _i771;
import '../audio/impl/audio_player_service_impl.dart' as _i714;
import '../media/api/local_audio_service.dart' as _i425;
import '../media/api/local_video_service.dart' as _i1022;
import '../media/impl/local_audio_service_impl.dart' as _i678;
import '../media/impl/local_video_service_impl.dart' as _i110;
import '../permission/api/permission_manager.dart' as _i781;
import '../permission/impl/permission_manager_impl.dart' as _i165;
import '../storage/local_storage_service.dart' as _i744;
import '../storage/storage_service.dart' as _i865;
import 'modules/app_module.dart' as _i349;
import 'modules/audio_module.dart' as _i948;
import 'modules/database_module.dart' as _i664;
import 'modules/network_module.dart' as _i851;
import 'modules/storage_module.dart' as _i148;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    final audioModule = _$AudioModule();
    final databaseModule = _$DatabaseModule();
    final networkModule = _$NetworkModule();
    final storageModule = _$StorageModule();
    gh.factory<_i247.AboutBloc>(() => _i247.AboutBloc());
    gh.lazySingleton<_i583.GoRouter>(() => appModule.router);
    gh.lazySingleton<_i501.AudioPlayer>(() => audioModule.audioPlayer);
    gh.lazySingleton<_i859.OnAudioQuery>(() => audioModule.onAudioQuery);
    gh.lazySingleton<_i234.AppDatabase>(() => databaseModule.appDatabase);
    gh.lazySingleton<_i361.Dio>(() => networkModule.dio);
    gh.lazySingleton<_i460.SharedPreferencesAsync>(
      () => storageModule.sharedPreferencesAsync,
    );
    gh.lazySingleton<_i458.DatabaseRepository>(
      () => _i988.DatabaseRepositoryImpl(gh<_i234.AppDatabase>()),
    );
    gh.lazySingleton<_i781.PermissionManager>(
      () => _i165.PermissionManagerImpl(),
    );
    gh.lazySingleton<_i865.StorageService>(
      () => _i744.LocalStorageService(gh<_i460.SharedPreferencesAsync>()),
    );
    gh.lazySingleton<_i361.Dio>(
      () => networkModule.audiusDio,
      instanceName: 'audius',
    );
    gh.lazySingleton<_i425.LocalAudioService>(
      () => _i678.LocalAudioServiceImpl(gh<_i859.OnAudioQuery>()),
    );
    gh.lazySingleton<_i12.ApiClient>(() => _i12.ApiClient(gh<_i361.Dio>()));
    gh.lazySingleton<_i771.AudioPlayerService>(
      () => _i714.AudioPlayerServiceImpl(gh<_i501.AudioPlayer>()),
    );
    gh.lazySingleton<_i1022.LocalVideoService>(
      () => _i110.LocalVideoServiceImpl(gh<_i859.OnAudioQuery>()),
    );
    gh.lazySingleton<_i942.AddSongToPlaylistUseCase>(
      () => _i942.AddSongToPlaylistUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.lazySingleton<_i982.ClearHistoryUseCase>(
      () => _i982.ClearHistoryUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.lazySingleton<_i206.CreatePlaylistUseCase>(
      () => _i206.CreatePlaylistUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.lazySingleton<_i1046.DeletePlaylistUseCase>(
      () => _i1046.DeletePlaylistUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.lazySingleton<_i424.GetAllPlaylistsUseCase>(
      () => _i424.GetAllPlaylistsUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.lazySingleton<_i90.GetMostPlayedUseCase>(
      () => _i90.GetMostPlayedUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.lazySingleton<_i339.IsFavoriteUseCase>(
      () => _i339.IsFavoriteUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.lazySingleton<_i535.RecordPlayUseCase>(
      () => _i535.RecordPlayUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.lazySingleton<_i113.RemoveSongFromPlaylistUseCase>(
      () => _i113.RemoveSongFromPlaylistUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.lazySingleton<_i626.ToggleFavoriteUseCase>(
      () => _i626.ToggleFavoriteUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.lazySingleton<_i955.WatchFavoritesUseCase>(
      () => _i955.WatchFavoritesUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.lazySingleton<_i896.WatchPlaylistSongsUseCase>(
      () => _i896.WatchPlaylistSongsUseCase(gh<_i458.DatabaseRepository>()),
    );
    gh.factory<_i547.OnBoardBloc>(
      () => _i547.OnBoardBloc(
        gh<_i865.StorageService>(),
        gh<_i781.PermissionManager>(),
      ),
    );
    gh.lazySingleton<_i181.AppStartupManager>(
      () => _i181.AppStartupManager(gh<_i865.StorageService>()),
    );
    gh.lazySingleton<_i491.AppCubit>(
      () => _i491.AppCubit(gh<_i865.StorageService>()),
    );
    gh.lazySingleton<_i36.FmRadioBloc>(
      () => _i36.FmRadioBloc(gh<_i865.StorageService>()),
    );
    gh.lazySingleton<_i164.OnlineAudioRemoteDataSource>(
      () => _i991.OnlineAudioRemoteDataSourceImpl(gh<_i602.ApiClient>()),
    );
    gh.lazySingleton<_i846.HomeLocalDataSource>(
      () => _i846.HomeLocalDataSourceImpl(
        gh<_i425.LocalAudioService>(),
        gh<_i1022.LocalVideoService>(),
      ),
    );
    gh.lazySingleton<_i549.OnlineAudioRepository>(
      () => _i522.OnlineAudioRepositoryImpl(
        gh<_i164.OnlineAudioRemoteDataSource>(),
      ),
    );
    gh.factory<_i775.PermissionBloc>(
      () => _i775.PermissionBloc(
        gh<_i781.PermissionManager>(),
        gh<_i865.StorageService>(),
      ),
    );
    gh.factory<_i137.PlaylistDetailsBloc>(
      () => _i137.PlaylistDetailsBloc(
        gh<_i896.WatchPlaylistSongsUseCase>(),
        gh<_i424.GetAllPlaylistsUseCase>(),
        gh<_i942.AddSongToPlaylistUseCase>(),
        gh<_i113.RemoveSongFromPlaylistUseCase>(),
        gh<_i1046.DeletePlaylistUseCase>(),
      ),
    );
    gh.factory<_i760.PlaylistsBloc>(
      () => _i760.PlaylistsBloc(
        gh<_i424.GetAllPlaylistsUseCase>(),
        gh<_i206.CreatePlaylistUseCase>(),
        gh<_i1046.DeletePlaylistUseCase>(),
        gh<_i942.AddSongToPlaylistUseCase>(),
        gh<_i896.WatchPlaylistSongsUseCase>(),
      ),
    );
    gh.factory<_i1047.NowPlayingBloc>(
      () => _i1047.NowPlayingBloc(
        gh<_i339.IsFavoriteUseCase>(),
        gh<_i626.ToggleFavoriteUseCase>(),
        gh<_i771.AudioPlayerService>(),
      ),
    );
    gh.lazySingleton<_i1023.HomeRepository>(
      () => _i152.HomeRepositoryImpl(gh<_i846.HomeLocalDataSource>()),
    );
    gh.lazySingleton<_i153.GetRecentMediaUseCase>(
      () => _i153.GetRecentMediaUseCase(
        gh<_i1023.HomeRepository>(),
        gh<_i458.DatabaseRepository>(),
      ),
    );
    gh.lazySingleton<_i262.GetFeelingLuckyTracksUseCase>(
      () =>
          _i262.GetFeelingLuckyTracksUseCase(gh<_i549.OnlineAudioRepository>()),
    );
    gh.lazySingleton<_i892.GetLatestTracksUseCase>(
      () => _i892.GetLatestTracksUseCase(gh<_i549.OnlineAudioRepository>()),
    );
    gh.lazySingleton<_i996.GetRecommendedTracksUseCase>(
      () =>
          _i996.GetRecommendedTracksUseCase(gh<_i549.OnlineAudioRepository>()),
    );
    gh.lazySingleton<_i999.GetTrendingArtistsUseCase>(
      () => _i999.GetTrendingArtistsUseCase(gh<_i549.OnlineAudioRepository>()),
    );
    gh.lazySingleton<_i695.GetTrendingTracksUseCase>(
      () => _i695.GetTrendingTracksUseCase(gh<_i549.OnlineAudioRepository>()),
    );
    gh.lazySingleton<_i8.SearchOnlineTracksUseCase>(
      () => _i8.SearchOnlineTracksUseCase(gh<_i549.OnlineAudioRepository>()),
    );
    gh.lazySingleton<_i257.GetAudioTracksUseCase>(
      () => _i257.GetAudioTracksUseCase(gh<_i1023.HomeRepository>()),
    );
    gh.lazySingleton<_i270.GetMediaCountsUseCase>(
      () => _i270.GetMediaCountsUseCase(gh<_i1023.HomeRepository>()),
    );
    gh.lazySingleton<_i685.GetVideoFilesUseCase>(
      () => _i685.GetVideoFilesUseCase(gh<_i1023.HomeRepository>()),
    );
    gh.lazySingleton<_i635.SearchMediaUseCase>(
      () => _i635.SearchMediaUseCase(gh<_i1023.HomeRepository>()),
    );
    gh.factory<_i248.MusicBloc>(
      () => _i248.MusicBloc(
        gh<_i257.GetAudioTracksUseCase>(),
        gh<_i771.AudioPlayerService>(),
        gh<_i535.RecordPlayUseCase>(),
      ),
    );
    gh.factory<_i785.HistoryBloc>(
      () => _i785.HistoryBloc(
        gh<_i153.GetRecentMediaUseCase>(),
        gh<_i982.ClearHistoryUseCase>(),
      ),
    );
    gh.factory<_i318.MostPlayedBloc>(
      () => _i318.MostPlayedBloc(
        gh<_i90.GetMostPlayedUseCase>(),
        gh<_i257.GetAudioTracksUseCase>(),
      ),
    );
    gh.lazySingleton<_i995.GetFavoriteTracksUseCase>(
      () => _i995.GetFavoriteTracksUseCase(
        gh<_i458.DatabaseRepository>(),
        gh<_i257.GetAudioTracksUseCase>(),
      ),
    );
    gh.factory<_i462.OnlineMusicBloc>(
      () => _i462.OnlineMusicBloc(
        gh<_i695.GetTrendingTracksUseCase>(),
        gh<_i999.GetTrendingArtistsUseCase>(),
        gh<_i8.SearchOnlineTracksUseCase>(),
        gh<_i771.AudioPlayerService>(),
      ),
    );
    gh.lazySingleton<_i528.HomeBloc>(
      () => _i528.HomeBloc(
        gh<_i257.GetAudioTracksUseCase>(),
        gh<_i685.GetVideoFilesUseCase>(),
        gh<_i635.SearchMediaUseCase>(),
        gh<_i771.AudioPlayerService>(),
        gh<_i535.RecordPlayUseCase>(),
        gh<_i153.GetRecentMediaUseCase>(),
      ),
    );
    gh.factory<_i981.HiResBloc>(
      () => _i981.HiResBloc(gh<_i257.GetAudioTracksUseCase>()),
    );
    gh.factory<_i609.RecentlyAddedBloc>(
      () => _i609.RecentlyAddedBloc(gh<_i257.GetAudioTracksUseCase>()),
    );
    gh.lazySingleton<_i128.ProfileBloc>(
      () => _i128.ProfileBloc(
        gh<_i257.GetAudioTracksUseCase>(),
        gh<_i685.GetVideoFilesUseCase>(),
        gh<_i865.StorageService>(),
      ),
    );
    gh.factory<_i875.SplashBloc>(
      () => _i875.SplashBloc(
        gh<_i865.StorageService>(),
        gh<_i257.GetAudioTracksUseCase>(),
        gh<_i685.GetVideoFilesUseCase>(),
        gh<_i153.GetRecentMediaUseCase>(),
      ),
    );
    gh.factory<_i449.FavoritesBloc>(
      () => _i449.FavoritesBloc(
        gh<_i995.GetFavoriteTracksUseCase>(),
        gh<_i955.WatchFavoritesUseCase>(),
        gh<_i626.ToggleFavoriteUseCase>(),
      ),
    );
    return this;
  }
}

class _$AppModule extends _i349.AppModule {}

class _$AudioModule extends _i948.AudioModule {}

class _$DatabaseModule extends _i664.DatabaseModule {}

class _$NetworkModule extends _i851.NetworkModule {}

class _$StorageModule extends _i148.StorageModule {}
