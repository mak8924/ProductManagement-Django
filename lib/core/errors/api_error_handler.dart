import 'package:dio/dio.dart';
import 'package:get/get.dart';

/// مسؤول عن معالجة أخطاء الاتصال والـ API.
class ApiErrorHandler {
  /// تحويل DioException إلى رسالة مترجمة.
  static String handleError(DioException error) {
    // معالجة أخطاء HTTP باستخدام رسائل مترجمة.
    if (error.type == DioExceptionType.badResponse) {
      final statusCode = error.response?.statusCode;

      switch (statusCode) {
        case 400:
        case 422:
          return 'bad_request_error'.tr;

        case 401:
          return 'unauthorized_error'.tr;

        case 403:
          return 'forbidden_error'.tr;

        case 404:
          return 'not_found_error'.tr;

        case 409:
          return 'bad_request_error'.tr;

        case 500:
        case 502:
        case 503:
        case 504:
          return 'server_error'.tr;

        default:
          return 'request_error'.tr;
      }
    }

    // معالجة أخطاء الاتصال.
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.transformTimeout:
        return 'connection_timeout_error'.tr;

      case DioExceptionType.connectionError:
        return 'connection_error'.tr;

      case DioExceptionType.cancel:
        return 'request_cancelled_error'.tr;

      case DioExceptionType.badCertificate:
        return 'certificate_error'.tr;

      case DioExceptionType.unknown:
        return 'unexpected_error'.tr;

      case DioExceptionType.badResponse:
        return 'request_error'.tr;
    }
  }
}
