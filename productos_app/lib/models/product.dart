class Product {
  final int id;
  final String name;
  final String code;
  final double price;
  final int stock;
  final int categoryId;

  Product({
    required this.id,
    required this.name,
    required this.code,
    required this.price,
    required this.stock,
    required this.categoryId,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'code': code,
      'price': price,
      'stock': stock,
      'categoryId': categoryId,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      name: json['name'],
      code: json['code'],
      price: json['price'],
      stock: json['stock'],
      categoryId: json['categoryId'],
    );
  }
}
