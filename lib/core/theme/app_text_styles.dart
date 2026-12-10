import 'package:flutter/material.dart';

import 'app_colors.dart';

class AppTextStyles {
  AppTextStyles._();

  // =========================
  // Dark Theme Text Styles
  // =========================

  static const TextStyle darkHeading = TextStyle(
    color: AppColors.darkText,
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle darkTitle = TextStyle(
    color: AppColors.darkText,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle darkBody = TextStyle(
    color: AppColors.darkText,
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle darkSubtitle = TextStyle(
    color: AppColors.darkMutedText,
    fontSize: 13,
    fontWeight: FontWeight.normal,
  );

  // =========================
  // Light Theme Text Styles
  // =========================

  static const TextStyle lightHeading = TextStyle(
    color: AppColors.lightText,
    fontSize: 28,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle lightTitle = TextStyle(
    color: AppColors.lightText,
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle lightBody = TextStyle(
    color: AppColors.lightText,
    fontSize: 14,
    fontWeight: FontWeight.normal,
  );

  static const TextStyle lightSubtitle = TextStyle(
    color: AppColors.lightMutedText,
    fontSize: 13,
    fontWeight: FontWeight.normal,
  );
}
