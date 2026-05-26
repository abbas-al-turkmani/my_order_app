import '../../../create_order/data/models/order_type.dart';

class ProductModel {
  final int id;
  final String name;
  final String description;
  final int price;
  final String imageUrl;
  final OrderType type;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.imageUrl,
    required this.type,
  });
}
