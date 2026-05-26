import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_order/core/app_cubit/app_cubit.dart';
import 'package:my_order/core/constants/strings.dart';
import 'package:my_order/core/widgets/my_outlined_button.dart';
import 'package:my_order/features/create_order/data/models/order_item_model.dart';

import 'package:my_order/features/home/data/models/product_model.dart';

class ProductDetails extends StatelessWidget {
  const ProductDetails({super.key, required this.product});

  final ProductModel product;

  @override
  Widget build(BuildContext context) {
    AppCubit appCubit = context.read();

    return Column(
      spacing: 25,
      children: [
        Hero(
          tag: product.name,
          child: Image.asset(
            product.imageUrl,
            width: 100,
            height: 100,
            fit: BoxFit.contain,
          ),
        ),
        Text(product.name, style: TextStyle(fontWeight: FontWeight.bold)),
        Text(
          '${STR.price()}: ${product.price.toStringAsFixed(0)} ${STR.sp()}',
          style: TextStyle(color: Colors.blueGrey),
        ),
        Text(product.description),

        MyOutlinedButton(
          color: Colors.green,
          text: STR.addToTheCart(),
          onTap: () => appCubit.addToCart(product),
        ),
      ],
    );
  }
}
