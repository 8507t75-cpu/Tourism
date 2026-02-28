import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'globals.dart';

void main() {
  runApp(const TourismApp());
}

class TourismApp extends StatelessWidget {
  const TourismApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeNotifier,
      builder: (context, currentThemeMode, child) {
        return MaterialApp(
          title: 'سياحة اردننا',
          debugShowCheckedModeBanner: false,
          themeMode: currentThemeMode,
          // Light Theme
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF135359),
              brightness: Brightness.light,
            ),
            appBarTheme: const AppBarTheme(centerTitle: true),
          ),
          // Dark Theme
          darkTheme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF135359),
              brightness: Brightness.dark,
            ),
            appBarTheme: const AppBarTheme(centerTitle: true),
          ),
          home: const SplashScreen(),
        );
      },
    );
  }
}
