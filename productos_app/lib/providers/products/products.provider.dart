import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productos_app/models/create_product_request.dart';
import 'package:productos_app/models/product.dart';
import 'package:productos_app/providers/products/product_service_provider.dart';

final productsProvider =
    AsyncNotifierProvider<ProductsController, List<Product>>(
      ProductsController.new,
    );

class ProductsController extends AsyncNotifier<List<Product>> {
  @override
  Future<List<Product>> build() async {
    return await getProducts();
  }

  Future<List<Product>> getProducts() async {
    return await ref.read(productServiceProvider).getProducts();
  }

  Future<void> createProduct(CreateProductRequest product) async {
    return await ref.read(productServiceProvider).createProduct(product);
  }
}
