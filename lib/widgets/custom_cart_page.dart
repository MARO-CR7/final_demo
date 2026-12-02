import 'package:final_demo/models/cart_model.dart';
import 'package:final_demo/providers/cart_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:provider/provider.dart';

class CustomCartPage extends StatelessWidget {
  final CartModel cart;

  const new({super.key, required this.cart});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      child: ListTile(
        leading: ClipRRect(
          child: Image.network(
            cart.image,
            errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.image);
            },
          ),
        ),
        title: Text(cart.productName),
        subtitle: Text("${cart.price * cart.quantity}"),
        trailing: Row(
            mainAxisSize: .min,
            children: [
              IconButton(
                onPressed: () {
                  context.read<CartProvider>().updateCartProvider(
                    id: cart.id,
                    quantity: cart.quantity + 1,
                  );
                },
                icon: Icon(Icons.add),
              ),
          
              Text("${cart.quantity}"),
          
              IconButton(
                onPressed: () {
                  if (cart.quantity > 1) {
                    context.read<CartProvider>().updateCartProvider(
                      id: cart.id,
                      quantity: cart.quantity - 1,
                    );
                  }
                },
                icon: Icon(Icons.remove),
              ),
          
              IconButton(
                onPressed: () {
                  context.read<CartProvider>().deleteCartProvider(id: cart.id);
                },
                icon: Icon(Icons.highlight_remove),
              ),
            ],
          ),
        ),
      );
  }
}
