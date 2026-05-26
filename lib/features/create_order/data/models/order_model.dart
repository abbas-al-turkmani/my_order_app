import 'package:my_order/features/create_order/data/models/order_item_model.dart';

import 'order_type.dart';

class OrderModel {
  final int id;
  final String begeningLocation;
  final String targetLocation;
  final OrderType orderType;
  final String customerPhoneNumber;
  final List<OrderItemModel> items;

  OrderModel({
    required this.id,
    required this.begeningLocation,
    required this.targetLocation,
    required this.orderType,
    required this.customerPhoneNumber,
    required this.items,
  });
}
