import 'package:dio/dio.dart';

import '../services/token_storage_service.dart';
import '../services/session_handler.dart';

class AuthInterceptor extends Interceptor {
  final TokenStorageService _tokenStorage;
  final SessionHandler _sessionHandler;

  AuthInterceptor(this._tokenStorage, this._sessionHandler);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final token = _tokenStorage.accessToken;

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final path = err.requestOptions.path.toLowerCase();

    final isAuthRequest =
        path.contains('/auth/login') || path.contains('/auth/register');

    if (err.response?.statusCode == 401 && !isAuthRequest) {
      await _sessionHandler.handleUnauthorized();
    }

    handler.next(err);
  }
}
