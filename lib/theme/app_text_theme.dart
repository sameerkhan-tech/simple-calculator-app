import 'package:flutter/material.dart';

class AppTextTheme {
  const AppTextTheme();

  TextTheme apply(TextTheme baseTextTheme) {
    return baseTextTheme.copyWith(
      titleLarge: baseTextTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
