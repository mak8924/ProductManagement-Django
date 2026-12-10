import 'package:get/get.dart';

import '../../routes/app_routes.dart';
import 'token_storage_service.dart';

class SessionHandler {
  final TokenStorageService _tokenStorage;

  SessionHandler(this._tokenStorage);

  Future<void> handleUnauthorized() async {
    await _tokenStorage.clearAuthData();

    if (Get.currentRoute != AppRoutes.login &&
        Get.currentRoute != AppRoutes.register) {
      Get.offAllNamed(AppRoutes.login);
    }
  }
}
