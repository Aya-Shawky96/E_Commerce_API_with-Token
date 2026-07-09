import 'package:flutter/material.dart';
import '../models/products_model.dart';
import '../services/cart_service.dart';

class CartProvider extends ChangeNotifier {

  ProductsModel? cartModel;

  ///---------------- GET CART ----------------
  Future<void> getCartProvider() async {
    cartModel = await CartServices.getCart();

    notifyListeners();
  }

  ///---------------- ADD TO CART ----------------
  Future<void> addToCartProvider({
    required int productId,
    required int quantity,
  }) async {

    await CartServices.addToCart(
      productId: productId,
      quantity: quantity,
    );

    await getCartProvider();
  }

  ///---------------- UPDATE CART ----------------
  Future<void> updateCartProvider({
    required int id,
    required int quantity,
  }) async {

    await CartServices.updateCart(
      id: id,
      quantity: quantity,
    );

    await getCartProvider();
  }

  ///---------------- DELETE CART ----------------
  Future<void> deleteCartProvider(int id) async {

    await CartServices.deleteCart(id);

    await getCartProvider();
  }
}