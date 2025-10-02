import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';

import '../config/env.dart';

@lazySingleton
class ApiService {
  final Dio _dio;
  Dio get dio => _dio;

  ApiService() : _dio = Dio() {
    _dio.options.baseUrl = Env.baseUrl;
    _dio.options.connectTimeout = const Duration(seconds: 10);
    _dio.options.receiveTimeout = const Duration(seconds: 10);
  }

  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
  }) async {
    try {
      final response = await _dio.get(path, queryParameters: queryParameters);
      return response;
    } on DioException catch (e) {
      throw Exception('API Error: ${e.message}');
    }
  }
}
