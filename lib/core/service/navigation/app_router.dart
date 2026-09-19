import 'package:go_router/go_router.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:maxler_player/core/service/di/service_locator.dart';
import 'package:maxler_player/core/service/storage/storage_service.dart';
import 'package:maxler_player/features/on_board/bloc/on_board_bloc.dart';
import 'package:maxler_player/features/permissions/permission_screen.dart';

import '../../../features/on_board/on_board_screen.dart';
import '../../../features/splash/splash_screen.dart';
import 'app_routes.dart';

GoRouter createAppRouter() {
  return GoRouter(
    initialLocation: AppRoutes.permissions,
    routes: [
      // Define your app routes here
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => SplashScreen(
          storageService: serviceLocator<StorageService>(),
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
        builder: (context, state) => PermissionScreen(),
      ),
    ],
  );
}
