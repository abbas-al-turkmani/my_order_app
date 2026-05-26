import 'product_model.dart';

class CartModel {
  final int id;
  final List<ProductModel> products;
  final double total;

  CartModel({required this.id, required this.products, required this.total});
}
