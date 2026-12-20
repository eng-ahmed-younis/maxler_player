import 'package:dio/dio.dart';

sealed class NetworkError implements Exception {
  const NetworkError();

  factory NetworkError.fromDioException(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return const TimeoutError();

      case DioExceptionType.connectionError:
        return const ConnectionError();

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode ?? 500;
        if (statusCode == 401 || statusCode == 403) {
          return const UnauthorizedError();
        }
        return ServerError(statusCode: statusCode);

      case DioExceptionType.cancel:
        return const ConnectionError();

      case DioExceptionType.badCertificate:
        return const ConnectionError();

      case DioExceptionType.unknown:
      default:
        if (error.error is FormatException) {
          return const ParsingError();
        }
        return const UnknownNetworkError();
    }
  }

  factory NetworkError.fromException(Object error) {
    if (error is NetworkError) return error;
    if (error is DioException) return NetworkError.fromDioException(error);
    if (error is FormatException) return const ParsingError();
    return const UnknownNetworkError();
  }
}

final class ConnectionError extends NetworkError {
  const ConnectionError();
}

final class TimeoutError extends NetworkError {
  const TimeoutError();
}

final class UnauthorizedError extends NetworkError {
  const UnauthorizedError();
}

final class ServerError extends NetworkError {
  final int statusCode;

  const ServerError({required this.statusCode});
}

final class ParsingError extends NetworkError {
  const ParsingError();
}

final class UnknownNetworkError extends NetworkError {
  const UnknownNetworkError();
}
