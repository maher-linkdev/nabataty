import 'package:flutter/material.dart';

import 'app_text_theme.dart';
import 'colors_palette.dart';

abstract class AppTheme {
  static ThemeData get light => ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: ColorsPalette.primary,
        textTheme: AppTextTheme.textTheme,
      );
}
