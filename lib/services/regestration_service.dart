import 'package:dio/dio.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/registration_model.dart';

class RegistrationServices {
  static Dio dio = Dio();

  static Future<RegistrationModel> loginData({
    required String email,
    required String password,
  }) async {
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/login", data: {"email": email, "password": password,},
    );

    RegistrationModel model = RegistrationModel.fromJSon(response.data);

    SharedPreferences prefs = await SharedPreferences.getInstance();

    await prefs.setString("token", model.data!["token"]);// i want only token
    // await prefs.setInt("id", model.data!["id"]);
    // await prefs.setString("name", model.data!["name"]);
    // await prefs.setString("email", model.data!["email"]);

    return model;
  }

  static Future<RegistrationModel> signUpData({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    Response response = await dio.post(
      "https://e-shoppingapi.runasp.net/api/auth/register",
      data: {
        "name": name,
        "phone": phone,
        "email": email,
        "password": password,
      },
    );

    return RegistrationModel.fromJSon(response.data);
  }
}
