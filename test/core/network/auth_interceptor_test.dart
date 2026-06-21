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
