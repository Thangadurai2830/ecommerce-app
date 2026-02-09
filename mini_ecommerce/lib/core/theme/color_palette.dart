import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Color schemes for light and dark themes (orange accent).
class ColorPalette {
  ColorPalette._();

  static ColorScheme get lightColorScheme => ColorScheme(
        brightness: Brightness.light,
        primary: AppColors.orange,
        onPrimary: Colors.white,
        secondary: AppColors.orange,
        onSecondary: Colors.white,
        surface: AppColors.lightSurface,
        onSurface: Colors.black87,
        error: Colors.red.shade700,
        onError: Colors.white,
      );

  static ColorScheme get darkColorScheme => ColorScheme(
        brightness: Brightness.dark,
        primary: AppColors.orange,
        onPrimary: Colors.white,
        secondary: AppColors.orange,
        onSecondary: Colors.white,
        surface: AppColors.darkSurface,
        onSurface: Colors.white,
        error: Colors.red.shade400,
        onError: Colors.black,
      );
}
