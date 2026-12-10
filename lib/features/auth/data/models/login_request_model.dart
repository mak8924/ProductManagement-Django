/// موديل بيانات طلب تسجيل الدخول.
class LoginRequestModel {
  final String email;
  final String password;

  const LoginRequestModel({required this.email, required this.password});

  /// تحويل بيانات تسجيل الدخول إلى JSON لإرسالها إلى API.
  Map<String, dynamic> toJson() {
    return {'email': email, 'password': password};
  }
}
