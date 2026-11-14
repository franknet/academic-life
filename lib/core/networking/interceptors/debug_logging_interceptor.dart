import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

/// Interceptor that logs HTTP requests, responses, and errors in debug mode.
class DebugLoggingInterceptor extends Interceptor {
  final bool isDebug;
  final void Function(String message)? logPrint;

  DebugLoggingInterceptor({
    this.isDebug = kDebugMode,
    this.logPrint,
  });

  void _print(String message) {
    if (!isDebug) return;
    if (logPrint != null) {
      logPrint!(message);
    } else {
      debugPrint(message);
    }
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (isDebug) {
      final buffer = StringBuffer();
      buffer.writeln('┌── [HTTP Request] ──────────────────────────');
      buffer.writeln('│ Method: ${options.method.toUpperCase()}');
      buffer.writeln('│ URL: ${options.uri}');
      if (options.headers.isNotEmpty) {
        buffer.writeln('│ Headers: ${_formatData(options.headers)}');
      }
      if (options.queryParameters.isNotEmpty) {
        buffer.writeln('│ QueryParameters: ${_formatData(options.queryParameters)}');
      }
      if (options.data != null) {
        buffer.writeln('│ Body: ${_formatData(options.data)}');
      }
      buffer.write('└── END [HTTP Request]');
      _print(buffer.toString());
    }
    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (isDebug) {
      final buffer = StringBuffer();
      buffer.writeln('┌── [HTTP Response] ─────────────────────────');
      buffer.writeln('│ Status: ${response.statusCode} ${response.statusMessage ?? ''}');
      buffer.writeln('│ URL: ${response.requestOptions.uri}');
      if (response.data != null) {
        buffer.writeln('│ Data: ${_formatData(response.data)}');
      }
      buffer.write('└── END [HTTP Response]');
      _print(buffer.toString());
    }
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (isDebug) {
      final buffer = StringBuffer();
      buffer.writeln('┌── [HTTP Error] ────────────────────────────');
      buffer.writeln('│ Type: ${err.type}');
      buffer.writeln('│ URL: ${err.requestOptions.uri}');
      buffer.writeln('│ Status: ${err.response?.statusCode}');
      buffer.writeln('│ Message: ${err.message}');
      if (err.response?.data != null) {
        buffer.writeln('│ Response Data: ${_formatData(err.response?.data)}');
      }
      buffer.write('└── END [HTTP Error]');
      _print(buffer.toString());
    }
    handler.next(err);
  }

  String _formatData(dynamic data) {
    if (data is Map || data is List) {
      try {
        const encoder = JsonEncoder.withIndent('  ');
        return encoder.convert(data);
      } catch (_) {
        return data.toString();
      }
    }
    return data.toString();
  }
}

