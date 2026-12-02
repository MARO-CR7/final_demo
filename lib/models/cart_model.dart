class CartModel {
  final int id;
  final int productId;
  final String productName;
  final double price;
  final String image;
  final int quantity;

  new({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.image,
    required this.quantity,
  });
}

class Cart {
  final List<CartModel> carts;

  new({required this.carts});

  factory Cart.fromJson(Map<String, dynamic> json) {
    final tempList = json["data"]
        .map<CartModel>(
          (item) => CartModel(
            id: item["id"],
            productName: item["productName"],
            price: item["price"],
            image: item["image"],
            productId: item["productId"],
            quantity: item["quantity"],
          ),
        )
        .toList();

    return Cart(carts: tempList);
  }
}
