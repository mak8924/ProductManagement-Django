import 'package:dio/dio.dart';
import '../../../../core/network/dio_client.dart';
import '../models/auth_model.dart';
import '../models/login_request_model.dart';
import '../models/register_request_model.dart';

/// مصدر البيانات المسؤول عن الاتصال المباشر بخدمات المصادقة في API.
class AuthRemoteDataSource {
  final Dio _dio;

  AuthRemoteDataSource(DioClient dioClient) : _dio = dioClient.dio;

  /// إرسال طلب تسجيل الدخول واستقبال JWT Token.
  Future<AuthModel> login(LoginRequestModel request) async {
    final response = await _dio.post('/Auth/login', data: request.toJson());

    return AuthModel.fromJson(Map<String, dynamic>.from(response.data as Map));
  }

  /// إرسال طلب إنشاء حساب جديد.
  Future<String> register(RegisterRequestModel request) async {
    final response = await _dio.post('/Auth/register', data: request.toJson());

    final data = Map<String, dynamic>.from(response.data as Map);

    return data['message'] as String? ?? 'Registration successful.';
  }
}
