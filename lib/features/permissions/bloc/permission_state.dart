part of 'permission_bloc.dart';

enum PermissionNavigation { none, navigateToHome, openSettings }

final class PermissionState {
  const PermissionState({
    this.effect = AppSideEffect.none,
    this.navigation = PermissionNavigation.none,
    this.effectId = DefaultValues.integer,
  });

  final AppSideEffect effect;
  final PermissionNavigation navigation;
  final int effectId;

  PermissionState copyWith({
    AppSideEffect? effect,
    PermissionNavigation? navigation,
    int? effectId,
  }) {
    return PermissionState(
      effect: effect ?? this.effect,
      navigation: navigation ?? this.navigation,
      effectId: effectId ?? this.effectId,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PermissionState &&
          runtimeType == other.runtimeType &&
          effect == other.effect &&
          navigation == other.navigation &&
          effectId == other.effectId;

  @override
  int get hashCode => Object.hash(effect, effectId, navigation);
}
