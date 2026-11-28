import 'package:flutter/material.dart';
import '../models/products_model.dart';
import '../services/products_service.dart';

class ProductProvider extends ChangeNotifier {
  ProductsModel? productModel;

  Future<void> getProductsProvider() async {
    productModel = await ProductServices.getProducts();

    notifyListeners();
  }
}
