import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_order/core/app_cubit/app_cubit.dart';
import 'package:my_order/core/app_cubit/app_state.dart';

import 'package:my_order/core/constants/strings.dart';
import 'package:my_order/core/widgets/my_outlined_button.dart';
import 'package:my_order/core/widgets/my_outlined_text_field.dart';
import 'package:my_order/core/widgets/show_snack_bar.dart';
import 'package:my_order/features/create_order/data/models/order_model.dart';
import 'package:my_order/features/create_order/presentation/pages/order_waiting_page.dart';
import 'package:my_order/features/home/presentation/items/order_item_card.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    AppCubit appCubit = context.read<AppCubit>();

    return Padding(
      padding: EdgeInsetsGeometry.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                MyOutlinedButton(
                  color: Colors.green,
                  text: STR.placeOrder(),
                  icon: Icons.check,
                  onTap: () {
                    if (appCubit.state.cart.isEmpty) {
                      showSnackBar(
                        context,
                        title: STR.cartIsEmpty(),
                        message: STR.cartIsEmptyMessage(),
                        contentType: ContentType.failure,
                      );
                    } else {
                      TextEditingController targetLocationTextController =
                          TextEditingController();
                      showDialog(
                        context: context,
                        builder: (context) => Scaffold(
                          body: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(STR.enterTargetLocation()),
                              MyOutlinedTextField(
                                controller: targetLocationTextController,
                              ),
                            ],
                          ),
                        ),
                      );
                      Dialog();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderWaitingPage(
                            orderModel: OrderModel(
                              id: 0,
                              begeningLocation: '',
                              targetLocation: targetLocationTextController.value.text,
                              orderType: appCubit.state.cart[0].product.type,
                              customerPhoneNumber: appCubit.userPhoneNumber,
                              items: appCubit.state.cart,
                            ),
                          ),
                        ),
                      );
                    }
                  },
                ),
                MyOutlinedButton(
                  text: STR.clearCart(),
                  color: Colors.red,
                  icon: Icons.delete,
                  onTap: () {},
                ),
              ],
            ),
          ),
          Expanded(
            flex: 19,
            child: Center(
              child: BlocBuilder<AppCubit, AppState>(
                builder: (context, state) {
                  return ListView.builder(
                    itemCount: state.cart.length,
                    itemBuilder: (BuildContext context, int index) {
                      return OrderItemCard(orderItem: state.cart[index]);
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
