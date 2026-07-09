import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/products_model.dart';

class CartServices {
  static Dio dio = Dio();

  ///---------------- GET CART ----------------
  static Future<ProductsModel> getCart() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    Response response = await dio.get(
      "https://e-shoppingapi.runasp.net/api/Cart",
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
        },
      ),
    );

    return ProductsModel.fromJson(response.data);
  }

  ///---------------- ADD TO CART ----------------
  static Future<void> addToCart({
    required int productId,
    required int quantity,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    await dio.post(
      "https://e-shoppingapi.runasp.net/api/Cart",
      data: {
        "productId": productId,
        "quantity": quantity,
      },
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
        },
      ),
    );
  }

  ///---------------- UPDATE QUANTITY ----------------
  static Future<void> updateCart({
    required int id,
    required int quantity,
  }) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    await dio.put(
      "https://e-shoppingapi.runasp.net/api/Cart/$id",
      data: {
        "quantity": quantity,
      },
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
        },
      ),
    );
  }

  ///---------------- DELETE ITEM ----------------
  static Future<void> deleteCart(int id) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? token = prefs.getString("token");

    await dio.delete(
      "https://e-shoppingapi.runasp.net/api/Cart/$id",
      options: Options(
        headers: {
          "Authorization": "Bearer $token",
        },
      ),
    );
  }
}