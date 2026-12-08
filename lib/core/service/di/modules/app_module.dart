import 'package:go_router/go_router.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/navigation/app_router.dart';

@module
abstract class AppModule {
  @lazySingleton
  GoRouter get router => createAppRouter();
}
