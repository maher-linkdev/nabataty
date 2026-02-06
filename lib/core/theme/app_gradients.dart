import 'package:flutter/material.dart';

import 'colors_palette.dart';

abstract class AppGradients {
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [ColorsPalette.primary, ColorsPalette.primaryDark],
  );
}
