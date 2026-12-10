import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../settings/settings_bottom_sheet.dart';

class SettingsButton extends StatelessWidget {
  const SettingsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'settings'.tr,
      icon: const Icon(Icons.settings_rounded),
      onPressed: () {
        SettingsBottomSheet.show(context);
      },
    );
  }
}
