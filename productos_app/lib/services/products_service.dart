import 'package:productos_app/models/create_product_request.dart';
import 'package:productos_app/models/product.dart';
import 'package:productos_app/shared/network/http_client.dart';

class ProductsService {
  final HttpClientManager _httpClient;

  ProductsService({required this._httpClient});

  Future<List<Product>> getProducts() async {
    try {
      final response = await _httpClient.get<List<dynamic>>('/products');
      final List<dynamic> data = response.data;
      return data.map((item) => Product.fromJson(item)).toList();
    } catch (e) {
      print('Error: $e');
      throw Exception('Failed to load products: $e');
    }
  }

  Future<void> createProduct(CreateProductRequest request) async {
    try {
      await _httpClient.post('/products', data: request.toJson());
    } catch (e) {
      throw Exception('Failed to create product: $e');
    }
  }
}
