import 'package:flutter/material.dart';
import 'package:my_order/core/gen/assets.gen.dart';

AppBar myAppBar({
  Widget? leading,
  List<Widget>? actions,
  Color? backgroundColor,
  automaticallyImplyLeading = true,
}) => AppBar(
  title: Assets.logo.image(height: 25),
  backgroundColor: backgroundColor,
  centerTitle: true,
  leading: leading,
  automaticallyImplyLeading: automaticallyImplyLeading,
  actions: actions,
);
