import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productos_app/services/products_service.dart';
import 'package:productos_app/providers/http_client_provider.dart';

final productServiceProvider = Provider<ProductsService>((ref) {
  final httpClient = ref.watch(httpClientProvider);
  return ProductsService(httpClient: httpClient);
});
