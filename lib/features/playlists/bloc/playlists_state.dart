import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:maxler_player/core/utils/app_side_effect.dart';
import 'package:maxler_player/core/utils/default_values.dart';

enum PlaylistsStatus { initial, loading, success, error }

class CustomPlaylistItemData {
  final int? id;
  final String title;
  final String tracksInfo;
  final String badgeText;
  final IconData badgeIcon;
  final String formatTag;
  final IconData thumbnailIcon;
  final List<Color> thumbnailGradient;

  const CustomPlaylistItemData({
    this.id,
    required this.title,
    required this.tracksInfo,
    required this.badgeText,
    required this.badgeIcon,
    required this.formatTag,
    required this.thumbnailIcon,
    required this.thumbnailGradient,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CustomPlaylistItemData &&
          runtimeType == other.runtimeType &&
          title == other.title &&
          tracksInfo == other.tracksInfo &&
          badgeText == other.badgeText &&
          badgeIcon == other.badgeIcon &&
          formatTag == other.formatTag &&
          thumbnailIcon == other.thumbnailIcon;

  @override
  int get hashCode => Object.hash(
        title,
        tracksInfo,
        badgeText,
        badgeIcon,
        formatTag,
        thumbnailIcon,
      );
}

final class PlaylistsState {
  final PlaylistsStatus status;
  final int selectedFilterIndex;
  final bool isGridView;
  final String currentSortType;
  final List<CustomPlaylistItemData> customPlaylists;
  final String? errorMessage;
  final AppSideEffect effect;
  final int effectId;

  const PlaylistsState({
    this.status = PlaylistsStatus.initial,
    this.selectedFilterIndex = 0,
    this.isGridView = false,
    this.currentSortType = 'Date Modified',
    this.customPlaylists = const [],
    this.errorMessage,
    this.effect = AppSideEffect.none,
    this.effectId = DefaultValues.integer,
  });

  PlaylistsState copyWith({
    PlaylistsStatus? status,
    int? selectedFilterIndex,
    bool? isGridView,
    String? currentSortType,
    List<CustomPlaylistItemData>? customPlaylists,
    String? errorMessage,
    AppSideEffect? effect,
    int? effectId,
  }) {
    return PlaylistsState(
      status: status ?? this.status,
      selectedFilterIndex: selectedFilterIndex ?? this.selectedFilterIndex,
      isGridView: isGridView ?? this.isGridView,
      currentSortType: currentSortType ?? this.currentSortType,
      customPlaylists: customPlaylists ?? this.customPlaylists,
      errorMessage: errorMessage ?? this.errorMessage,
      effect: effect ?? this.effect,
      effectId: effectId ?? this.effectId,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PlaylistsState &&
          runtimeType == other.runtimeType &&
          status == other.status &&
          selectedFilterIndex == other.selectedFilterIndex &&
          isGridView == other.isGridView &&
          currentSortType == other.currentSortType &&
          listEquals(customPlaylists, other.customPlaylists) &&
          effect == other.effect &&
          effectId == other.effectId;

  @override
  int get hashCode => Object.hash(
        status,
        selectedFilterIndex,
        isGridView,
        currentSortType,
        Object.hashAll(customPlaylists),
        effect,
        effectId,
      );
}
