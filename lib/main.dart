import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'core/locale/app_translations.dart';
import 'core/services/app_preferences_service.dart';
import 'core/services/initial_binding.dart';
import 'core/services/token_storage_service.dart';
import 'core/theme/app_theme.dart';
import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await GetStorage.init();

  InitialBinding().dependencies();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final tokenStorage = Get.find<TokenStorageService>();
    final preferences = Get.find<AppPreferencesService>();

    final initialRoute = tokenStorage.hasToken
        ? AppRoutes.dashboard
        : AppRoutes.login;

    return GetMaterialApp(
      title: 'Product Management',
      debugShowCheckedModeBanner: false,

      // Routes
      initialRoute: initialRoute,
      getPages: AppPages.pages,

      // Localization
      translations: AppTranslations(),
      locale: preferences.savedLocale,
      fallbackLocale: const Locale('en', 'US'),

      // Themes
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: preferences.savedThemeMode,
    );
  }
}
