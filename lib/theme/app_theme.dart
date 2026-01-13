import 'package:flutter/material.dart';
import 'package:simple_calculator_app/theme/app_color.dart';
import 'package:simple_calculator_app/theme/app_text_theme.dart';

final AppTextTheme _appTextTheme = AppTextTheme();

ThemeData _buildTheme({
  required ColorScheme colorScheme,
  required Brightness brightness,
}) {
  final ThemeData baseTheme = ThemeData(
    brightness: brightness,
    colorScheme: colorScheme,
  );

  return baseTheme.copyWith(
    textTheme: _appTextTheme.apply(baseTheme.textTheme),
  );
}

class AppTheme {
  static final ThemeData light = _buildTheme(
    colorScheme: AppColor.lightColorScheme,
    brightness: Brightness.light,
  );

  static final ThemeData dark = _buildTheme(
    colorScheme: AppColor.darkColorScheme,
    brightness: Brightness.dark,
  );
}
