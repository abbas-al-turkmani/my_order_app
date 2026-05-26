import 'package:flutter/material.dart';
import 'package:theme_tailor_annotation/theme_tailor_annotation.dart';

part 'my_button_theme.tailor.dart';

@TailorMixin()
class MyButtonTheme extends ThemeExtension<MyButtonTheme>
    with _$MyButtonThemeTailorMixin {
  @override
  final Color backgroundColor;
  @override
  final TextStyle textStyle;

  MyButtonTheme({required this.backgroundColor, required this.textStyle});
}
