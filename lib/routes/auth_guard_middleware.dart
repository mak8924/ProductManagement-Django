import 'package:flutter/widgets.dart';
import 'package:get/get.dart';

import '../core/services/token_storage_service.dart';
import 'app_routes.dart';

/// Middleware لحماية الصفحات التي تتطلب تسجيل الدخول.
class AuthGuardMiddleware extends GetMiddleware {
  @override
  RouteSettings? redirect(String? route) {
    final tokenStorage = Get.find<TokenStorageService>();

    if (!tokenStorage.hasToken) {
      return const RouteSettings(name: AppRoutes.login);
    }

    return null;
  }
}
