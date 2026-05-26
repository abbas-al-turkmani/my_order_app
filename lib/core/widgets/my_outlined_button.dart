import 'package:flutter/material.dart';

class MyOutlinedButton extends StatelessWidget {
  const MyOutlinedButton({
    super.key,
    required this.color,
    required this.text,
    this.icon,
    required this.onTap,
  });

  final Color color;
  final String text;
  final IconData? icon;
  final void Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(border: Border.all(color: color, width: 2)),
      child: InkWell(
        onTap: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              text,
              style: Theme.of(
                context,
              ).primaryTextTheme.bodySmall!.copyWith(color: color),
            ),
            icon != null ? Icon(icon, color: color) : SizedBox(),
          ],
        ),
      ),
    );
  }
}
