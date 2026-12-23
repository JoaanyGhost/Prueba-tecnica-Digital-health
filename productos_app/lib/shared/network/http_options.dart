class HttpOptions {
  final String baseUrl;
  final Map<String, dynamic>? headers;
  final Duration? connectTimeout;
  final Duration? receiveTimeout;
  final Duration? sendTimeout;

  HttpOptions({
    required this.baseUrl,
    this.headers,
    this.connectTimeout = const Duration(milliseconds: 5000),
    this.receiveTimeout = const Duration(milliseconds: 5000),
    this.sendTimeout = const Duration(milliseconds: 5000),
  });
}
