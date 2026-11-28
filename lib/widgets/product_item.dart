import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/cart_provider.dart';
import '../models/products_model.dart';

class ProductItem extends StatelessWidget {
  final ProductModel product;

  const ProductItem({required this.product, super.key});
  @override
  Widget build(BuildContext context) {
    var providerObject = Provider.of<CartProvider>(context, listen: false);

    return Card(
      margin: const EdgeInsets.all(10),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Image.network(
              product.image,
              height: 120,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 120,
                color: Colors.grey.shade300,
                child: const Icon(Icons.image, size: 40, color: Colors.grey),
              ),
            ),

            const SizedBox(height: 10),

            Text(
              product.name,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            Text(product.description),

            const SizedBox(height: 10),

            Text(
              "\$${product.price}",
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
                  productId: product.id,
                  quantity: 1,
                );

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Added Successfully")),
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
