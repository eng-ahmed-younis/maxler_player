import 'package:maxler_player/core/network/network.dart';

sealed class Failure {
  const Failure();

  factory Failure.fromNetworkError(NetworkError error) {
    return switch (error) {
      ConnectionError() => const ConnectionFailure(),
      TimeoutError() => const TimeoutFailure(),
      UnauthorizedError() => const UnauthorizedFailure(),
      ServerError() => const ServerFailure(),
      ParsingError() => const InvalidDataFailure(),
      UnknownNetworkError() => const UnknownFailure(),
    };
  }
}

final class ConnectionFailure extends Failure {
  const ConnectionFailure();
}

final class TimeoutFailure extends Failure {
  const TimeoutFailure();
}

final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure();
}

final class ServerFailure extends Failure {
  const ServerFailure();
}

final class InvalidDataFailure extends Failure {
  const InvalidDataFailure();
}

final class UnknownFailure extends Failure {
  const UnknownFailure();
}
