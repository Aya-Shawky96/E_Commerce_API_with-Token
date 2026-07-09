import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';

class ProductItem extends StatelessWidget {
  final Map<String, dynamic> item;

  const ProductItem({
    required this.item,
    super.key,
  });
  @override
  Widget build(BuildContext context) {

    var providerObject = Provider.of<CartProvider>(
      context,
      listen: false,
    );

    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [

            Image.network(
              item["image"],
              height: 120,
              fit: BoxFit.cover,
            ),

            const SizedBox(height: 10),

            Text(
              item["name"],
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(item["description"]),

            const SizedBox(height: 10),

            Text(
              "\$${item["price"]}",
              style: const TextStyle(
                color: Colors.green,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: () async {

                await providerObject.addToCartProvider(
                  productId: item["id"],
                  quantity: 1,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Added Successfully"),
                  ),
                );
              },
              child: const Text("Add To Cart"),
            ),
          ],
        ),
      ),
    );

  }
}