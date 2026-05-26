import 'package:flutter/material.dart';
import 'package:my_order/core/theme/extentions/my_button/my_button_theme.dart';

ThemeData lightTheme = ThemeData.light(useMaterial3: true).copyWith(
  appBarTheme: AppBarTheme(backgroundColor: Color(0xFFEDEAF1)),
  dialogTheme: DialogThemeData(backgroundColor: Colors.white),

  primaryTextTheme: TextTheme(
    // headline text
    headlineLarge: TextStyle(
      color: Colors.black,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),

    //  body text
    bodyLarge: TextStyle(color: Colors.black, fontSize: 24),
    bodyMedium: TextStyle(color: Colors.black, fontSize: 18),
    bodySmall: TextStyle(color: Colors.black, fontSize: 16),
  ),

  extensions: [
    MyButtonTheme(
      backgroundColor: Color(0xFF5E1ECB),
      textStyle: TextStyle(fontSize: 16, color: Colors.white),
    ),
  ],
);
