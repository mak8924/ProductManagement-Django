/// إعدادات الاتصال بالـ API.
class ApiConstants {
  // رابط Django المستضاف على Vercel.
  static const String baseUrl =
      'https://product-management-pqm26300g-mak-8924.vercel.app/api';

  // مهلة الاتصال والاستجابة.
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}