/// إعدادات الاتصال بالـ API.
class ApiConstants {
  // رابط Django المحلي أثناء التطوير والاختبار.
  static const String baseUrl = 'http://127.0.0.1:8000/api';

  // مهلة الاتصال والاستجابة.
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
