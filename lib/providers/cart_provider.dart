import 'package:final_demo/models/cart_model.dart';
import 'package:final_demo/services/cart_service.dart';
import 'package:flutter/foundation.dart';

class CartProvider extends ChangeNotifier {
  Cart? cart;
  
  Future<void> getAllCartProvider() async {
    cart = await CartService.getAll();
    notifyListeners();
  }

  Future<void> addCartProvider({
    required int productId,
    required int quantity,
  }) async {
    await CartService.addCart(productId: productId, quantity: quantity);

    await getAllCartProvider();
    notifyListeners();
  }

  Future<void> updateCartProvider({
    required int id,
    required int quantity,
  }) async {
    await CartService.updateCart(id: id, quantity: quantity);
    await getAllCartProvider();
    notifyListeners();
  }

  Future<void> deleteCartProvider({required int id}) async {
    await CartService.deleteCart(id: id);
    await getAllCartProvider();
    notifyListeners();
  }
}
