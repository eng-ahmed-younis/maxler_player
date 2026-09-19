import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'service_locator.config.dart';

final GetIt serviceLocator = GetIt.instance;

// Serves as the Entry Point for Code Generation
@InjectableInit(
  initializerName: 'init',
  preferRelativeImports: true,
  asExtension: true,
)
void setupServiceLocator() => serviceLocator.init();
