import 'package:injectable/injectable.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../navigation/app_router.dart';

@module
abstract class RegisterModule {
  @lazySingleton
  GoRouter get router => createAppRouter();

  @lazySingleton
  SharedPreferencesAsync get sharedPreferencesAsync => SharedPreferencesAsync();
}
