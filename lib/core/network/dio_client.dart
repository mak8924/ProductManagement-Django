import 'package:dio/dio.dart';

import '../constants/api_constants.dart';
import '../services/token_storage_service.dart';
import '../services/session_handler.dart';
import 'auth_interceptor.dart';

class DioClient {
  late final Dio dio;

  DioClient(TokenStorageService tokenStorage, SessionHandler sessionHandler) {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: ApiConstants.connectionTimeout,
        receiveTimeout: ApiConstants.receiveTimeout,
        headers: {
          'Accept': 'application/json',
          'Content-Type': 'application/json',
        },
      ),
    );

    dio.interceptors.add(AuthInterceptor(tokenStorage, sessionHandler));

    dio.interceptors.add(
      LogInterceptor(
        request: true,
        requestHeader: false,
        requestBody: false,
        responseHeader: false,
        responseBody: true,
        error: true,
      ),
    );
  }
}
