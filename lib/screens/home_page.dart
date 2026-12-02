import 'package:final_demo/providers/product_provider.dart';
import 'package:final_demo/screens/cart_page.dart';
import 'package:final_demo/widgets/custom_home_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Shopping", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => CartPage()),
              );
            },
            icon: Icon(Icons.shopping_cart_sharp),
          ),
        ],
      ),
      body: Consumer<ProductProvider>(
        builder: (context, value, child) {
          final products = value.product?.products;

          if (products == null) {
            value.getAllProvider();
            return Center(child: CircularProgressIndicator());
          }

          return Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                mainAxisExtent: 250
              ),
              itemBuilder: (context, index) {
                return CustomHomePage(product: products[index]);
              },
              itemCount: products.length,
            ),
          );
        },
      ),
    );
  }
}
