import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../widgets/cart_item.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {

    var providerObject = Provider.of<CartProvider>(
      context,
      listen: false,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Your Cart",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),

      body: Consumer<CartProvider>(
        builder: (context, cartProvider, child) {

          final cart = cartProvider.cartModel?.products;

          if (cart == null) {

            providerObject.getCartProvider();

            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          return ListView.builder(
            itemCount: cart.length,
            itemBuilder: (context, index) {

              return CartItem(
                item: cart[index],
              );
            },
          );
        },
      ),
    );
  }
}