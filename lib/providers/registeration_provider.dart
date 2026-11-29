import 'package:flutter/material.dart';
import '../models/registration_model.dart';
import '../services/regestration_service.dart';

class RegistrationProvider extends ChangeNotifier {
  RegistrationModel? registrationModel;

  Future<bool> loginDataProvider({
    required String email,
    required String password,
  }) async {
    final tempModel = await RegistrationServices.loginData(
      email: email,
      password: password,
    );
    registrationModel = tempModel;
    return tempModel.status;
  }

  Future<bool> signUpDataProvider({
    required String name,
    required String phone,
    required String email,
    required String password,
  }) async {
    final tempModel = await RegistrationServices.signUpData(
      name: name,
      phone: phone,
      email: email,
      password: password,
    );
    registrationModel = tempModel;
    return tempModel.status;
  }
}
