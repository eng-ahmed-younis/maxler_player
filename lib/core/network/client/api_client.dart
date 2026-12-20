import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:maxler_player/core/network/error/network_error.dart';

/// A singleton intermediary wrapper class around [Dio].
///
/// Instead of having each remote data source connect directly with [Dio],
/// this wrapper acts as an intermediary layer shared by all consumers.
///
/// ```text
///  +--------------------+
///  |  MusicDataSource   |-----+
///  +--------------------+     |
///                             |
///  +--------------------+     v    +------------------------+
///  |  VideoDataSource   |--------->|       ApiClient        |
///  +--------------------+     ^    |   (Single Instance)    |
///                             |    +------------------------+
///  +--------------------+     |
///  |   UserDataSource   |-----+
///  +--------------------+
///
///      All consumers share the same ApiClient instance.
/// ```
@lazySingleton
class ApiClient {
  final Dio _dio;

  ApiClient(this._dio);

  /// Performs an asynchronous HTTP GET request.
  ///
  /// **Execution Pipeline: Future -> Response -> Data [T]**
  ///
  /// - **Future**: The network request is asynchronous, returning a `Future`
  ///   (equivalent to a `suspend` function in Kotlin).
  /// - **Response**: A [Response] object from Dio wrapping the HTTP response metadata:
  ///   - `response.data` (parsed payload/body)
  ///   - `response.statusCode` (e.g., 200, 404)
  ///   - `response.headers` (HTTP response headers)
  ///   - `response.requestOptions` (original request options)
  /// - **T**: Generic type parameter determined at call-time.
  ///   Example: `apiClient.get<Map<String, dynamic>>('/tracks/trending');`
  ///
  /// **CancelToken Usage (Search Cancellation Pattern)**:
  /// - **[cancelToken]**: Cancels an in-flight HTTP request before completion.
  ///   Highly recommended for dynamic features like **Music Search**:
  ///   - User types "J"    -> Request 1 initiated
  ///   - User types "Ja"   -> Request 1 cancelled (`cancelToken.cancel()`), Request 2 initiated
  ///   - User types "Jazz" -> Request 2 cancelled (`cancelToken.cancel()`), Request 3 completes
  Future<Response<T>> get<T>(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.get<T>(
        path,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw NetworkError.fromDioException(e);
    } catch (e) {
      throw NetworkError.fromException(e);
    }
  }

  /// Performs an asynchronous HTTP POST request.
  ///
  /// **Execution Pipeline: Future -> Response -> Data [T]**
  ///
  /// - **Future**: Asynchronous operation (similar to Kotlin `suspend` function).
  /// - **Response**: Dio [Response] wrapping `data`, `statusCode`, `headers`, and `requestOptions`.
  /// - **T**: Generic expected response payload type.
  /// - **[cancelToken]**: Optional [CancelToken] to abort the request.
  Future<Response<T>> post<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.post<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw NetworkError.fromDioException(e);
    } catch (e) {
      throw NetworkError.fromException(e);
    }
  }

  /// Performs an asynchronous HTTP PUT request.
  ///
  /// **Execution Pipeline: Future -> Response -> Data [T]**
  ///
  /// - **Future**: Asynchronous operation (similar to Kotlin `suspend` function).
  /// - **Response**: Dio [Response] wrapping `data`, `statusCode`, `headers`, and `requestOptions`.
  /// - **T**: Generic expected response payload type.
  /// - **[cancelToken]**: Optional [CancelToken] to abort the request.
  Future<Response<T>> put<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.put<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw NetworkError.fromDioException(e);
    } catch (e) {
      throw NetworkError.fromException(e);
    }
  }

  /// Performs an asynchronous HTTP DELETE request.
  ///
  /// **Execution Pipeline: Future -> Response -> Data [T]**
  ///
  /// - **Future**: Asynchronous operation (similar to Kotlin `suspend` function).
  /// - **Response**: Dio [Response] wrapping `data`, `statusCode`, `headers`, and `requestOptions`.
  /// - **T**: Generic expected response payload type.
  /// - **[cancelToken]**: Optional [CancelToken] to abort the request.
  Future<Response<T>> delete<T>(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      return await _dio.delete<T>(
        path,
        data: data,
        queryParameters: queryParameters,
        options: options,
        cancelToken: cancelToken,
      );
    } on DioException catch (e) {
      throw NetworkError.fromDioException(e);
    } catch (e) {
      throw NetworkError.fromException(e);
    }
  }
}
