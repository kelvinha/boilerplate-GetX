/// ===========================================
/// User Repository
/// ===========================================
/// Repository untuk operasi data user.
///
/// Repository bertanggung jawab untuk:
/// - Fetching data dari API (GET)
/// - Submitting data ke API (POST)
/// - Caching data ke local storage
/// - Error handling dan data transformation

import 'package:dio/dio.dart';

import '../../core/network/api_endpoints.dart';
import '../../core/network/dio_client.dart';
import '../../core/storage/storage_service.dart';
import '../../core/values/app_constants.dart';
import '../models/user_model.dart';

/// UserRepository - Data access layer untuk User
///
/// Class ini mengimplementasikan Repository Pattern untuk:
/// - Abstraksi data source (API vs Local)
/// - Centralized error handling
/// - Data caching
///
/// Penggunaan:
/// ```dart
/// final repo = UserRepository();
///
/// // Fetch users dari API
/// final users = await repo.fetchUsers();
///
/// // Create user baru
/// final newUser = await repo.createUser(userModel);
/// ```
class UserRepository {
  final DioClient _dioClient;
  final StorageService _storageService;

  UserRepository({
    required DioClient dioClient,
    required StorageService storageService,
  }) : _dioClient = dioClient,
       _storageService = storageService;

  // ===========================================
  // GET Request - Fetch Data
  // ===========================================

  /// Fetch semua users dari API
  ///
  /// Method ini:
  /// 1. Memanggil GET /users endpoint
  /// 2. Parse response ke List<UserModel>
  /// 3. Menyimpan user pertama ke local storage (contoh caching)
  ///
  /// Returns: List<UserModel> dari API
  /// Throws: Exception jika terjadi error
  Future<List<UserModel>> fetchUsers() async {
    try {
      // 1. Request ke API
      final response = await _dioClient.get(ApiEndpoints.users);

      // 2. Parse response ke list of UserModel
      final List<dynamic> data = response.data as List<dynamic>;
      final users = data
          .map((json) => UserModel.fromJson(json as Map<String, dynamic>))
          .toList();

      // 3. [CONTOH] Simpan user pertama ke local storage
      //    Ini mendemonstrasikan cara menyimpan response ke GetStorage
      if (users.isNotEmpty) {
        await _saveFirstUserToStorage(users.first);
      }

      return users;
    } on DioException catch (e) {
      // Handle Dio specific errors
      throw _handleDioError(e);
    } catch (e) {
      // Handle general errors
      throw Exception('Failed to fetch users: $e');
    }
  }

  /// Fetch user berdasarkan ID
  ///
  /// [userId] - ID user yang ingin diambil
  /// Returns: UserModel dari API
  Future<UserModel> fetchUserById(int userId) async {
    try {
      final response = await _dioClient.get(ApiEndpoints.userById(userId));
      return UserModel.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to fetch user: $e');
    }
  }

  // ===========================================
  // POST Request - Submit Data
  // ===========================================

  /// Create user baru
  ///
  /// [user] - UserModel yang akan dibuat
  ///
  /// Method ini:
  /// 1. Convert UserModel ke JSON
  /// 2. POST ke API
  /// 3. Parse response dan return UserModel baru dengan ID dari server
  ///
  /// Returns: UserModel yang sudah dibuat (dengan ID dari server)
  Future<UserModel> createUser(UserModel user) async {
    try {
      // 1. Prepare request body
      final requestData = user.toJson();

      // 2. POST ke API
      final response = await _dioClient.post(
        ApiEndpoints.createUser,
        data: requestData,
      );

      // 3. Parse response
      final createdUser = UserModel.fromJson(
        response.data as Map<String, dynamic>,
      );

      // 4. [OPTIONAL] Simpan user yang baru dibuat ke storage
      await _storageService.saveData(StorageKeys.userId, createdUser.id);

      return createdUser;
    } on DioException catch (e) {
      throw _handleDioError(e);
    } catch (e) {
      throw Exception('Failed to create user: $e');
    }
  }

  // ===========================================
  // Local Storage Operations
  // ===========================================

  /// Menyimpan user pertama ke local storage
  ///
  /// Contoh implementasi caching - menyimpan satu value dari response API
  Future<void> _saveFirstUserToStorage(UserModel user) async {
    // Simpan ID user
    await _storageService.saveUserId(user.id ?? 0);

    // Simpan nama user
    await _storageService.saveUserName(user.name ?? '');

    // Simpan email user
    await _storageService.saveUserEmail(user.email ?? '');

    print('💾 Saved user to storage: ${user.name}');
  }

  /// Mengambil user yang tersimpan di local storage
  ///
  /// Returns: Map berisi data user dari storage, atau null jika tidak ada
  Map<String, dynamic>? getCachedUserData() {
    final userId = _storageService.userId;
    final userName = _storageService.userName;
    final userEmail = _storageService.userEmail;

    if (userId == null) return null;

    return {'id': userId, 'name': userName, 'email': userEmail};
  }

  // ===========================================
  // Error Handling
  // ===========================================

  /// Handle Dio errors dan convert ke user-friendly message
  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
        return Exception(
          'Connection timeout. Please check your internet connection.',
        );
      case DioExceptionType.sendTimeout:
        return Exception('Send timeout. Please try again.');
      case DioExceptionType.receiveTimeout:
        return Exception('Server took too long to respond. Please try again.');
      case DioExceptionType.badResponse:
        return _handleBadResponse(e.response);
      case DioExceptionType.cancel:
        return Exception('Request was cancelled.');
      case DioExceptionType.connectionError:
        return Exception('No internet connection. Please check your network.');
      default:
        return Exception('An unexpected error occurred. Please try again.');
    }
  }

  /// Handle bad response codes
  Exception _handleBadResponse(Response? response) {
    if (response == null) {
      return Exception('Unknown error occurred.');
    }

    switch (response.statusCode) {
      case 400:
        return Exception('Bad request. Please check your input.');
      case 401:
        return Exception('Unauthorized. Please login again.');
      case 403:
        return Exception('Forbidden. You don\'t have permission.');
      case 404:
        return Exception('Resource not found.');
      case 500:
        return Exception('Server error. Please try again later.');
      default:
        return Exception(
          'Error ${response.statusCode}: ${response.statusMessage}',
        );
    }
  }
}
