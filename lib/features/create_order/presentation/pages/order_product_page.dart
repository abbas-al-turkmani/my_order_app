import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_order/core/app_cubit/app_cubit.dart';
import 'package:my_order/core/app_cubit/app_state.dart';
import 'package:my_order/core/constants/strings.dart';
import 'package:my_order/features/create_order/presentation/widgets/product_details.dart';
import 'package:my_order/features/home/data/models/product_model.dart';

import '../../data/models/order_type.dart';

class OrderProductPage extends StatelessWidget {
  const OrderProductPage({super.key, required this.type});

  final OrderType type;

  @override
  Widget build(BuildContext context) {
    context.read<AppCubit>().getProducts(type);

    ThemeData theme = Theme.of(context);

    return BlocBuilder<AppCubit, AppState>(
      builder: (context, state) {
        return state.isProdutsLoading
            ? Center(
                child: CircularProgressIndicator(
                  color: theme.brightness == Brightness.dark
                      ? Colors.white
                      : Colors.blueAccent,
                ),
              )
            : state.products.isEmpty
            ? Center(
                child: Text(
                  STR.nothingToBeShown(),
                  style: theme.primaryTextTheme.displayLarge,
                ),
              )
            : ListView.builder(
                itemCount: state.products.length,
                itemBuilder: (BuildContext context, int index) {
                  ProductModel product = state.products[index];

                  return Card(
                    margin: EdgeInsets.all(15),
                    shape: RoundedRectangleBorder(),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(10),
                      leading: Hero(
                        tag: product.name,
                        child: Image.asset(
                          product.imageUrl,
                          width: 100,
                          height: 100,
                          fit: BoxFit.contain,
                        ),
                      ),
                      title: Text(
                        product.name,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        '${product.price.toStringAsFixed(2)} ل.س',
                        style: TextStyle(color: Colors.blueGrey),
                      ),

                      onTap: () {
                        Scaffold.of(context).showBottomSheet(
                          showDragHandle: true,
                          constraints: BoxConstraints.tight(
                            Size(double.infinity, 500),
                          ),
                          (context) => ProductDetails(product: product),
                        );
                      },
                    ),
                  );
                },
              );
      },
    );
  }
}
