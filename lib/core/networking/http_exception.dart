/// Base exception for all HTTP-related failures.
class HttpException implements Exception {
  final String message;
  final int? statusCode;
  final dynamic data;
  final Uri? uri;

  const HttpException({
    required this.message,
    this.statusCode,
    this.data,
    this.uri,
  });

  @override
  String toString() =>
      'HttpException(statusCode: $statusCode, message: $message, uri: $uri)';
}

/// Exception thrown when there is a network connectivity failure.
class HttpNetworkException extends HttpException {
  const HttpNetworkException({
    super.message = 'No internet connection or network failure',
    super.uri,
  });
}

/// Exception thrown when a request times out (connect, receive, or send).
class HttpTimeoutException extends HttpException {
  const HttpTimeoutException({
    super.message = 'Request connection or response timed out',
    super.statusCode = 408,
    super.uri,
  });
}

/// Exception thrown for HTTP 401 Unauthorized errors.
class HttpUnauthorizedException extends HttpException {
  const HttpUnauthorizedException({
    super.message = 'Unauthorized access',
    super.statusCode = 401,
    super.data,
    super.uri,
  });
}

/// Exception thrown for HTTP 403 Forbidden errors.
class HttpForbiddenException extends HttpException {
  const HttpForbiddenException({
    super.message = 'Forbidden access',
    super.statusCode = 403,
    super.data,
    super.uri,
  });
}

/// Exception thrown for HTTP 404 Not Found errors.
class HttpNotFoundException extends HttpException {
  const HttpNotFoundException({
    super.message = 'Requested resource not found',
    super.statusCode = 404,
    super.data,
    super.uri,
  });
}

/// Exception thrown for HTTP 5xx Server errors.
class HttpServerException extends HttpException {
  const HttpServerException({
    super.message = 'Internal server error occurred',
    super.statusCode = 500,
    super.data,
    super.uri,
  });
}

