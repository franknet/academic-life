/// Encapsulates the response from an HTTP request.
class HttpResponse<T> {
  final T? data;
  final int? statusCode;
  final String? statusMessage;
  final Map<String, List<String>>? headers;

  const HttpResponse({
    this.data,
    this.statusCode,
    this.statusMessage,
    this.headers,
  });

  /// Returns true if status code indicates success (2xx).
  bool get isSuccessful =>
      statusCode != null && statusCode! >= 200 && statusCode! < 300;

  @override
  String toString() =>
      'HttpResponse(statusCode: $statusCode, statusMessage: $statusMessage, data: $data)';
}

