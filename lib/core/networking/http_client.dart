import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

import 'http_exception.dart';
import 'http_request.dart';
import 'http_response.dart';
import 'interceptors/common_headers_interceptor.dart';
import 'interceptors/debug_logging_interceptor.dart';

export 'http_exception.dart';
export 'http_request.dart';
export 'http_response.dart';
export 'interceptors/common_headers_interceptor.dart';
export 'interceptors/debug_logging_interceptor.dart';

/// Abstract contract for making HTTP requests.
abstract class HttpClient {
  /// Sends an [HttpRequest] and returns an [HttpResponse].
  Future<HttpResponse<T>> request<T>(HttpRequest request);
}

/// Concrete implementation of [HttpClient] backed by Dio.
class HttpClientDio implements HttpClient {
  final Dio dio;

  HttpClientDio({
    Dio? dio,
    String? baseUrl,
    Duration connectTimeout = const Duration(seconds: 15),
    Duration receiveTimeout = const Duration(seconds: 15),
    Duration sendTimeout = const Duration(seconds: 15),
    Map<String, dynamic>? defaultHeaders,
    FutureOr<String?> Function()? tokenProvider,
    List<Interceptor>? additionalInterceptors,
    bool enableLogging = kDebugMode,
  }) : dio =
           dio ??
           Dio(
             BaseOptions(
               baseUrl: baseUrl ?? '',
               connectTimeout: connectTimeout,
               receiveTimeout: receiveTimeout,
               sendTimeout: sendTimeout,
             ),
           ) {
    this.dio.interceptors.addAll([
      CommonHeadersInterceptor(
        defaultHeaders: defaultHeaders,
        tokenProvider: tokenProvider,
      ),
      ...?additionalInterceptors,
      DebugLoggingInterceptor(isDebug: enableLogging),
    ]);
  }

  @override
  Future<HttpResponse<T>> request<T>(HttpRequest request) async {
    try {
      final response = await dio.request<T>(
        request.url,
        data: request.body,
        queryParameters: request.queryParameters,
        options: Options(method: request.method, headers: request.headers),
      );

      return HttpResponse<T>(
        data: response.data,
        statusCode: response.statusCode,
        statusMessage: response.statusMessage,
        headers: response.headers.map,
      );
    } on DioException catch (e) {
      throw _mapDioException(e);
    } catch (e) {
      if (e is HttpException) rethrow;
      throw HttpException(message: e.toString());
    }
  }

  HttpException _mapDioException(DioException error) {
    final uri = error.requestOptions.uri;
    final statusCode = error.response?.statusCode;
    final responseData = error.response?.data;

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return HttpTimeoutException(
          message: error.message ?? 'Connection timed out',
          uri: uri,
        );
      case DioExceptionType.connectionError:
        return HttpNetworkException(
          message: error.message ?? 'No network connection',
          uri: uri,
        );
      case DioExceptionType.badResponse:
        if (statusCode == 401) {
          return HttpUnauthorizedException(
            message: error.message ?? 'Unauthorized',
            data: responseData,
            uri: uri,
          );
        }
        if (statusCode == 403) {
          return HttpForbiddenException(
            message: error.message ?? 'Forbidden',
            data: responseData,
            uri: uri,
          );
        }
        if (statusCode == 404) {
          return HttpNotFoundException(
            message: error.message ?? 'Resource not found',
            data: responseData,
            uri: uri,
          );
        }
        if (statusCode != null && statusCode >= 500 && statusCode < 600) {
          return HttpServerException(
            message: error.message ?? 'Server error',
            statusCode: statusCode,
            data: responseData,
            uri: uri,
          );
        }
        return HttpException(
          message: error.message ?? 'Request failed with status: $statusCode',
          statusCode: statusCode,
          data: responseData,
          uri: uri,
        );
      case DioExceptionType.cancel:
        return HttpException(message: 'Request was cancelled', uri: uri);
      case DioExceptionType.badCertificate:
        return HttpException(message: 'Bad SSL certificate', uri: uri);
      case DioExceptionType.unknown:
        return HttpException(
          message: error.message ?? 'An unknown error occurred',
          uri: uri,
        );
    }
  }
}
