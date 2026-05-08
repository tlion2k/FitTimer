import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTextStyles {
  static const timer = TextStyle(
    fontSize: 96,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
    letterSpacing: -2,
  );

  static const timerMedium = TextStyle(
    fontSize: 64,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const title = TextStyle(
    fontSize: 32,
    fontWeight: FontWeight.bold,
    color: AppColors.textPrimary,
  );

  static const subtitle = TextStyle(
    fontSize: 18,
    color: AppColors.textSecondary,
  );

  static const stateLabel = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    letterSpacing: 3,
    color: Colors.white,
  );

  static const body = TextStyle(
    fontSize: 16,
    color: AppColors.textPrimary,
  );
}
