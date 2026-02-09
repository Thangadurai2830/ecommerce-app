import 'package:flutter/material.dart';

/// Typography and text styles used across the app.
class TextStyles {
  TextStyles._();

  static const TextStyle headingLarge = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );
  static const TextStyle headingMedium = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w600,
  );
  static const TextStyle bodyMedium = TextStyle(
    fontSize: 16,
  );
  static const TextStyle bodySmall = TextStyle(
    fontSize: 14,
  );
}
