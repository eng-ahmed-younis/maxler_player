import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/media/model/local_video_file.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/main/main_screen.dart';
import 'package:maxler_player/features/on_board/bloc/on_board_bloc.dart';
import 'package:maxler_player/features/on_board/on_board_screen.dart';
import 'package:maxler_player/features/permissions/bloc/permission_bloc.dart';
import 'package:maxler_player/features/permissions/permission_screen.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_bloc.dart';
import 'package:maxler_player/features/playlists/bloc/playlists_event.dart';
import 'package:maxler_player/features/player/now_playing_screen.dart';
import 'package:maxler_player/features/splash/bloc/splash_bloc.dart';
import 'package:maxler_player/features/splash/splash_screen.dart';
import 'package:maxler_player/features/videos/video_player_screen.dart';

import 'app_routes.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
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
      ShellRoute(
        builder: (context, state, child) {
          return MultiBlocProvider(
            providers: [
              BlocProvider.value(
                value: serviceLocator<HomeBloc>()..add(const LoadHomeMediaEvent()),
              ),
              BlocProvider(
                create: (context) =>
                    serviceLocator<PlaylistsBloc>()..add(const LoadPlaylistsEvent()),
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
        ],
      ),
    ],
  );
}
