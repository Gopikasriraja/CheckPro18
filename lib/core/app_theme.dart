import 'package:flutter/material.dart';

class AppTheme {

  static ThemeData lightTheme =
      ThemeData(

    brightness: Brightness.light,

    primarySwatch: Colors.deepPurple,

    scaffoldBackgroundColor:
        Colors.white,
  );

  static ThemeData darkTheme =
      ThemeData(

    brightness: Brightness.dark,

    scaffoldBackgroundColor:
        const Color(0xff121212),
  );
}