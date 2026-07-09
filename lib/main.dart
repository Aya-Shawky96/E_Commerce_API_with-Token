import 'package:e_shopping_api/providers/cart_provider.dart';
import 'package:e_shopping_api/providers/products_provider.dart';
import 'package:e_shopping_api/providers/registeration_provider.dart';
import 'package:e_shopping_api/screens/login.dart';
import 'package:e_shopping_api/screens/products.dart';
import 'package:e_shopping_api/screens/sign_up.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
  return  MultiProvider(
      providers:
      [
        ChangeNotifierProvider(create: (context) => RegistrationProvider(),),
        ChangeNotifierProvider(create: (context) => ProductProvider(),),
        ChangeNotifierProvider(create: (context) => CartProvider(),),


      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),

    );
  }
}
