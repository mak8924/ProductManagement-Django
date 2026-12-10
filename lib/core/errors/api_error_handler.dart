import 'package:dio/dio.dart';
import 'package:get/get.dart';

/// مسؤول عن معالجة أخطاء الاتصال والـ API.
class ApiErrorHandler {
  /// تحويل DioException إلى رسالة مترجمة.
  static String handleError(DioException error) {
    // إذا أعاد الخادم رسالة خطأ بصيغة ProblemDetails.
    final responseData = error.response?.data;

    if (responseData is Map<String, dynamic>) {
      final detail = responseData['detail'];
      final title = responseData['title'];
      final message = responseData['message'];

      if (detail is String && detail.isNotEmpty) {
        return detail;
      }

      if (message is String && message.isNotEmpty) {
        return message;
      }

      if (title is String && title.isNotEmpty) {
        return title;
      }
    }

    // معالجة أخطاء الاتصال باستخدام مفاتيح الترجمة.
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return 'connection_timeout_error'.tr;

      case DioExceptionType.connectionError:
        return 'connection_error'.tr;

      case DioExceptionType.badResponse:
        final statusCode = error.response?.statusCode;

        switch (statusCode) {
          case 400:
            return 'bad_request_error'.tr;
          case 401:
            return 'unauthorized_error'.tr;
          case 403:
            return 'forbidden_error'.tr;
          case 404:
            return 'not_found_error'.tr;
          case 500:
            return 'server_error'.tr;
          default:
            return 'request_error'.tr;
        }

      case DioExceptionType.cancel:
        return 'request_cancelled_error'.tr;

      case DioExceptionType.badCertificate:
        return 'certificate_error'.tr;

      case DioExceptionType.unknown:
        return 'unexpected_error'.tr;
    }
  }
}
