// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:my_order/features/home/data/models/product_model.dart';

class OrderItemModel {
  final int id;
  final ProductModel product;
  final int amount;
  final double finalPrice;
  final String orderDetailes;

  OrderItemModel({
    required this.id,
    required this.product,
    required this.amount,
    required this.finalPrice,
    required this.orderDetailes,
  });

  OrderItemModel copyWith({
    int? id,
    ProductModel? product,
    int? amount,
    double? finalPrice,
    String? orderDetailes,
  }) {
    return OrderItemModel(
      id: id ?? this.id,
      product: product ?? this.product,
      amount: amount ?? this.amount,
      finalPrice: finalPrice ?? this.finalPrice,
      orderDetailes: orderDetailes ?? this.orderDetailes,
    );
  }
}
