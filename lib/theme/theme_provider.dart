import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:simple_calculator_app/prefkeys.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDarkTheme = true;
  bool get isDarkTheme => _isDarkTheme;

  ThemeProvider() {
    _loadTheme();
  }

  void setThemeDark() async {
    _isDarkTheme = true;
    notifyListeners();
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setBool(Prefkeys.isDarkTheme, true);
  }

  void setThemeLight() async {
    _isDarkTheme = false;
    notifyListeners();
    final SharedPreferences pref = await SharedPreferences.getInstance();
    await pref.setBool(Prefkeys.isDarkTheme, _isDarkTheme);
  }

  Future<void> _loadTheme() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    _isDarkTheme = pref.getBool(Prefkeys.isDarkTheme) ?? true;
    notifyListeners();
  }
}
