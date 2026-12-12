import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTypography {
  AppTypography._();

  static const TextStyle pageTitle = TextStyle(
    fontFamily: 'Georgia',
    fontSize: 24,
    fontWeight: FontWeight.w500,
    color: AppColors.darkText,
  );

  static const TextStyle sectionTitle = TextStyle(
    fontFamily: 'Georgia',
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.darkText,
  );

  static const TextStyle kpiValue = TextStyle(
    fontFamily: 'Georgia',
    fontSize: 26,
    fontWeight: FontWeight.w500,
    color: AppColors.darkText,
  );

  static const TextStyle body = TextStyle(
    fontSize: 14,
    color: AppColors.darkText,
  );

  static const TextStyle muted = TextStyle(
    fontSize: 12,
    color: AppColors.mutedText,
  );
}