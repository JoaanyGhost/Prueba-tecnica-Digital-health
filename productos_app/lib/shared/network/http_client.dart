import 'package:dio/dio.dart';
import 'package:productos_app/shared/network/client_response.dart';
import 'package:productos_app/shared/network/http_options.dart';

class HttpClientManager {
  late Dio _dio;
  final HttpOptions options;

  HttpClientManager({required this.options}) {
    _dio = Dio(
      BaseOptions(
        baseUrl: options.baseUrl,
        headers: options.headers,
        connectTimeout: options.connectTimeout,
        receiveTimeout: options.receiveTimeout,
        sendTimeout: options.sendTimeout,
      ),
    );
  }

  Future<ClientResponse<T>> get<T>(
    String endpoint, {
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(
        endpoint,
        options: Options(headers: headers),
        queryParameters: queryParameters,
      );
      return ClientResponse<T>(
        data: response.data,
        statusCode: response.statusCode ?? 500,
        message: response.statusMessage,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  Future<ClientResponse<T>> post<T>(
    String endpoint, {
    Map<String, dynamic>? headers,
    Map<String, dynamic>? queryParameters,
    dynamic data,
  }) async {
    try {
      final response = await _dio.post(
        endpoint,
        options: Options(headers: headers),
        queryParameters: queryParameters,
        data: data,
      );
      return ClientResponse<T>(
        data: response.data,
        statusCode: response.statusCode ?? 500,
        message: response.statusMessage,
      );
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  _handleError(DioException e) {
    if (e.response != null) {
      return ClientResponse(
        data: e.response?.data,
        statusCode: e.response?.statusCode ?? 500,
        message: e.response?.statusMessage,
      );
    } else {
      return ClientResponse(data: null, statusCode: 500, message: e.message);
    }
  }
}
