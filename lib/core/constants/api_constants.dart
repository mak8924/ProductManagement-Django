/// إعدادات الاتصال بالـ API.
class ApiConstants {
  // رابط API المنشور على RunASP.
  static const String baseUrl = 'https://products-api.runasp.net/api';

  // مهلة الاتصال والاستجابة.
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
