import 'package:final_demo/providers/auth_provider.dart';
import 'package:final_demo/providers/cart_provider.dart';
import 'package:final_demo/providers/product_provider.dart';
import 'package:final_demo/screens/home_page.dart';
import 'package:final_demo/screens/login_page.dart';
import 'package:final_demo/screens/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AuthProvider()),
        ChangeNotifierProvider(create: (context) => ProductProvider()),
        ChangeNotifierProvider(create: (context) => CartProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        debugShowCheckedModeBanner: false,
        home: LoginPage(),
      ),
    );
  }
}
