import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productos_app/shared/network/http_client.dart';
import 'package:productos_app/providers/http_provider.dart';

final httpClientProvider = Provider<HttpClientManager>((ref) {
  final httpOptions = ref.watch(httpOptionsProvider);

  return HttpClientManager(options: httpOptions);
});
