import 'package:flutter/material.dart';
import '../models/products_model.dart';
import '../services/products_service.dart';


class ProductProvider extends ChangeNotifier {

  ProductsModel? productModel;

  Future<void> getProductsProvider() async {
    print("Loading Products");
    productModel = await ProductServices.getProducts();

    notifyListeners();
  }
}