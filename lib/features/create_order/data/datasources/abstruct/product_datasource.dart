import 'package:dartz/dartz.dart';
import 'package:my_order/features/create_order/data/models/order_type.dart';
import 'package:my_order/features/home/data/models/product_model.dart';

abstract class ProductDatasource {
  Future<Either<String, List<ProductModel>>> getProducts(OrderType type);
}
