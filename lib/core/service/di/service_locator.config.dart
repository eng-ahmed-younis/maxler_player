// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:get_it/get_it.dart' as _i174;
import 'package:go_router/go_router.dart' as _i583;
import 'package:injectable/injectable.dart' as _i526;
import 'package:just_audio/just_audio.dart' as _i500;
import 'package:on_audio_query/on_audio_query.dart' as _i859;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../../app/cubit/app_cubit.dart' as _i491;
import '../../../features/home/data/datasource/home_local_datasource.dart'
    as _i300;
import '../../../features/home/data/repository/home_repository_impl.dart'
    as _i301;
import '../../../features/home/domain/repository/home_repository.dart'
    as _i302;
import '../../../features/home/domain/usecase/get_audio_tracks_use_case.dart'
    as _i303;
import '../../../features/home/domain/usecase/get_media_counts_use_case.dart'
    as _i307;
import '../../../features/home/domain/usecase/get_recent_media_use_case.dart'
    as _i306;
import '../../../features/home/domain/usecase/get_video_files_use_case.dart'
    as _i304;
import '../../../features/home/domain/usecase/search_media_use_case.dart'
    as _i305;
import '../../../features/home/screens/bloc/home_bloc.dart' as _i308;
import '../../../features/on_board/bloc/on_board_bloc.dart' as _i547;
import '../../../features/permissions/bloc/permission_bloc.dart' as _i775;
import '../../../features/splash/bloc/splash_bloc.dart' as _i875;
import '../audio/api/audio_player_service.dart' as _i501;
import '../audio/impl/audio_player_service_impl.dart' as _i502;
import '../media/api/local_media_service.dart' as _i956;
import '../media/impl/local_media_service_impl.dart' as _i62;
import '../permission/api/permission_manager.dart' as _i781;
import '../permission/impl/permission_manager_impl.dart' as _i165;
import '../storage/local_storage_service.dart' as _i744;
import '../storage/storage_service.dart' as _i865;
import 'register_module.dart' as _i291;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final registerModule = _$RegisterModule();
    gh.lazySingleton<_i583.GoRouter>(() => registerModule.router);
    gh.lazySingleton<_i460.SharedPreferencesAsync>(
      () => registerModule.sharedPreferencesAsync,
    );
    gh.lazySingleton<_i859.OnAudioQuery>(() => registerModule.onAudioQuery);
    gh.lazySingleton<_i500.AudioPlayer>(() => registerModule.audioPlayer);
    gh.lazySingleton<_i501.AudioPlayerService>(
      () => _i502.AudioPlayerServiceImpl(gh<_i500.AudioPlayer>()),
    );
    gh.lazySingleton<_i956.LocalMediaService>(
      () => _i62.LocalMediaServiceImpl(gh<_i859.OnAudioQuery>()),
    );
    gh.lazySingleton<_i300.HomeLocalDataSource>(
      () => _i300.HomeLocalDataSourceImpl(gh<_i956.LocalMediaService>()),
    );
    gh.lazySingleton<_i302.HomeRepository>(
      () => _i301.HomeRepositoryImpl(gh<_i300.HomeLocalDataSource>()),
    );
    gh.lazySingleton<_i303.GetAudioTracksUseCase>(
      () => _i303.GetAudioTracksUseCase(gh<_i302.HomeRepository>()),
    );
    gh.lazySingleton<_i304.GetVideoFilesUseCase>(
      () => _i304.GetVideoFilesUseCase(gh<_i302.HomeRepository>()),
    );
    gh.lazySingleton<_i305.SearchMediaUseCase>(
      () => _i305.SearchMediaUseCase(gh<_i302.HomeRepository>()),
    );
    gh.lazySingleton<_i306.GetRecentMediaUseCase>(
      () => _i306.GetRecentMediaUseCase(gh<_i302.HomeRepository>()),
    );
    gh.lazySingleton<_i307.GetMediaCountsUseCase>(
      () => _i307.GetMediaCountsUseCase(gh<_i302.HomeRepository>()),
    );
    gh.factory<_i308.HomeBloc>(
      () => _i308.HomeBloc(
        gh<_i307.GetMediaCountsUseCase>(),
        gh<_i303.GetAudioTracksUseCase>(),
        gh<_i304.GetVideoFilesUseCase>(),
        gh<_i306.GetRecentMediaUseCase>(),
        gh<_i305.SearchMediaUseCase>(),
        gh<_i501.AudioPlayerService>(),
      ),
    );
    gh.lazySingleton<_i781.PermissionManager>(
      () => _i165.PermissionManagerImpl(),
    );
    gh.lazySingleton<_i865.StorageService>(
      () => _i744.LocalStorageService(gh<_i460.SharedPreferencesAsync>()),
    );
    gh.factory<_i547.OnBoardBloc>(
      () => _i547.OnBoardBloc(
        gh<_i865.StorageService>(),
        gh<_i781.PermissionManager>(),
      ),
    );
    gh.factory<_i875.SplashBloc>(
      () => _i875.SplashBloc(gh<_i865.StorageService>()),
    );
    gh.lazySingleton<_i491.AppCubit>(
      () => _i491.AppCubit(gh<_i865.StorageService>()),
    );
    gh.factory<_i775.PermissionBloc>(
      () => _i775.PermissionBloc(
        gh<_i781.PermissionManager>(),
        gh<_i865.StorageService>(),
      ),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
