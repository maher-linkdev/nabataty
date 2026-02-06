import 'package:flutter/material.dart';

import '../constants/app_font_size.dart';
import '../constants/app_font_weight.dart';

abstract class AppTextTheme {
  static TextTheme get textTheme => const TextTheme(
        displayLarge: TextStyle(
          fontSize: AppFontSize.displayLarge,
          fontWeight: AppFontWeight.regular,
        ),
        displayMedium: TextStyle(
          fontSize: AppFontSize.displayMedium,
          fontWeight: AppFontWeight.regular,
        ),
        displaySmall: TextStyle(
          fontSize: AppFontSize.displaySmall,
          fontWeight: AppFontWeight.regular,
        ),
        headlineLarge: TextStyle(
          fontSize: AppFontSize.headlineLarge,
          fontWeight: AppFontWeight.bold,
        ),
        headlineMedium: TextStyle(
          fontSize: AppFontSize.headlineMedium,
          fontWeight: AppFontWeight.bold,
        ),
        headlineSmall: TextStyle(
          fontSize: AppFontSize.headlineSmall,
          fontWeight: AppFontWeight.semiBold,
        ),
        titleLarge: TextStyle(
          fontSize: AppFontSize.titleLarge,
          fontWeight: AppFontWeight.semiBold,
        ),
        titleMedium: TextStyle(
          fontSize: AppFontSize.titleMedium,
          fontWeight: AppFontWeight.medium,
        ),
        titleSmall: TextStyle(
          fontSize: AppFontSize.titleSmall,
          fontWeight: AppFontWeight.medium,
        ),
        bodyLarge: TextStyle(
          fontSize: AppFontSize.bodyLarge,
          fontWeight: AppFontWeight.regular,
        ),
        bodyMedium: TextStyle(
          fontSize: AppFontSize.bodyMedium,
          fontWeight: AppFontWeight.regular,
        ),
        bodySmall: TextStyle(
          fontSize: AppFontSize.bodySmall,
          fontWeight: AppFontWeight.regular,
        ),
        labelLarge: TextStyle(
          fontSize: AppFontSize.labelLarge,
          fontWeight: AppFontWeight.medium,
        ),
        labelMedium: TextStyle(
          fontSize: AppFontSize.labelMedium,
          fontWeight: AppFontWeight.medium,
        ),
        labelSmall: TextStyle(
          fontSize: AppFontSize.labelSmall,
          fontWeight: AppFontWeight.medium,
        ),
      );
}
