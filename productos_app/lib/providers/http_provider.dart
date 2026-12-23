import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:productos_app/shared/network/http_options.dart';

final httpOptionsProvider = Provider<HttpOptions>((ref) {
  return HttpOptions(
    baseUrl: 'http://192.168.1.6:5000/api',
    headers: {'Content-Type': 'application/json'},
  );
});
