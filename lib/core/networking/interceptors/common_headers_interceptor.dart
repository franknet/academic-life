import 'dart:async';
import 'package:dio/dio.dart';

/// Interceptor that injects common headers into outgoing requests.
class CommonHeadersInterceptor extends Interceptor {
  final Map<String, dynamic>? defaultHeaders;
  final FutureOr<String?> Function()? tokenProvider;

  CommonHeadersInterceptor({
    this.defaultHeaders,
    this.tokenProvider,
  });

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers.putIfAbsent(
      'Content-Type',
      () => 'application/json; charset=utf-8',
    );
    options.headers.putIfAbsent(
      'Accept',
      () => 'application/json',
    );

    if (defaultHeaders != null) {
      options.headers.addAll(defaultHeaders!);
    }

    if (tokenProvider != null) {
      try {
        final token = await tokenProvider!();
        if (token != null && token.isNotEmpty) {
          options.headers['Authorization'] = 'Bearer $token';
        }
      } catch (_) {
        // Continue request even if token resolution encounters an issue
      }
    }

    handler.next(options);
  }
}

