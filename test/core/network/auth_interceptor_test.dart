import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sparko/core/network/auth_interceptor.dart';
import 'package:sparko/core/network/auth_token_storage.dart';

void main() {
  test('AuthInterceptor attaches bearer token when one is stored', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final preferences = await SharedPreferences.getInstance();
    final storage = AuthTokenStorage(preferences);
    await storage.saveAccessToken('access-token');

    final dio = Dio();
    final adapter = _CaptureHeadersAdapter();
    dio.httpClientAdapter = adapter;
    dio.interceptors.add(AuthInterceptor(storage));

    await dio.get<void>('https://example.com/profile');

    expect(adapter.headers['Authorization'], 'Bearer access-token');
  });

  test('AuthInterceptor refreshes token and retries once on 401', () async {
    SharedPreferences.setMockInitialValues(<String, Object>{});
    final preferences = await SharedPreferences.getInstance();
    final storage = AuthTokenStorage(preferences);
    await storage.saveTokens(
      accessToken: 'expired-access',
      refreshToken: 'refresh-token',
      refreshTokenExpiration: DateTime.now()
          .add(const Duration(days: 1))
          .toIso8601String(),
    );

    final refreshDio = Dio();
    refreshDio.httpClientAdapter = _RefreshAdapter();

    final dio = Dio();
    final adapter = _RetryAfterRefreshAdapter();
    dio.httpClientAdapter = adapter;

    final interceptor = AuthInterceptor(storage, refreshDio: refreshDio);
    interceptor.bindDio(dio);
    dio.interceptors.add(interceptor);

    final response = await dio.get<void>('https://example.com/profile');

    expect(response.statusCode, 200);
    expect(adapter.fetchCount, 2);
    expect(adapter.firstAuthorization, 'Bearer expired-access');
    expect(adapter.secondAuthorization, 'Bearer fresh-access');
    expect(storage.accessToken, 'fresh-access');
    expect(storage.refreshToken, 'fresh-refresh');
  });
}

class _CaptureHeadersAdapter implements HttpClientAdapter {
  Map<String, dynamic> headers = const <String, dynamic>{};

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    headers = Map<String, dynamic>.from(options.headers);
    return ResponseBody.fromString('{}', 200);
  }
}

class _RetryAfterRefreshAdapter implements HttpClientAdapter {
  int fetchCount = 0;
  String? firstAuthorization;
  String? secondAuthorization;

  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    fetchCount += 1;
    if (fetchCount == 1) {
      firstAuthorization = options.headers['Authorization'] as String?;
      return ResponseBody.fromString('Unauthorized', 401);
    }

    secondAuthorization = options.headers['Authorization'] as String?;
    return ResponseBody.fromString('{}', 200);
  }
}

class _RefreshAdapter implements HttpClientAdapter {
  @override
  void close({bool force = false}) {}

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<List<int>>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    return ResponseBody.fromString(
      '''
{
  "isSuccess": true,
  "message": "ok",
  "data": {
    "accessToken": "fresh-access",
    "refreshToken": "fresh-refresh",
    "refreshTokenExpiration": "${DateTime.now().add(const Duration(days: 1)).toIso8601String()}"
  },
  "errors": [],
  "statusCode": 200,
  "errorCode": null
}
''',
      200,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }
}
