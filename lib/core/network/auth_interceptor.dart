import 'dart:async';
import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/network/auth_token_storage.dart';
import 'package:sparko/core/utils/constants.dart';

class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokenStorage, {Dio? refreshDio})
    : _refreshDio =
          refreshDio ??
          Dio(
            BaseOptions(
              baseUrl: AppConstants.baseUrl,
              connectTimeout: AppConstants.apiTimeout,
              receiveTimeout: AppConstants.apiTimeout,
              headers: const <String, dynamic>{
                'Content-Type': 'application/json',
                'Accept': '*/*',
              },
            ),
          );

  final AuthTokenStorage _tokenStorage;
  final Dio _refreshDio;
  Dio? _dio;
  Future<String?>? _refreshOperation;

  void bindDio(Dio dio) {
    _dio = dio;
  }

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (_isAuthEndpoint(options.path)) {
      handler.next(options);
      return;
    }

    final accessToken = _tokenStorage.accessToken;
    if (accessToken != null && accessToken.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $accessToken';
    }
    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final statusCode = err.response?.statusCode;
    final requestOptions = err.requestOptions;

    if (statusCode != 401 ||
        requestOptions.extra['authRetry'] == true ||
        _isAuthEndpoint(requestOptions.path)) {
      handler.next(err);
      return;
    }

    final refreshedAccessToken = await _refreshAccessToken();
    final dio = _dio;
    if (refreshedAccessToken == null || dio == null) {
      await _tokenStorage.clear();
      sl<GlobalKey<NavigatorState>>().currentState?.pushNamedAndRemoveUntil(
        AppRoutes.login,
        (route) => false,
      );
      handler.next(err);
      return;
    }

    try {
      final response = await dio.fetch<dynamic>(
        _retryOptions(requestOptions, refreshedAccessToken),
      );
      handler.resolve(response);
    } on DioException catch (retryError) {
      handler.next(retryError);
    }
  }

  RequestOptions _retryOptions(RequestOptions options, String accessToken) {
    final headers = Map<String, dynamic>.from(options.headers);
    headers['Authorization'] = 'Bearer $accessToken';

    return options.copyWith(
      headers: headers,
      extra: <String, dynamic>{...options.extra, 'authRetry': true},
    );
  }

  Future<String?> _refreshAccessToken() {
    return _refreshOperation ??= _refreshAccessTokenOnce().whenComplete(() {
      _refreshOperation = null;
    });
  }

  Future<String?> _refreshAccessTokenOnce() async {
    final refreshToken = _tokenStorage.refreshToken;
    if (refreshToken == null || refreshToken.isEmpty) {
      await _tokenStorage.clear();
      return null;
    }

    if (_isRefreshTokenExpired()) {
      await _tokenStorage.clear();
      return null;
    }

    try {
      final response = await _refreshDio.post<dynamic>(
        '/api/auth/refresh-token',
        data: <String, dynamic>{'token': refreshToken},
      );
      final body = _normalizeResponseData(response.data);
      final envelope = body is Map<String, dynamic> ? body : null;
      final data = envelope?['data'];
      if (envelope?['isSuccess'] != true || data is! Map<String, dynamic>) {
        await _tokenStorage.clear();
        return null;
      }

      final accessToken =
          data['token'] as String? ?? data['accessToken'] as String?;
      if (accessToken == null || accessToken.isEmpty) {
        await _tokenStorage.clear();
        return null;
      }

      await _tokenStorage.saveTokens(
        accessToken: accessToken,
        refreshToken: data['refreshToken'] as String? ?? refreshToken,
        refreshTokenExpiration:
            data['refreshTokenExpiration'] as String? ??
            _tokenStorage.refreshTokenExpiration,
      );
      return accessToken;
    } on DioException {
      await _tokenStorage.clear();
      return null;
    }
  }

  bool _isRefreshTokenExpired() {
    final rawExpiration = _tokenStorage.refreshTokenExpiration;
    if (rawExpiration == null || rawExpiration.isEmpty) {
      return false;
    }
    final expiration = DateTime.tryParse(rawExpiration);
    if (expiration == null) {
      return false;
    }
    return !expiration.toUtc().isAfter(DateTime.now().toUtc());
  }

  bool _isAuthEndpoint(String path) {
    return path.contains('/api/auth/login') ||
        path.contains('/api/auth/refresh-token') ||
        path.contains('/api/auth/send-otp') ||
        path.contains('/api/auth/otp/verify') ||
        path.contains('/api/auth/forget-password') ||
        path.contains('/api/auth/reset-password');
  }

  dynamic _normalizeResponseData(dynamic data) {
    if (data is String) {
      return jsonDecode(data);
    }
    return data;
  }
}
