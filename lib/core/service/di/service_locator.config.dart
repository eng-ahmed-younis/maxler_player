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
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../../app/cubit/app_cubit.dart' as _i491;
import '../../../features/on_board/bloc/on_board_bloc.dart' as _i547;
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
    gh.lazySingleton<_i865.StorageService>(
      () => _i744.LocalStorageService(gh<_i460.SharedPreferencesAsync>()),
    );
    gh.factory<_i547.OnBoardBloc>(
      () => _i547.OnBoardBloc(gh<_i865.StorageService>()),
    );
    gh.lazySingleton<_i491.AppCubit>(
      () => _i491.AppCubit(gh<_i865.StorageService>()),
    );
    return this;
  }
}

class _$RegisterModule extends _i291.RegisterModule {}
