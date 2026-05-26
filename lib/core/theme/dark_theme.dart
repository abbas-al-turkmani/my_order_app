import 'package:flutter/material.dart';

import 'extentions/my_button/my_button_theme.dart';

ThemeData darkTheme = ThemeData.dark().copyWith(
  scaffoldBackgroundColor: Color(0xFF120526),
  dialogTheme: DialogThemeData(backgroundColor: Color(0xFF2F0F66)),

  primaryTextTheme: TextTheme(
    // headline text
    headlineLarge: TextStyle(
      color: Colors.white,
      fontSize: 24,
      fontWeight: FontWeight.bold,
    ),

    //  body text
    bodyLarge: TextStyle(color: Colors.white, fontSize: 24),
    bodyMedium: TextStyle(color: Colors.white, fontSize: 18),
    bodySmall: TextStyle(color: Colors.white, fontSize: 16),
  ),

  appBarTheme: ThemeData.dark().appBarTheme.copyWith(
    backgroundColor: Color(0xFF120526),
  ),

  iconButtonTheme: IconButtonThemeData(
    style: ButtonStyle(
      iconColor: WidgetStateColor.resolveWith((states) => Colors.white),
    ),
  ),

  extensions: [
    MyButtonTheme(
      backgroundColor: Color(0xFF5E1ECB),
      textStyle: TextStyle(fontSize: 16, color: Colors.white),
    ),
  ],
);
