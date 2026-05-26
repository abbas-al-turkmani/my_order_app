import 'package:flutter/material.dart';

class MyOutlinedTextField extends StatelessWidget {
  const MyOutlinedTextField({
    super.key,
    this.borderColor = Colors.black,
    this.controller,
    this.hintIcon,
    this.lableText = '',
    this.hintText,
  });

  final TextEditingController? controller;

  final Color borderColor;

  final IconData? hintIcon;
  final String lableText;
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        label: Row(spacing: 5, children: [Icon(hintIcon), Text(lableText)]),
        hintText: hintText,
        border: OutlineInputBorder(borderSide: BorderSide(color: borderColor)),
      ),
    );
  }
}
