import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';

class CartItem extends StatelessWidget {
  final Map<String, dynamic> item;

  const CartItem({
    required this.item,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 8,
      child: ListTile(
        leading: Image.network(
          item["image"],
          width: 60,
          height: 60,
          fit: BoxFit.cover,
        ),

        title: Text(
          item["name"],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text(
          "\$${item["price"]}",
        ),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            IconButton(
              onPressed: () {
                if (item["quantity"] > 1) {
                  context.read<CartProvider>().updateCartProvider(
                    id: item["id"],
                    quantity: item["quantity"] - 1,
                  );
                }
              },
              icon: const Icon(Icons.remove),
            ),

            Text(
              "${item["quantity"]}",
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            IconButton(
              onPressed: () {
                context.read<CartProvider>().updateCartProvider(
                  id: item["id"],
                  quantity: item["quantity"] + 1,
                );
              },
              icon: const Icon(Icons.add),
            ),

            IconButton(
              onPressed: () {
                context.read<CartProvider>().deleteCartProvider(
                  item["id"],
                );
              },
              icon: const Icon(
                Icons.delete,
                color: Colors.red,
              ),
            ),
          ],
        ),
      ),
    );
  }
}