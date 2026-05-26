import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_order/core/app_cubit/app_cubit.dart';

import 'package:my_order/core/constants/strings.dart';
import 'package:my_order/core/widgets/my_app_bar.dart';
import 'package:my_order/core/widgets/my_button.dart';
import 'package:my_order/features/create_order/presentation/pages/order_product_page.dart';
import 'package:my_order/features/create_order/presentation/pages/order_waiting_page.dart';
import 'package:my_order/features/home/data/models/service_data.dart';

import '../../../core/widgets/my_outlined_text_field.dart';
import '../../../core/widgets/show_snack_bar.dart';
import '../data/models/order_model.dart';
import '../data/models/order_type.dart';

class CreateOrderPage extends StatelessWidget {
  const CreateOrderPage({super.key, required this.serviceData});

  final ServiceData serviceData;

  @override
  Widget build(BuildContext context) {
    TextEditingController startLocationController = TextEditingController(
          text: '',
        ),
        targetLocationController = TextEditingController(text: '');
    return Scaffold(
      appBar: myAppBar(
        automaticallyImplyLeading: true,
        backgroundColor: serviceData.color,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: serviceData.selectedIconColor),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          Hero(
            tag: serviceData.id,
            child: Icon(
              serviceData.icon,
              size: 50,
              color: serviceData.selectedIconColor,
            ),
          ),
        ],
      ),

      body: serviceData.type == OrderType.taxi
          ? Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                spacing: 20,
                children: [
                  MyOutlinedTextField(
                    hintIcon: Iconsax.location,
                    lableText: STR.enterYourLocation(),
                    hintText: STR.placeStreet(),
                    controller: startLocationController,
                  ),
                  MyOutlinedTextField(
                    hintIcon: Iconsax.car,
                    lableText: STR.enterTargetLocation(),
                    hintText: STR.placeStreet(),
                    controller: targetLocationController,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(STR.expectedPrice()),
                      Text('50,000 SP', style: TextStyle(color: Colors.green)),
                    ],
                  ),
                  MyButton(
                    onTap: () {
                      showSnackBar(
                        context,
                        title: STR.orderPlacedSucessfully(),
                        message: 'message',
                        contentType: ContentType.success,
                      );

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderWaitingPage(
                            orderModel: OrderModel(
                              id: 0,
                              begeningLocation:
                                  startLocationController.value.text,
                              targetLocation:
                                  targetLocationController.value.text,
                              orderType: OrderType.taxi,
                              customerPhoneNumber: context
                                  .read<AppCubit>()
                                  .userPhoneNumber,
                              items: List.empty(),
                            ),
                          ),
                        ),
                      );
                    },
                    text: STR.placeOrder(),
                  ),
                ],
              ),
            )
          : OrderProductPage(type: serviceData.type),
    );
  }
}
