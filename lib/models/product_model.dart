class ProductModel {
  final int id;
  final String name;
  final double price;
  final String image;
  final String description;

  new({
    required this.id,
    required this.name,
    required this.price,
    required this.image,
    required this.description,
  });
}

class Product {
  final List<ProductModel> products;

  new({required this.products});

  factory Product.fromJson(Map<String, dynamic> json) {
    final tempList = json["data"].map<ProductModel>(
      (item) => ProductModel(
        id: item["id"],
        name: item["name"],
        price: item["price"],
        image: item["image"],
        description: item["description"],
      ),
    ).toList();
    return Product(products: tempList);
  }
}
