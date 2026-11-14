/// Represents standard HTTP methods.
abstract class HttpMethod {
  static const String get = 'GET';
  static const String post = 'POST';
  static const String put = 'PUT';
  static const String delete = 'DELETE';
  static const String patch = 'PATCH';
  static const String head = 'HEAD';
}

/// Abstract base class for HTTP requests.
abstract class HttpRequest {
  final String url;
  final String method;
  final dynamic body;
  final Map<String, dynamic>? headers;
  final Map<String, dynamic>? queryParameters;

  const HttpRequest({
    required this.url,
    required this.method,
    this.body,
    this.headers,
    this.queryParameters,
  });
}

/// Default concrete implementation of [HttpRequest].
class DefaultHttpRequest extends HttpRequest {
  const DefaultHttpRequest({
    required super.url,
    required super.method,
    super.body,
    super.headers,
    super.queryParameters,
  });
}

/// Convenience request for HTTP GET.
class HttpGetRequest extends HttpRequest {
  const HttpGetRequest({
    required super.url,
    super.headers,
    super.queryParameters,
  }) : super(method: HttpMethod.get);
}

/// Convenience request for HTTP POST.
class HttpPostRequest extends HttpRequest {
  const HttpPostRequest({
    required super.url,
    super.body,
    super.headers,
    super.queryParameters,
  }) : super(method: HttpMethod.post);
}

/// Convenience request for HTTP PUT.
class HttpPutRequest extends HttpRequest {
  const HttpPutRequest({
    required super.url,
    super.body,
    super.headers,
    super.queryParameters,
  }) : super(method: HttpMethod.put);
}

/// Convenience request for HTTP DELETE.
class HttpDeleteRequest extends HttpRequest {
  const HttpDeleteRequest({
    required super.url,
    super.body,
    super.headers,
    super.queryParameters,
  }) : super(method: HttpMethod.delete);
}

/// Convenience request for HTTP PATCH.
class HttpPatchRequest extends HttpRequest {
  const HttpPatchRequest({
    required super.url,
    super.body,
    super.headers,
    super.queryParameters,
  }) : super(method: HttpMethod.patch);
}

