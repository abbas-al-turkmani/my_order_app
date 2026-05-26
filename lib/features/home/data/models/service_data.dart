// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:my_order/core/gen/assets.gen.dart';
import 'package:my_order/features/create_order/data/models/order_type.dart';

class ServiceData {
  int id;
  String text;
  Color color;
  Color standardIconColor;
  Color selectedIconColor;
  IconData icon;
  AssetGenImage image;
  OrderType type;

  ServiceData({
    required this.id,
    required this.text,
    required this.color,
    this.standardIconColor = Colors.white,
    required this.selectedIconColor,
    required this.icon,
    required this.image,
    required this.type,
  });
}
