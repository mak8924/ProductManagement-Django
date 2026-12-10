import '../../data/models/auth_model.dart';
import '../../data/models/login_request_model.dart';
import '../../data/models/register_request_model.dart';

/// عقد يحدد العمليات المطلوبة في نظام المصادقة.
abstract class AuthRepository {
  /// تسجيل الدخول وإرجاع بيانات المصادقة.
  Future<AuthModel> login(LoginRequestModel request);

  /// إنشاء حساب جديد وإرجاع رسالة نجاح.
  Future<String> register(RegisterRequestModel request);
}
