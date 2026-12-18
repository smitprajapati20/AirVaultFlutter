import 'package:air_vault_flutter/service/token_storage.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../constants/app_constants.dart';

/// Adds "Authorization: Bearer <token>" to every request when a token exists.
class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokens);
  final TokenStorage _tokens;

  @override
  Future<void> onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    final token = await _tokens.read();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}

Dio buildDio(TokenStorage tokens) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppConstants.apiBaseUrl,
      connectTimeout: AppConstants.timeout,
      receiveTimeout: AppConstants.timeout,
      sendTimeout: AppConstants.timeout,
      headers: {'Accept': 'application/json'},
    ),
  );

  dio.interceptors.add(AuthInterceptor(tokens));

  if (kDebugMode) {
    // Headers are off on purpose so the token never appears in logs.
    dio.interceptors.add(LogInterceptor(requestHeader: false, responseBody: false));
  }
  return dio;
}
