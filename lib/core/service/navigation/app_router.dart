import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/navigation/external_media.dart';
import 'package:maxler_player/core/utils/extention/l10n_context_extension.dart';
import 'package:maxler_player/core/service/media/model/local_audio_track.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/main/main_screen.dart';
import 'package:maxler_player/features/on_board/bloc/on_board_bloc.dart';
import 'package:maxler_player/features/on_board/on_board_screen.dart';
import 'package:maxler_player/features/permissions/bloc/permission_bloc.dart';
import 'package:maxler_player/features/permissions/permission_screen.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_event.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_state.dart';
import 'package:maxler_player/features/playlist_details/playlist_details_screen.dart';
import 'package:maxler_player/features/music/bloc/music_bloc.dart';
import 'package:maxler_player/features/music/bloc/music_event.dart';
import 'package:maxler_player/features/player/now_playing_screen.dart';
import 'package:maxler_player/features/player/external_audio_screen.dart';
import 'package:maxler_player/features/profile/profile_screen.dart';
import 'package:maxler_player/features/history/history_screen.dart';
import 'package:maxler_player/features/favorites/favorites_screen.dart';
import 'package:maxler_player/features/most_played/most_played_screen.dart';
import 'package:maxler_player/features/radio/bloc/fm_radio_bloc.dart';
import 'package:maxler_player/features/recently_added/recently_added_screen.dart';
import 'package:maxler_player/features/hi_res/hi_res_screen.dart';
import 'package:maxler_player/features/videos/video_player_screen.dart';
import 'package:maxler_player/features/about/about_screen.dart';
import 'package:maxler_player/features/more/more_screen.dart';
import 'package:maxler_player/features/more/open_media_screen.dart';
import 'package:maxler_player/features/more/play_media_link_screen.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_bloc.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/bloc/online_music_event.dart';
import 'package:maxler_player/features/online_media_streaming/online_audio/presentation/online_music_screen.dart';
import 'package:maxler_player/features/splash/splash_screen.dart';
import 'package:maxler_player/features/splash/bloc/splash_bloc.dart';

import '../../../features/radio/fm_radio_screen.dart';
import 'app_routes.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    errorBuilder: (context, state) => const _MediaRouteError(),
    routes: [
      GoRoute(
        path: AppRoutes.externalAudio,
        builder: (context, state) {
          final request = ExternalMedia.fromRoute(
            state.uri,
            ExternalMediaType.audio,
          );
          if (request == null) return const _MediaRouteError();

          return BlocProvider.value(
            value: serviceLocator<HomeBloc>(),
            child: ExternalAudioScreen(
              key: ValueKey(state.uri),
              track: LocalAudioTrack(
                id: -request.source.hashCode - 1,
                title: request.titleOr(context.currentLocalizations.navMusic),
                artist: '',
                album: '',
                durationMs: 0,
                path: request.source,
                fileSize: request.size,
                fileFormat: request.fileFormat,
              ),
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.externalVideo,
        builder: (context, state) {
          final request = ExternalMedia.fromRoute(
            state.uri,
            ExternalMediaType.video,
          );
          if (request == null) return const _MediaRouteError();

          return VideoPlayerScreen(
            key: ValueKey(state.uri),
            videoFile: LocalVideoFile(
              id: request.source,
              title: request.titleOr(context.currentLocalizations.navVideos),
              durationMs: 0,
              path: request.source,
              fileSize: request.size,
              resolution: '',
              mimeType: request.mimeType ?? 'video/*',
            ),
          );
        },
      ),
      GoRoute(
        path: AppRoutes.externalMediaError,
        builder: (context, state) => const _MediaRouteError(),
      ),
      GoRoute(
        path: AppRoutes.openLocalMedia,
        builder: (context, state) => const OpenMediaScreen(),
      ),
      GoRoute(
        path: AppRoutes.playMediaLink,
        builder: (context, state) => const PlayMediaLinkScreen(),
      ),
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => BlocProvider(
          create: (context) => serviceLocator<SplashBloc>(),
          child: const SplashScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) => BlocProvider(
          create: (context) => serviceLocator<OnBoardBloc>(),
          child: const OnboardingScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.permissions,
        builder: (context, state) => BlocProvider(
          create: (context) => serviceLocator<PermissionBloc>(),
          child: const PermissionScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.about,
        builder: (context, state) => const AboutScreen(),
      ),
      ShellRoute(
        builder: (context, state, child) {
          return MultiBlocProvider(
            providers: [
              BlocProvider.value(
                value: serviceLocator<HomeBloc>()
                  ..add(const LoadHomeMediaEvent()),
              ),
              BlocProvider(
                create: (context) =>
                    serviceLocator<PlaylistsBloc>()
                      ..add(const LoadPlaylistsEvent()),
              ),
              BlocProvider(
                create: (context) =>
                    serviceLocator<MusicBloc>()
                      ..add(const MusicEvent.loadMusic()),
              ),
            ],
            child: child,
          );
        },
        routes: [
          GoRoute(
            path: AppRoutes.home,
            builder: (context, state) => const MainScreen(),
          ),
          GoRoute(
            path: AppRoutes.player,
            builder: (context, state) => const NowPlayingScreen(),
          ),
          GoRoute(
            path: AppRoutes.videoPlayer,
            builder: (context, state) {
              final videoFile = state.extra as LocalVideoFile;
              return VideoPlayerScreen(videoFile: videoFile);
            },
          ),
          GoRoute(
            path: AppRoutes.profile,
            builder: (context, state) => const ProfileScreen(),
          ),
          GoRoute(
            path: AppRoutes.history,
            builder: (context, state) => const HistoryScreen(),
          ),
          GoRoute(
            path: AppRoutes.favorites,
            builder: (context, state) => const FavoritesScreen(),
          ),
          GoRoute(
            path: AppRoutes.mostPlayed,
            builder: (context, state) => const MostPlayedScreen(),
          ),
          GoRoute(
            path: AppRoutes.recentlyAdded,
            builder: (context, state) => const RecentlyAddedScreen(),
          ),
          GoRoute(
            path: AppRoutes.hiRes,
            builder: (context, state) => const HiResScreen(),
          ),
          GoRoute(
            path: AppRoutes.more,
            builder: (context, state) => const MoreScreen(),
          ),
          GoRoute(
            path: AppRoutes.playlistDetail,
            builder: (context, state) {
              final playlist = state.extra as CustomPlaylistItemData;
              return PlaylistDetailsScreen(playlist: playlist);
            },
          ),
          GoRoute(
            path: AppRoutes.fmRadio,
            builder: (context, state) => BlocProvider<FmRadioBloc>.value(
              value: serviceLocator<FmRadioBloc>(),
              child: const FmRadioScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.onlineMusic,
            builder: (context, state) => BlocProvider<OnlineMusicBloc>(
              create: (context) => serviceLocator<OnlineMusicBloc>()
                ..add(const FetchTrendingArtists())
                ..add(const FetchOnlineTracks()),
              child: const OnlineMusicScreen(),
            ),
          ),
        ],
      ),
    ],
  );
}

class _MediaRouteError extends StatelessWidget {
  const _MediaRouteError();

  @override
  Widget build(BuildContext context) {
    final l10n = context.currentLocalizations;
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () {
            if (context.canPop()) {
              context.pop();
            } else {
              context.go(AppRoutes.splash);
            }
          },
        ),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.unknownError),
            TextButton(
              onPressed: () => context.go(AppRoutes.splash),
              child: Text(l10n.navHome),
            ),
          ],
        ),
      ),
    );
  }
}
