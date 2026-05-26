import 'package:flutter/material.dart';

import 'package:my_order/features/create_order/data/models/order_model.dart';
import 'package:my_order/features/create_order/data/models/order_type.dart';

import '../items/order_card.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    List<OrderModel> orders = [
      OrderModel(
        id: 0,
        begeningLocation: '',
        targetLocation: 'ركن الدين - أسد الدين',
        orderType: OrderType.groceries,
        customerPhoneNumber: '099999999',
        items: List.empty(),
      ),
      OrderModel(
        id: 1,
        begeningLocation: '',
        targetLocation: 'مشروع دمر الجزيرة الثالثة',
        orderType: OrderType.food,
        customerPhoneNumber: '099999999',
        items: List.empty(),
      ),
      OrderModel(
        id: 2,
        begeningLocation: '',
        targetLocation: 'مشروع دمر الجزيرة الثالثة',
        orderType: OrderType.food,
        customerPhoneNumber: '099999999',
        items: List.empty(),
      ),
      OrderModel(
        id: 3,
        begeningLocation: 'مشروع دمر الجزيرة الثالثة',
        targetLocation: 'مدينة المعارض',
        orderType: OrderType.taxi,
        customerPhoneNumber: '099999999',
        items: List.empty(),
      ),
      OrderModel(
        id: 4,
        begeningLocation: 'ركن الدين أسد الدين',
        targetLocation: 'كلية الهمك',
        orderType: OrderType.taxi,
        customerPhoneNumber: '099999999',
        items: List.empty(),
      ),
      OrderModel(
        id: 5,
        begeningLocation: 'مشروع دمر الجزيرة الثالثة',
        targetLocation: 'كلية الهمك',
        orderType: OrderType.taxi,
        customerPhoneNumber: '099999999',
        items: List.empty(),
      ),
    ];
    return Scaffold(
      // floatingActionButton: FloatingActionButton(
      //   onPressed: () {},
      //   backgroundColor: Color(0xFF5E1ECB),
      //   child: Icon(Iconsax.add, color: Colors.white),
      // ),
      body: Padding(
        padding: EdgeInsetsGeometry.all(16),
        child: Center(
          child: ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) => OrderCard(order: orders[index]),
          ),
        ),
      ),
    );
  }
}
