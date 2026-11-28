import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/cart_provider.dart';
import '../models/products_model.dart';

class CartItem extends StatelessWidget {
  final CartItemModel cartItem;

  const CartItem({required this.cartItem, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 8,
      child: ListTile(
        leading: Image.network(
          cartItem.image,
          width: 60,
          height: 60,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => Container(
            width: 60,
            height: 60,
            color: Colors.grey.shade300,
            child: const Icon(Icons.image, size: 30, color: Colors.grey),
          ),
        ),

        title: Text(
          cartItem.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),

        subtitle: Text("\$${cartItem.price}"),

        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(
              onPressed: () {
                if (cartItem.quantity > 1) {
                  context.read<CartProvider>().updateCartProvider(
                    cartItemId: cartItem.id,
                    quantity: cartItem.quantity - 1,
                  );
                }
              },
              icon: const Icon(Icons.remove),
            ),

            Text(
              "${cartItem.quantity}",
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),

            IconButton(
              onPressed: () {
                context.read<CartProvider>().updateCartProvider(
                  cartItemId: cartItem.id,
                  quantity: cartItem.quantity + 1,
                );
              },
              icon: const Icon(Icons.add),
            ),

            IconButton(
              onPressed: () {
                context.read<CartProvider>().deleteCartProvider(cartItem.id);
              },
              icon: const Icon(Icons.delete, color: Colors.red),
            ),
          ],
        ),
      ),
    );
  }
}
