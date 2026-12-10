/// موديل يمثل استجابة المصادقة القادمة من API.
class AuthModel {
  final String message;
  final String token;
  final String userName;

  const AuthModel({
    required this.message,
    required this.token,
    required this.userName,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json) {
    return AuthModel(
      message: json['message'] as String? ?? '',
      token: json['token'] as String? ?? '',
      userName: json['userName'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'message': message, 'token': token, 'userName': userName};
  }
}
