import 'package:final_demo/models/cart_model.dart';
import 'package:final_demo/providers/cart_provider.dart';
import 'package:final_demo/widgets/custom_cart_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Your Cart", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.indigo,
      ),
      body: Consumer<CartProvider>(
        builder: (context, value, child) {
          final carts = value.cart?.carts;

          if (carts == null) {
            value.getAllCartProvider();
            return Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: carts.length,
            itemBuilder: ((context, index) {
              return CustomCartPage(cart: carts[index]);
            }),
          );
        },
      ),
    );
  }
}
