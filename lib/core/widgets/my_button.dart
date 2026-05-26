import 'package:flutter/material.dart';
import 'package:my_order/core/theme/extentions/my_button/my_button_theme.dart';

class MyButton extends StatelessWidget {
  const MyButton({super.key, required this.onTap, required this.text});

  final void Function() onTap;
  final String text;

  @override
  Widget build(BuildContext context) {
    MyButtonTheme buttonTheme =
        Theme.of(context).extensions[MyButtonTheme] as MyButtonTheme;

    return MaterialButton(
      onPressed: onTap,
      color: buttonTheme.backgroundColor,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(text, style: buttonTheme.textStyle),
      ),
    );
  }
}
