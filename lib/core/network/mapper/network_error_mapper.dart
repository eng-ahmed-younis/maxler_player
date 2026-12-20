import 'package:maxler_player/core/domain/domain.dart';
import 'package:maxler_player/core/network/network.dart';

extension NetworkErrorMapper on NetworkError {
  Failure toFailure() {
    return switch (this) {
      ConnectionError() => const ConnectionFailure(),
      TimeoutError() => const TimeoutFailure(),
      UnauthorizedError() => const UnauthorizedFailure(),
      ServerError() => const ServerFailure(),
      ParsingError() => const InvalidDataFailure(),
      UnknownNetworkError() => const UnknownFailure(),
    };
  }
}
