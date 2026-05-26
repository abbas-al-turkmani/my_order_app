import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

import 'package:my_order/core/constants/strings.dart';
import 'package:my_order/core/gen/assets.gen.dart';
import 'package:my_order/features/create_order/data/models/order_type.dart';
import 'package:my_order/features/create_order/presentation/create_order_page.dart';

import '../../data/models/service_data.dart';

class Services extends StatelessWidget {
  const Services({super.key});


  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    List<ServiceData> services = [
      ServiceData(
        id: 0,
        text: STR.orderTaxi(),
        color: Colors.amber,
        selectedIconColor: Colors.black,
        icon: Iconsax.car,
        image: Assets.images.taxi,
        type: OrderType.taxi,
      ),
      ServiceData(
        id: 1,
        text: STR.orderFood(),
        color: Colors.deepOrange,
        selectedIconColor: Colors.black,
        icon: Icons.food_bank_outlined,
        image: Assets.images.pizza,
        type: OrderType.food,
      ),
      ServiceData(
        id: 2,
        text: STR.orderGroceries(),
        color: Colors.black87,
        selectedIconColor: Colors.white,
        icon: Iconsax.shopping_cart,
        image: Assets.images.groceries,
        type: OrderType.groceries,
      ),
    ];

    return Column(
      spacing: 5,
      children: [
        Text(STR.ourServices(), style: theme.primaryTextTheme.headlineLarge),
        Expanded(
          child: ListView.separated(
            itemCount: services.length,
            separatorBuilder: (index, dimensions) => SizedBox(height: 10),
            itemBuilder: (context, index) {
              var service = services[index];

              return Card(
                color: service.color,
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CreateOrderPage(
                        serviceData: service,
                      ),
                    ),
                  ),
                  child: Stack(
                    alignment: AlignmentGeometry.centerRight,
                    children: [
                      service.image.image(
                        width: MediaQuery.of(context).size.width,
                        height: 100,
                        fit: BoxFit.fill,
                      ),
                      Container(
                        height: 100,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [service.color, Colors.transparent],
                            stops: [0, 1],
                            begin: AlignmentDirectional.centerStart,
                            end: AlignmentDirectional.centerEnd,
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Stack(
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    service.text,
                                    style: theme.primaryTextTheme.bodyLarge!
                                        .copyWith(color: Colors.white),
                                  ),
                                  Hero(
                                    tag: service.id,
                                    child: Icon(
                                      service.icon,
                                      size: 50,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
