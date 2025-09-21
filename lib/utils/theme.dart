import 'package:flutter/material.dart';

final appTheme = ThemeData(
  primaryColor: Color(0xFF1A237E),
  colorScheme: ColorScheme.light(
    primary: Color(0xFF1A237E),
    secondary: Color(0xFF0D47A1),
    background: Colors.white,
  ),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: AppBarTheme(backgroundColor: Color(0xFF1A237E), elevation: 0),
  textTheme: TextTheme(
    displayLarge: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Color(0xFF1A237E),
    ),
    displayMedium: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: Color(0xFF1A237E),
    ),
    bodyLarge: TextStyle(fontSize: 16, color: Colors.black87),
    bodyMedium: TextStyle(fontSize: 14, color: Colors.black54),
  ),
  buttonTheme: ButtonThemeData(
    buttonColor: Color(0xFF1A237E),
    textTheme: ButtonTextTheme.primary,
  ),
);
