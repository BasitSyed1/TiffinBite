import 'package:flutter/material.dart';

class AppTheme {
  AppTheme._();

  static const Color primary = Colors.deepOrange;
  static const Color primaryAccent = Colors.deepOrangeAccent;
  static const Color accent = Color(0xFFFF4522);
  static const Color surfaceLight = Color(0xFFF7F7F7);
  static const Color cardGrey = Color(0xFFF4F4F4);

  static ThemeData get light => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: primaryAccent),
        useMaterial3: true,
      );
}
