import 'package:flutter/material.dart';
import '../models/registration_model.dart';
import '../services/regestration_service.dart';

class RegistrationProvider extends ChangeNotifier {
  RegistrationModel? registrationModel;

  Future<void> loginDataProvider({
    required String email,
    required String password,
  }) async {
    registrationModel = await RegistrationServices.loginData(
      email: email,
      password: password,
    );

    notifyListeners();
  }

  Future<void> signUpDataProvider({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    registrationModel = await RegistrationServices.signUpData(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );

    notifyListeners();
  }
}
