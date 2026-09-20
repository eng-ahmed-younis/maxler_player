import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/features/home/screens/bloc/home_bloc.dart';
import 'package:maxler_player/features/main/main_screen.dart';
import 'package:maxler_player/features/on_board/bloc/on_board_bloc.dart';
import 'package:maxler_player/features/on_board/on_board_screen.dart';
import 'package:maxler_player/features/permissions/bloc/permission_bloc.dart';
import 'package:maxler_player/features/permissions/permission_screen.dart';
import 'package:maxler_player/features/splash/bloc/splash_bloc.dart';
import 'package:maxler_player/features/splash/splash_screen.dart';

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
      GoRoute(
        path: AppRoutes.home,
        builder: (context, state) => BlocProvider(
          create: (context) =>
              serviceLocator<HomeBloc>()..add(const LoadHomeMediaEvent()),
          child: const MainScreen(),
        ),
      ),
    ],
  );
}
