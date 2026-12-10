import 'package:dio/dio.dart';
import 'package:get/get.dart';
import '../../../../core/errors/api_error_handler.dart';
import '../../../../core/services/token_storage_service.dart';
import '../../data/models/login_request_model.dart';
import '../../data/models/register_request_model.dart';
import '../../domain/repositories/auth_repository.dart';

/// Controller مسؤول عن إدارة حالة المصادقة باستخدام GetX.
class AuthController extends GetxController {
  final AuthRepository _authRepository;
  final TokenStorageService _tokenStorage;

  AuthController(this._authRepository, this._tokenStorage);

  // حالة التحميل.
  final RxBool isLoading = false.obs;

  // رسالة الخطأ.
  final RxString errorMessage = ''.obs;

  // رسالة النجاح.
  final RxString successMessage = ''.obs;

  /// تسجيل الدخول.
  Future<bool> login({required String email, required String password}) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      successMessage.value = '';

      final result = await _authRepository.login(
        LoginRequestModel(email: email, password: password),
      );

      // التأكد من استلام JWT صالح.
      if (result.token.isEmpty) {
        errorMessage.value = 'لم يستلم التطبيق رمز الدخول من الخادم.';
        return false;
      }

      // حفظ بيانات الجلسة محلياً.
      await _tokenStorage.saveAccessToken(result.token);
      await _tokenStorage.saveUserEmail(email);
      await _tokenStorage.saveUserName(result.userName);

      successMessage.value = result.message;
      return true;
    } catch (error) {
      if (error is DioException) {
        errorMessage.value = ApiErrorHandler.handleError(error);
      } else {
        errorMessage.value = 'حدث خطأ غير متوقع أثناء تسجيل الدخول.';
      }
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// إنشاء حساب جديد.
  Future<bool> register({
    required String userName,
    required String email,
    required String password,
  }) async {
    try {
      isLoading.value = true;
      errorMessage.value = '';
      successMessage.value = '';

      final message = await _authRepository.register(
        RegisterRequestModel(
          userName: userName,
          email: email,
          password: password,
        ),
      );

      successMessage.value = message;
      return true;
    } catch (error) {
      if (error is DioException) {
        errorMessage.value = ApiErrorHandler.handleError(error);
      } else {
        errorMessage.value = 'حدث خطأ غير متوقع أثناء إنشاء الحساب.';
      }
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  /// تسجيل الخروج وحذف بيانات الجلسة.
  Future<void> logout() async {
    await _tokenStorage.clearAuthData();
    successMessage.value = '';
    errorMessage.value = '';
  }
}
