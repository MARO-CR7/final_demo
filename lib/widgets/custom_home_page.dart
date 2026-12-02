import 'package:final_demo/models/product_model.dart';
import 'package:final_demo/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CustomHomePage extends StatelessWidget {
  final ProductModel product;

  const new({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<CartProvider>();
    return Card(
      elevation: 10,
      child: Column(
        mainAxisAlignment: .center,
        children: [
          ClipRRect(
            child: Image.network(
              product.image,
              alignment: .center,
              errorBuilder: (context, error, stackTrace) {
                return Icon(Icons.image);
              },
              width: .infinity,
              height: 90,
            ),
          ),
          Text(product.name),
          Text(product.description, maxLines: 2),
          Row(
            crossAxisAlignment: .center,
            mainAxisSize: .min,
            mainAxisAlignment: .center,
            children: [
              Text(
                "${product.price}",
                style: TextStyle(color: Colors.black, fontWeight: .bold),
              ),

              FilledButton.icon(
                onPressed: () async {
                  await provider.addCartProvider(
                    productId: product.id,
                    quantity: 1,
                  );
                },
                label: Text("Add to Cart"),
                icon: Icon(Icons.add_shopping_cart),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
