import 'package:academic_life/core/networking/http_client.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';

class FakeRequestHandler extends RequestInterceptorHandler {
  @override
  void next(RequestOptions requestOptions) {}
}

class FakeResponseHandler extends ResponseInterceptorHandler {
  @override
  void next(Response response) {}
}

class FakeErrorHandler extends ErrorInterceptorHandler {
  @override
  void next(DioException err) {}
}

void main() {
  group('HttpRequest and subclasses', () {
    test('DefaultHttpRequest preserves all properties', () {
      const request = DefaultHttpRequest(
        url: 'https://api.example.com/test',
        method: HttpMethod.post,
        body: {'key': 'value'},
        headers: {'Custom': 'Header'},
        queryParameters: {'q': '1'},
      );

      expect(request.url, 'https://api.example.com/test');
      expect(request.method, 'POST');
      expect(request.body, {'key': 'value'});
      expect(request.headers, {'Custom': 'Header'});
      expect(request.queryParameters, {'q': '1'});
    });

    test('HttpGetRequest creates GET request with queryParameters and headers', () {
      const request = HttpGetRequest(
        url: '/users',
        headers: {'X-Custom': 'Value'},
        queryParameters: {'page': 1},
      );

      expect(request.url, '/users');
      expect(request.method, 'GET');
      expect(request.body, isNull);
      expect(request.headers, {'X-Custom': 'Value'});
      expect(request.queryParameters, {'page': 1});
    });

    test('HttpPostRequest creates POST request with body', () {
      const request = HttpPostRequest(
        url: '/users',
        body: {'name': 'John'},
      );

      expect(request.url, '/users');
      expect(request.method, 'POST');
      expect(request.body, {'name': 'John'});
    });

    test('HttpPutRequest creates PUT request with body', () {
      const request = HttpPutRequest(
        url: '/users/1',
        body: {'name': 'Jane'},
      );

      expect(request.url, '/users/1');
      expect(request.method, 'PUT');
      expect(request.body, {'name': 'Jane'});
    });

    test('HttpDeleteRequest creates DELETE request', () {
      const request = HttpDeleteRequest(url: '/users/1');

      expect(request.url, '/users/1');
      expect(request.method, 'DELETE');
    });

    test('HttpPatchRequest creates PATCH request', () {
      const request = HttpPatchRequest(
        url: '/users/1',
        body: {'active': true},
      );

      expect(request.url, '/users/1');
      expect(request.method, 'PATCH');
      expect(request.body, {'active': true});
    });
  });

  group('HttpResponse', () {
    test('isSuccessful returns true for 2xx status codes', () {
      const response200 = HttpResponse(statusCode: 200, data: 'OK');
      const response201 = HttpResponse(statusCode: 201, data: 'Created');
      const response204 = HttpResponse(statusCode: 204);

      expect(response200.isSuccessful, isTrue);
      expect(response201.isSuccessful, isTrue);
      expect(response204.isSuccessful, isTrue);
    });

    test('isSuccessful returns false for non-2xx status codes or null', () {
      const response400 = HttpResponse(statusCode: 400);
      const response404 = HttpResponse(statusCode: 404);
      const response500 = HttpResponse(statusCode: 500);
      const responseNull = HttpResponse();

      expect(response400.isSuccessful, isFalse);
      expect(response404.isSuccessful, isFalse);
      expect(response500.isSuccessful, isFalse);
      expect(responseNull.isSuccessful, isFalse);
    });
  });

  group('CommonHeadersInterceptor', () {
    test('injects default content-type and accept headers into request', () async {
      final dio = Dio();
      RequestOptions? interceptedOptions;

      dio.interceptors.addAll([
        CommonHeadersInterceptor(),
        InterceptorsWrapper(
          onRequest: (options, handler) {
            interceptedOptions = options;
            handler.resolve(
              Response(requestOptions: options, statusCode: 200),
            );
          },
        ),
      ]);

      await dio.get('/test');

      expect(interceptedOptions, isNotNull);
      expect(
        interceptedOptions!.headers['Content-Type'],
        'application/json; charset=utf-8',
      );
      expect(
        interceptedOptions!.headers['Accept'],
        'application/json',
      );
    });

    test('injects defaultHeaders and authorization token from tokenProvider', () async {
      final dio = Dio();
      RequestOptions? interceptedOptions;

      dio.interceptors.addAll([
        CommonHeadersInterceptor(
          defaultHeaders: {'X-Client-App': 'AcademicLife'},
          tokenProvider: () async => 'jwt_secret_token_123',
        ),
        InterceptorsWrapper(
          onRequest: (options, handler) {
            interceptedOptions = options;
            handler.resolve(
              Response(requestOptions: options, statusCode: 200),
            );
          },
        ),
      ]);

      await dio.get('/protected');

      expect(interceptedOptions, isNotNull);
      expect(interceptedOptions!.headers['X-Client-App'], 'AcademicLife');
      expect(
        interceptedOptions!.headers['Authorization'],
        'Bearer jwt_secret_token_123',
      );
    });
  });

  group('DebugLoggingInterceptor', () {
    test('logs requests, responses, and errors when isDebug is true', () {
      final logs = <String>[];
      final interceptor = DebugLoggingInterceptor(
        isDebug: true,
        logPrint: logs.add,
      );

      final reqOptions = RequestOptions(
        path: '/test',
        method: 'GET',
        headers: {'Accept': 'application/json'},
      );

      interceptor.onRequest(reqOptions, FakeRequestHandler());
      expect(logs.any((l) => l.contains('[HTTP Request]')), isTrue);
      expect(logs.any((l) => l.contains('GET')), isTrue);

      final response = Response(
        requestOptions: reqOptions,
        statusCode: 200,
        data: {'ok': true},
      );

      interceptor.onResponse(response, FakeResponseHandler());
      expect(logs.any((l) => l.contains('[HTTP Response]')), isTrue);
      expect(logs.any((l) => l.contains('200')), isTrue);

      final error = DioException(
        requestOptions: reqOptions,
        type: DioExceptionType.connectionTimeout,
        message: 'Timeout occurred',
      );

      interceptor.onError(error, FakeErrorHandler());
      expect(logs.any((l) => l.contains('[HTTP Error]')), isTrue);
      expect(logs.any((l) => l.contains('Timeout occurred')), isTrue);
    });

    test('does not log when isDebug is false', () {
      final logs = <String>[];
      final interceptor = DebugLoggingInterceptor(
        isDebug: false,
        logPrint: logs.add,
      );

      final reqOptions = RequestOptions(path: '/test');
      interceptor.onRequest(reqOptions, FakeRequestHandler());
      interceptor.onResponse(
        Response(requestOptions: reqOptions, statusCode: 200),
        FakeResponseHandler(),
      );
      interceptor.onError(
        DioException(requestOptions: reqOptions),
        FakeErrorHandler(),
      );

      expect(logs, isEmpty);
    });
  });

  group('HttpClientDio', () {
    test('registers default interceptors upon creation', () {
      final client = HttpClientDio(enableLogging: false);

      expect(
        client.dio.interceptors.any((i) => i is CommonHeadersInterceptor),
        isTrue,
      );
      expect(
        client.dio.interceptors.any((i) => i is DebugLoggingInterceptor),
        isTrue,
      );
    });

    test('maps 401 response to HttpUnauthorizedException', () async {
      final dio = Dio();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            handler.reject(
              DioException(
                requestOptions: options,
                response: Response(
                  requestOptions: options,
                  statusCode: 401,
                  data: {'error': 'Unauthorized'},
                ),
                type: DioExceptionType.badResponse,
              ),
            );
          },
        ),
      );

      final client = HttpClientDio(dio: dio, enableLogging: false);

      expect(
        () => client.request(const HttpGetRequest(url: '/protected')),
        throwsA(isA<HttpUnauthorizedException>()),
      );
    });

    test('maps 403 response to HttpForbiddenException', () async {
      final dio = Dio();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            handler.reject(
              DioException(
                requestOptions: options,
                response: Response(
                  requestOptions: options,
                  statusCode: 403,
                  data: {'error': 'Forbidden'},
                ),
                type: DioExceptionType.badResponse,
              ),
            );
          },
        ),
      );

      final client = HttpClientDio(dio: dio, enableLogging: false);

      expect(
        () => client.request(const HttpGetRequest(url: '/forbidden')),
        throwsA(isA<HttpForbiddenException>()),
      );
    });

    test('maps 404 response to HttpNotFoundException', () async {
      final dio = Dio();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            handler.reject(
              DioException(
                requestOptions: options,
                response: Response(
                  requestOptions: options,
                  statusCode: 404,
                  data: {'error': 'Not Found'},
                ),
                type: DioExceptionType.badResponse,
              ),
            );
          },
        ),
      );

      final client = HttpClientDio(dio: dio, enableLogging: false);

      expect(
        () => client.request(const HttpGetRequest(url: '/not-found')),
        throwsA(isA<HttpNotFoundException>()),
      );
    });

    test('maps 500 response to HttpServerException', () async {
      final dio = Dio();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            handler.reject(
              DioException(
                requestOptions: options,
                response: Response(
                  requestOptions: options,
                  statusCode: 500,
                  data: {'error': 'Server error'},
                ),
                type: DioExceptionType.badResponse,
              ),
            );
          },
        ),
      );

      final client = HttpClientDio(dio: dio, enableLogging: false);

      expect(
        () => client.request(const HttpGetRequest(url: '/server-error')),
        throwsA(isA<HttpServerException>()),
      );
    });

    test('maps timeout to HttpTimeoutException', () async {
      final dio = Dio();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            handler.reject(
              DioException(
                requestOptions: options,
                type: DioExceptionType.connectionTimeout,
                message: 'Connection timed out',
              ),
            );
          },
        ),
      );

      final client = HttpClientDio(dio: dio, enableLogging: false);

      expect(
        () => client.request(const HttpGetRequest(url: '/timeout')),
        throwsA(isA<HttpTimeoutException>()),
      );
    });

    test('successful request returns HttpResponse with response data', () async {
      final dio = Dio();
      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            handler.resolve(
              Response(
                requestOptions: options,
                statusCode: 200,
                data: {'message': 'success'},
                headers: Headers.fromMap({
                  'content-type': ['application/json'],
                }),
              ),
            );
          },
        ),
      );

      final client = HttpClientDio(dio: dio, enableLogging: false);
      final response = await client.request<Map<String, dynamic>>(
        const HttpGetRequest(url: '/success'),
      );

      expect(response.statusCode, 200);
      expect(response.isSuccessful, isTrue);
      expect(response.data?['message'], 'success');
      expect(response.headers?['content-type'], ['application/json']);
    });

    test('request method executes different request types correctly', () async {
      final dio = Dio();
      final capturedMethods = <String>[];

      dio.interceptors.add(
        InterceptorsWrapper(
          onRequest: (options, handler) {
            capturedMethods.add(options.method);
            handler.resolve(Response(requestOptions: options, statusCode: 200));
          },
        ),
      );

      final client = HttpClientDio(dio: dio, enableLogging: false);

      await client.request(const HttpGetRequest(url: '/test'));
      await client.request(const HttpPostRequest(url: '/test', body: {'a': 1}));
      await client.request(const HttpPutRequest(url: '/test', body: {'b': 2}));
      await client.request(const HttpDeleteRequest(url: '/test'));
      await client.request(const HttpPatchRequest(url: '/test', body: {'c': 3}));

      expect(capturedMethods, ['GET', 'POST', 'PUT', 'DELETE', 'PATCH']);
    });
  });
}
