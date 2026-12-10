import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../services/app_preferences_service.dart';
import '../../services/token_storage_service.dart';
import '../dialogs/app_confirm_dialog.dart';

class SettingsBottomSheet {
  SettingsBottomSheet._();

  static Future<void> show(BuildContext context) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => const _SettingsBottomSheetContent(),
    );
  }
}

class _SettingsBottomSheetContent extends StatefulWidget {
  const _SettingsBottomSheetContent();

  @override
  State<_SettingsBottomSheetContent> createState() =>
      _SettingsBottomSheetContentState();
}

class _SettingsBottomSheetContentState
    extends State<_SettingsBottomSheetContent> {
  final preferences = Get.find<AppPreferencesService>();
  final tokenStorage = Get.find<TokenStorageService>();

  Future<void> _changeLanguage(Locale locale) async {
    await preferences.changeLanguage(locale);

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _changeTheme(bool isDark) async {
    await preferences.changeTheme(isDark ? ThemeMode.dark : ThemeMode.light);

    if (mounted) {
      setState(() {});
    }
  }

  Future<void> _logout() async {
    final confirmed = await AppConfirmDialog.show(
      context: context,
      title: 'logout_title'.tr,
      message: 'logout_confirmation'.tr,
      cancelText: 'cancel'.tr,
      confirmText: 'logout'.tr,
    );

    if (confirmed != true || !mounted) return;

    Navigator.of(context).pop();

    await tokenStorage.clearAuthData();

    Get.offAllNamed(AppRoutes.login);
  }

  @override
  Widget build(BuildContext context) {
    final currentLocale = Get.locale ?? const Locale('en', 'US');
    final isArabic = currentLocale.languageCode == 'ar';
    final isDark = Get.isDarkMode;

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'settings'.tr,
              style: Theme.of(
                context,
              ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 16),

            // Language
            ListTile(
              leading: const Icon(Icons.language_rounded),
              title: Text('language'.tr),
              subtitle: DropdownButton<Locale>(
                value: isArabic
                    ? const Locale('ar', 'YE')
                    : const Locale('en', 'US'),
                isExpanded: true,
                underline: const SizedBox(),
                items: const [
                  DropdownMenuItem(
                    value: Locale('en', 'US'),
                    child: Text('English'),
                  ),
                  DropdownMenuItem(
                    value: Locale('ar', 'YE'),
                    child: Text('العربية'),
                  ),
                ],
                onChanged: (locale) {
                  if (locale != null) {
                    _changeLanguage(locale);
                  }
                },
              ),
            ),

            const Divider(),

            // Theme
            SwitchListTile(
              secondary: Icon(
                isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
              ),
              title: Text('theme'.tr),
              value: isDark,
              onChanged: _changeTheme,
            ),

            // Logout - authenticated users only
            if (tokenStorage.hasToken) ...[
              const Divider(),
              ListTile(
                leading: const Icon(Icons.logout_rounded, color: Colors.red),
                title: Text(
                  'logout'.tr,
                  style: const TextStyle(color: Colors.red),
                ),
                onTap: _logout,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
