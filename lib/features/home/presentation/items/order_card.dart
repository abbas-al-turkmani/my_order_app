import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_order/features/create_order/data/models/order_type.dart';
import '../../../create_order/data/models/order_model.dart';

class OrderCard extends StatefulWidget {
  const OrderCard({super.key, required this.order});

  final OrderModel order;

  @override
  State<OrderCard> createState() => _OrderCardState();
}

class _OrderCardState extends State<OrderCard> {
  late bool isExpanded;

  @override
  void initState() {
    isExpanded = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    return Card(
      key: Key(widget.order.id.toString()),

      color: widget.order.orderType == OrderType.taxi
          ? Colors.amber
          : widget.order.orderType == OrderType.food
          ? Colors.deepOrange
          : Colors.black87,
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Icon(
              widget.order.orderType == OrderType.taxi
                  ? Iconsax.car
                  : widget.order.orderType == OrderType.food
                  ? Icons.food_bank
                  : Iconsax.shopping_cart,
              color: widget.order.orderType == OrderType.groceries
                  ? Colors.white
                  : Colors.black,
            ),
          ),
          Expanded(
            flex: 9,
            child: ListTile(
              tileColor: Color(0xFF76AF7E),
              contentPadding: const EdgeInsets.all(12),
              title: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  widget.order.orderType == OrderType.taxi
                      ? Text(
                          'من: ${widget.order.begeningLocation}',
                          textAlign: TextAlign.start,
                          style: theme.primaryTextTheme.bodySmall,
                        )
                      : SizedBox(),
                  Text(
                    "إلى: ${widget.order.targetLocation}",
                    textAlign: TextAlign.start,
                    style: theme.primaryTextTheme.bodySmall,
                  ),
                ],
              ),
              subtitle: isExpanded
                  ? Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Customer: ${widget.order.customerPhoneNumber}"),
                        widget.order.orderType != OrderType.taxi
                            ? Text("Items count: ${widget.order.items.length}")
                            : SizedBox(),
                      ],
                    )
                  : SizedBox(),
              trailing: Icon(
                isExpanded ? Icons.arrow_upward : Icons.arrow_downward,
                color: theme.iconTheme.color,
              ),
              onTap: () => setState(() => isExpanded = !isExpanded),
            ),
          ),
        ],
      ),
    );
  }
}
