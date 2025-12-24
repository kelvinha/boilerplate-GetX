/// ===========================================
/// Storage Service
/// ===========================================
/// Wrapper untuk GetStorage yang menyediakan interface untuk local storage.
///
/// Fitur:
/// - Menyimpan data primitif (String, int, double, bool)
/// - Menyimpan data kompleks (List, Map)
/// - Operasi async-safe
/// - Type-safe getters

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../values/app_constants.dart';

/// StorageService - Wrapper class untuk GetStorage
///
/// Class ini menyediakan interface yang bersih untuk operasi local storage.
/// Extends GetxService agar lifecycle dimanage oleh GetX.
///
/// Penggunaan:
/// ```dart
/// final storage = Get.find<StorageService>();
///
/// // Menyimpan data
/// storage.saveData(StorageKeys.userId, 123);
///
/// // Mengambil data
/// final userId = storage.getData<int>(StorageKeys.userId);
/// ```
class StorageService extends GetxService {
  late final GetStorage _storage;

  /// Initialize StorageService
  ///
  /// Harus dipanggil sebelum menggunakan storage.
  /// Biasanya dipanggil di main.dart sebelum runApp().
  Future<StorageService> init() async {
    _storage = GetStorage();
    return this;
  }

  // ===========================================
  // Basic Operations
  // ===========================================

  /// Menyimpan data ke local storage
  ///
  /// [key] - Unique key untuk data (gunakan StorageKeys untuk consistency)
  /// [value] - Data yang akan disimpan (bisa primitif atau JSON-serializable object)
  ///
  /// Contoh:
  /// ```dart
  /// storage.saveData(StorageKeys.userName, 'John Doe');
  /// storage.saveData(StorageKeys.userProfile, userModel.toJson());
  /// ```
  Future<void> saveData<T>(String key, T value) async {
    await _storage.write(key, value);
  }

  /// Mengambil data dari local storage
  ///
  /// [key] - Key dari data yang ingin diambil
  /// [defaultValue] - Nilai default jika data tidak ditemukan
  ///
  /// Returns: Data dengan type T, atau null jika tidak ditemukan
  ///
  /// Contoh:
  /// ```dart
  /// final userName = storage.getData<String>(StorageKeys.userName);
  /// final age = storage.getData<int>(StorageKeys.age, defaultValue: 0);
  /// ```
  T? getData<T>(String key, {T? defaultValue}) {
    return _storage.read<T>(key) ?? defaultValue;
  }

  /// Menghapus data spesifik dari local storage
  ///
  /// [key] - Key dari data yang ingin dihapus
  Future<void> removeData(String key) async {
    await _storage.remove(key);
  }

  /// Menghapus semua data dari local storage
  ///
  /// ⚠️ WARNING: Operasi ini akan menghapus SEMUA data tersimpan!
  /// Gunakan dengan hati-hati, biasanya untuk logout/clear cache.
  Future<void> clearAll() async {
    await _storage.erase();
  }

  /// Check apakah key tertentu ada di storage
  ///
  /// [key] - Key yang ingin dicek
  /// Returns: true jika key ada, false jika tidak
  bool hasData(String key) {
    return _storage.hasData(key);
  }

  // ===========================================
  // Specialized Getters/Setters
  // ===========================================

  /// Menyimpan user ID yang login
  Future<void> saveUserId(int userId) async {
    await saveData(StorageKeys.userId, userId);
  }

  /// Mengambil user ID yang tersimpan
  int? get userId => getData<int>(StorageKeys.userId);

  /// Menyimpan user name
  Future<void> saveUserName(String name) async {
    await saveData(StorageKeys.userName, name);
  }

  /// Mengambil user name yang tersimpan
  String? get userName => getData<String>(StorageKeys.userName);

  /// Menyimpan user email
  Future<void> saveUserEmail(String email) async {
    await saveData(StorageKeys.userEmail, email);
  }

  /// Mengambil user email yang tersimpan
  String? get userEmail => getData<String>(StorageKeys.userEmail);

  /// Menyimpan token autentikasi
  Future<void> saveAuthToken(String token) async {
    await saveData(StorageKeys.authToken, token);
  }

  /// Mengambil token autentikasi
  String? get authToken => getData<String>(StorageKeys.authToken);

  /// Check apakah user sudah login (memiliki auth token)
  bool get isLoggedIn => authToken != null && authToken!.isNotEmpty;

  /// Clear semua data user (untuk logout)
  Future<void> clearUserData() async {
    await removeData(StorageKeys.userId);
    await removeData(StorageKeys.userName);
    await removeData(StorageKeys.userEmail);
    await removeData(StorageKeys.authToken);
  }
}
