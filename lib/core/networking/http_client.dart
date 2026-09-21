abstract class HttpClient {
  Future<String> get(String url);
}

class HttpClientDio implements HttpClient {
  @override
  Future<String> get(String url) async {
    // Implement the GET request using Dio or any other HTTP client library
    // For example, using Dio:
    // final response = await Dio().get(url);
    // return response.data.toString();
    throw UnimplementedError('GET request not implemented');
  }
}
