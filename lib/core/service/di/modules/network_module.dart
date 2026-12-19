import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/network/api_endpoints.dart';
import 'package:talker_dio_logger/talker_dio_logger_interceptor.dart';
import 'package:talker_dio_logger/talker_dio_logger_settings.dart';

@module
abstract class NetworkModule {
  /// Primary Audius API Dio Instance
  @Named('audius')
  @lazySingleton
  Dio get audiusDio => _createDio(ApiEndpoints.audiusBaseUrl);

  /// Default Dio Instance
  @lazySingleton
  Dio get dio => _createDio(ApiEndpoints.audiusBaseUrl);

  Dio _createDio(String baseUrl) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        sendTimeout: const Duration(seconds: 15),
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
      ),
    );

    if (kDebugMode) {
      dio.interceptors.add(
        TalkerDioLogger(
          settings: const TalkerDioLoggerSettings(
            printRequestHeaders: true,
            printResponseHeaders: false,
            printRequestData: true,
            printResponseData: true,
            printResponseMessage: true,
          ),
        ),
      );
    }

    return dio;
  }
}
