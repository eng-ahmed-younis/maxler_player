import 'package:injectable/injectable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maxler_player/core/constants/storage_keys.dart';
import 'package:maxler_player/core/service/permission/api/permission_manager.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/default_values.dart';

part 'permission_event.dart';
part 'permission_state.dart';

@injectable
class PermissionBloc extends Bloc<PermissionEvent, PermissionState> {
  final PermissionManager _permissionManager;
  final StorageService _storageService;

  PermissionBloc(this._permissionManager, this._storageService)
      : super(const PermissionState()) {
    on<RequestPermissionEvent>(_onRequestPermission);
    on<SkipPermissionEvent>(_onSkipPermission);
  }

  Future<void> _onRequestPermission(
    RequestPermissionEvent event,
    Emitter<PermissionState> emit,
  ) async {
    final isGranted = await _permissionManager.requestMediaPermissions();
    if (isGranted) {
      await _storageService.setBool(LocalStorageKeys.permissionsKey, true);
      emit(state.copyWith(
        effect: AppSideEffect.navigate,
        navigation: PermissionNavigation.navigateToHome,
        effectId: DateTime.now().millisecondsSinceEpoch,
      ));
    } else {
      await _permissionManager.openAppSettings();
      emit(state.copyWith(
        effect: AppSideEffect.openSettings,
        navigation: PermissionNavigation.none,
        effectId: DateTime.now().millisecondsSinceEpoch,
      ));
    }
  }

  void _onSkipPermission(
    SkipPermissionEvent event,
    Emitter<PermissionState> emit,
  ) {
    emit(state.copyWith(
      effect: AppSideEffect.navigate,
      navigation: PermissionNavigation.navigateToHome,
      effectId: DateTime.now().millisecondsSinceEpoch,
    ));
  }
}
