import 'package:flutter/material.dart';

ThemeData mainTheme = ThemeData(
  primarySwatch: Colors.blue,
  colorScheme: const ColorScheme.light(
    primary: Color(0xFF6C33DB),
    primaryContainer: Color(0xFFAD8EE9),
    secondary: Color(0xFFFAD7A7),
    secondaryContainer: Color(0xFFFFF3E4), // secondary-20
    onPrimary: Colors.white,
    onSecondary: Colors.black,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF6C33DB),
    foregroundColor: Colors.white,
  ),
  floatingActionButtonTheme: const FloatingActionButtonThemeData(
    backgroundColor: Color(0xFF6C33DB),
    foregroundColor: Colors.white,
  ),
);
