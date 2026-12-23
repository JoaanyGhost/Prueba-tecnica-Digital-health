class CreateProductRequest {
  final String name;
  final String code;
  final double price;
  final int stock;
  final int categoryId;

  CreateProductRequest({
    required this.name,
    required this.code,
    required this.price,
    required this.stock,
    required this.categoryId,
  });

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'code': code,
      'price': price,
      'stock': stock,
      'categoryId': categoryId,
    };
  }
}
