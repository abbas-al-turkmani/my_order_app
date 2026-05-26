import 'package:flutter/material.dart';
import 'package:my_order/core/constants/strings.dart';
import 'package:my_order/core/widgets/my_app_bar.dart';
import 'package:my_order/core/widgets/my_outlined_button.dart';
import 'package:my_order/features/create_order/data/models/order_model.dart';
import 'package:my_order/features/create_order/data/models/order_type.dart';

class OrderWaitingPage extends StatelessWidget {
  const OrderWaitingPage({super.key, required this.orderModel});

  final OrderModel orderModel;

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    double finalPrice = 0;
    List<Widget> locationDetailes;

    if (orderModel.orderType == OrderType.taxi) {
      finalPrice = 50000;
      locationDetailes = [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(STR.beginLocation(), style: theme.primaryTextTheme.bodyMedium),
            Text(
              orderModel.begeningLocation,
              style: theme.primaryTextTheme.bodySmall,
            ),
          ],
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              STR.targetLocation(),
              style: theme.primaryTextTheme.bodyMedium,
            ),
            Text(
              orderModel.targetLocation,
              style: theme.primaryTextTheme.bodySmall,
            ),
          ],
        ),
      ];
    } else {
      for (var element in orderModel.items) {
        finalPrice += element.product.price;
      }
      locationDetailes = [SizedBox()];
    }

    return Scaffold(
      appBar: myAppBar(automaticallyImplyLeading: false),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsetsGeometry.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20,
            children:
                <Widget>[
                  // order detailes
                  Center(
                    child: Text(
                      STR.orderDetailes(),
                      style: theme.primaryTextTheme.headlineLarge,
                    ),
                  ),
                ] +
                locationDetailes +
                [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        STR.expectedTime(),
                        style: theme.primaryTextTheme.bodyMedium,
                      ),
                      Text('30 min', style: theme.primaryTextTheme.bodySmall),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        STR.customerPhoneNumber(),
                        style: theme.primaryTextTheme.bodyMedium,
                      ),
                      Text(
                        orderModel.customerPhoneNumber,
                        textAlign: TextAlign.right,
                        style: theme.primaryTextTheme.bodySmall,
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        STR.expectedPrice(),
                        style: theme.primaryTextTheme.bodyMedium,
                      ),
                      Text(
                        finalPrice.toString(),
                        style: theme.primaryTextTheme.bodySmall,
                      ),
                    ],
                  ),
                  MyOutlinedButton(
                    color: Colors.green,
                    text: STR.accept(),
                    onTap: () => Navigator.pop(context),
                  ),
                ],
          ),
        ),
      ),
    );
  }
}
