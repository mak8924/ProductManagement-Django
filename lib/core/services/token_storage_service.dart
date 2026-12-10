import 'package:get_storage/get_storage.dart';

/// خدمة مسؤولة عن تخزين واسترجاع بيانات المصادقة محلياً.
class TokenStorageService {
  // كائن التخزين المحلي.
  final GetStorage _storage = GetStorage();

  // مفاتيح البيانات المخزنة.
  static const String _accessTokenKey = 'accessToken';
  static const String _refreshTokenKey = 'refreshToken';
  static const String _userEmailKey = 'userEmail';
  static const String _userNameKey = 'userName';

  /// حفظ Access Token.
  Future<void> saveAccessToken(String token) async {
    await _storage.write(_accessTokenKey, token);
  }

  /// استرجاع Access Token.
  String? get accessToken {
    return _storage.read<String>(_accessTokenKey);
  }

  /// حفظ Refresh Token.
  Future<void> saveRefreshToken(String? token) async {
    await _storage.write(_refreshTokenKey, token);
  }

  /// استرجاع Refresh Token.
  String? get refreshToken {
    return _storage.read<String>(_refreshTokenKey);
  }

  /// حفظ البريد الإلكتروني.
  Future<void> saveUserEmail(String email) async {
    await _storage.write(_userEmailKey, email);
  }

  /// استرجاع البريد الإلكتروني.
  String? get userEmail {
    return _storage.read<String>(_userEmailKey);
  }

  /// حفظ اسم المستخدم.
  Future<void> saveUserName(String userName) async {
    await _storage.write(_userNameKey, userName);
  }

  /// استرجاع اسم المستخدم.
  String? get userName {
    return _storage.read<String>(_userNameKey);
  }

  /// التحقق من وجود Access Token.
  bool get hasToken {
    return accessToken != null && accessToken!.isNotEmpty;
  }

  /// حذف جميع بيانات تسجيل الدخول عند تسجيل الخروج.
  Future<void> clearAuthData() async {
    await _storage.remove(_accessTokenKey);
    await _storage.remove(_refreshTokenKey);
    await _storage.remove(_userEmailKey);
    await _storage.remove(_userNameKey);
  }
}
