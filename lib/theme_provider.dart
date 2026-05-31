import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDark = true;

  bool get isDark => _isDark;

  ThemeMode get themeMode =>
      _isDark
          ? ThemeMode.dark
          : ThemeMode.light;

  ThemeData get lightTheme => ThemeData(
        brightness: Brightness.light,

        primarySwatch: Colors.deepPurple,

        scaffoldBackgroundColor:
            Colors.grey.shade100,

        cardColor: Colors.white,

        appBarTheme: const AppBarTheme(
          backgroundColor:
              Colors.deepPurple,
          foregroundColor:
              Colors.white,
        ),

        colorScheme:
            ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness:
              Brightness.light,
        ),
      );

  ThemeData get darkTheme => ThemeData(
        brightness: Brightness.dark,

        scaffoldBackgroundColor:
            const Color(0xff121212),

        cardColor:
            const Color(0xff1e1e2f),

        appBarTheme:
            const AppBarTheme(
          backgroundColor:
              Color(0xff1e1e2f),
          foregroundColor:
              Colors.white,
        ),

        colorScheme:
            ColorScheme.fromSeed(
          seedColor:
              Colors.deepPurple,
          brightness:
              Brightness.dark,
        ),
      );

  void toggleTheme() {
    _isDark = !_isDark;
    notifyListeners();
  }
}