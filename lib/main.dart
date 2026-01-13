import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:simple_calculator_app/theme/app_theme.dart';
import 'package:simple_calculator_app/theme/theme_provider.dart';
import 'package:simple_calculator_app/ui/home_page.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer(
      builder: (context, value, child) {
        return MaterialApp(
          title: 'Calculator Flutter',
          theme: AppTheme.light,
          darkTheme: AppTheme.dark,
          themeMode: context.watch<ThemeProvider>().isDarkTheme
              ? ThemeMode.dark
              : ThemeMode.light,
          home: HomePage(),
        );
      },
    );
  }
}
