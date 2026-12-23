class ClientResponse<T> {
  final int statusCode;
  final T data;
  final String? message;

  ClientResponse({required this.statusCode, required this.data, this.message});
}
