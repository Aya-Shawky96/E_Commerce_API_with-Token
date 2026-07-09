import 'package:dio/dio.dart';
import '../models/products_model.dart';

class ProductServices {
  static Dio dio = Dio();

  static Future<ProductsModel> getProducts() async {
    Response response = await dio.get(
      "https://e-shoppingapi.runasp.net/api/products",
    );

    print(response.data);

    return ProductsModel.fromJson(response.data);
  }
}