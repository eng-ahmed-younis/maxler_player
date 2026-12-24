import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/service/media/impl/video_thumbnail_loader.dart';

import 'service_locator.config.dart';

final GetIt serviceLocator = GetIt.instance;

// Serves as the Entry Point for Code Generation
@InjectableInit(
  // initializerName: 'init' sets the name of the generated method in your
  //.config.dart file. The distinction is that init() tells GetIt how to create your dependencies.
  initializerName: 'init',
  // tells Injectable to prefer file paths relative to the generated .config.dart file when importing files from your own project.
  preferRelativeImports: true,
  // generates init() as an extension on GetIt, so you call it as serviceLocator.init()
  asExtension: true,
)
void setupServiceLocator() {
  serviceLocator.init();
  serviceLocator.registerLazySingleton<VideoThumbnailLoader>(
    VideoThumbnailLoader.new,
  );
}
