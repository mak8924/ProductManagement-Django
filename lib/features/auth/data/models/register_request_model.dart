/// موديل بيانات طلب إنشاء حساب جديد.
class RegisterRequestModel {
  final String userName;
  final String email;
  final String password;

  const RegisterRequestModel({
    required this.userName,
    required this.email,
    required this.password,
  });

  /// تحويل بيانات التسجيل إلى JSON لإرسالها إلى API.
  Map<String, dynamic> toJson() {
    return {'userName': userName, 'email': email, 'password': password};
  }
}
