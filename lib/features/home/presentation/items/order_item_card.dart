import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:my_order/core/constants/strings.dart';
import 'package:my_order/features/create_order/data/models/order_item_model.dart';
import 'package:my_order/features/create_order/data/models/order_type.dart';

class OrderItemCard extends StatefulWidget {
  final OrderItemModel orderItem;

  const OrderItemCard({super.key, required this.orderItem});

  @override
  State<OrderItemCard> createState() => _OrderItemCardState();
}

class _OrderItemCardState extends State<OrderItemCard> {
  @override
  Widget build(BuildContext context) {
    ThemeData theme = Theme.of(context);

    return Card(
      key: Key(widget.orderItem.id.toString()),

      color: widget.orderItem.product.type == OrderType.taxi
          ? Colors.amber
          : widget.orderItem.product.type == OrderType.food
          ? Colors.deepOrange
          : Colors.black87,
      clipBehavior: Clip.antiAlias,
      child: Row(
        children: [
          Expanded(
            flex: 1,
            child: Icon(
              widget.orderItem.product.type == OrderType.taxi
                  ? Iconsax.car
                  : widget.orderItem.product.type == OrderType.food
                  ? Icons.food_bank
                  : Iconsax.shopping_cart,
              color: widget.orderItem.product.type == OrderType.groceries
                  ? Colors.white
                  : Colors.black,
            ),
          ),
          Expanded(
            flex: 9,
            child: ListTile(
              tileColor: Color(0xFF76AF7E),
              contentPadding: const EdgeInsets.all(12),
              title: Text(
                widget.orderItem.product.name, // اسم المنتج
                style: theme.primaryTextTheme.bodySmall,
              ),
              subtitle: Text(
                "${STR.mount()}: ${widget.orderItem.amount}\n${STR.totalPrice()}: ${widget.orderItem.finalPrice.toStringAsFixed(0)}\$",
                style: theme.primaryTextTheme.bodySmall,
              ),
              trailing: const Icon(Icons.delete, color: Colors.red),
              onTap: () {
                // AwesomeDialog(
                //   context: context,
                //   dialogType: DialogType.warning,
                //   body: Text(STR.deleteItemWarning()),
                // ).show();

                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: Text(widget.orderItem.product.name),
                    content: Text(widget.orderItem.orderDetailes),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text("إغلاق"),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
