// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'my_button_theme.dart';

// **************************************************************************
// TailorAnnotationsGenerator
// **************************************************************************

mixin _$MyButtonThemeTailorMixin on ThemeExtension<MyButtonTheme> {
  Color get backgroundColor;
  TextStyle get textStyle;

  @override
  MyButtonTheme copyWith({Color? backgroundColor, TextStyle? textStyle}) {
    return MyButtonTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      textStyle: textStyle ?? this.textStyle,
    );
  }

  @override
  MyButtonTheme lerp(covariant ThemeExtension<MyButtonTheme>? other, double t) {
    if (other is! MyButtonTheme) return this as MyButtonTheme;
    return MyButtonTheme(
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t)!,
      textStyle: TextStyle.lerp(textStyle, other.textStyle, t)!,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is MyButtonTheme &&
            const DeepCollectionEquality().equals(
              backgroundColor,
              other.backgroundColor,
            ) &&
            const DeepCollectionEquality().equals(textStyle, other.textStyle));
  }

  @override
  int get hashCode {
    return Object.hash(
      runtimeType.hashCode,
      const DeepCollectionEquality().hash(backgroundColor),
      const DeepCollectionEquality().hash(textStyle),
    );
  }
}

extension MyButtonThemeBuildContextProps on BuildContext {
  MyButtonTheme get myButtonTheme => Theme.of(this).extension<MyButtonTheme>()!;
  Color get backgroundColor => myButtonTheme.backgroundColor;
  TextStyle get textStyle => myButtonTheme.textStyle;
}
