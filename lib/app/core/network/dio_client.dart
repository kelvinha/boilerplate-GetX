/// ===========================================
/// Dio HTTP Client
/// ===========================================
/// HTTP Client menggunakan Dio dengan Chucker interceptor untuk debugging.
///
/// Fitur:
/// - Base URL dari environment config
/// - Timeout configuration
/// - Chucker interceptor untuk inspect HTTP requests/responses
/// - Centralized error handling

import 'package:chucker_flutter/chucker_flutter.dart';
import 'package:dio/dio.dart';
import 'package:get/get.dart'
    hide Response; // Hide Response to avoid conflict with Dio

import '../config/env_config.dart';

/// DioClient - Wrapper class untuk Dio HTTP client
///
/// Class ini menyediakan instance Dio yang sudah dikonfigurasi dengan:
/// - Base URL dari EnvConfig
/// - Connect, receive, send timeout
/// - Chucker interceptor untuk debugging (hanya di debug mode)
///
/// Penggunaan:
/// ```dart
/// final dioClient = Get.find<DioClient>();
/// final response = await dioClient.get('/users');
/// ```
class DioClient extends GetxService {
  late final Dio _dio;

  /// Getter untuk akses Dio instance
  Dio get dio => _dio;

  /// Initialize DioClient
  ///
  /// Method ini dipanggil saat dependency injection di binding.
  /// Mengkonfigurasi Dio dengan base options dan interceptors.
  Future<DioClient> init() async {
    _dio = Dio(_baseOptions);
    _setupInterceptors();
    return this;
  }

  /// Base options untuk Dio
  /// Mengambil konfigurasi dari EnvConfig
  BaseOptions get _baseOptions => BaseOptions(
    baseUrl: EnvConfig.baseUrl,
    connectTimeout: Duration(milliseconds: EnvConfig.apiTimeout),
    receiveTimeout: Duration(milliseconds: EnvConfig.apiTimeout),
    sendTimeout: Duration(milliseconds: EnvConfig.apiTimeout),
    headers: {'Content-Type': 'application/json', 'Accept': 'application/json'},
  );

  /// Setup interceptors
  ///
  /// Menambahkan Chucker interceptor jika debug mode aktif.
  /// Chucker memungkinkan inspect HTTP traffic via notification/shake.
  void _setupInterceptors() {
    // Chucker interceptor - HTTP inspector untuk debugging
    // Shake device atau tap notification untuk melihat HTTP logs
    if (EnvConfig.debugMode) {
      _dio.interceptors.add(ChuckerDioInterceptor());
    }

    // Custom logging interceptor
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          // Log request (bisa ditambahkan logging ke console/firebase)
          print('🚀 REQUEST[${options.method}] => PATH: ${options.path}');
          return handler.next(options);
        },
        onResponse: (response, handler) {
          // Log response
          print(
            '✅ RESPONSE[${response.statusCode}] => PATH: ${response.requestOptions.path}',
          );
          return handler.next(response);
        },
        onError: (DioException e, handler) {
          // Log error
          print(
            '❌ ERROR[${e.response?.statusCode}] => PATH: ${e.requestOptions.path}',
          );
          print('❌ ERROR MESSAGE: ${e.message}');
          return handler.next(e);
        },
      ),
    );
  }

  // ===========================================
  // HTTP Methods
  // ===========================================

  /// GET Request
  ///
  /// [path] - Endpoint path (tanpa base URL)
  /// [queryParameters] - Query parameters (optional)
  ///
  /// Returns: Response dari server
  /// Throws: DioException jika terjadi error
  Future<Response> get(
    String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.get(
      path,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// POST Request
  ///
  /// [path] - Endpoint path (tanpa base URL)
  /// [data] - Request body
  /// [queryParameters] - Query parameters (optional)
  ///
  /// Returns: Response dari server
  /// Throws: DioException jika terjadi error
  Future<Response> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.post(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// PUT Request
  ///
  /// [path] - Endpoint path (tanpa base URL)
  /// [data] - Request body
  Future<Response> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.put(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }

  /// DELETE Request
  ///
  /// [path] - Endpoint path (tanpa base URL)
  Future<Response> delete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
  }) async {
    return await _dio.delete(
      path,
      data: data,
      queryParameters: queryParameters,
      options: options,
    );
  }
}
