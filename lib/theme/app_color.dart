import 'package:flutter/material.dart';

class AppColor {
  static const ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xff4cf5d9),
    onPrimary: Color(0xff0C3C34),
    secondary: Color(0xffe36f75),
    onSecondary: Color(0xff2E1618),
    error: Color(0xffD13936),
    onError: Color(0xffffffff),
    surface: Color(0xffffffff),
    surfaceContainer: Color(0xfffafbff),
    onSurface: Color(0xff2b2e38),
    onSurfaceVariant: Color(0xff969899),
  );

  static const ColorScheme darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xff4cf5d9),
    onPrimary: Color(0xff0C3C34),
    secondary: Color(0xffe36f75),
    onSecondary: Color(0xff2E1618),
    error: Color(0xffD13936),
    onError: Color(0xffffffff),
    surface: Color(0xff23262e),
    surfaceContainer: Color(0xff2b2e38),
    onSurface: Color(0xfffafbff),
    onSurfaceVariant: Color(0xff969899),
  );
}
