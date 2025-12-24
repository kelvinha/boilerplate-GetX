/// ===========================================
/// API Endpoints
/// ===========================================
/// Kelas untuk menyimpan semua endpoint API
///
/// Gunakan class ini untuk menghindari hardcoded strings di repository/controller.
/// Base URL sudah dihandle oleh DioClient, jadi cukup define path saja.

/// ApiEndpoints - Kumpulan konstanta endpoint API
///
/// Semua endpoint didefinisikan di sini untuk:
/// 1. Centralized management - Mudah untuk update/maintenance
/// 2. Type safety - Menghindari typo pada URL
/// 3. Reusability - Bisa digunakan di berbagai repository
class ApiEndpoints {
  ApiEndpoints._(); // Private constructor

  // ===========================================
  // User Endpoints
  // ===========================================

  /// GET /users - Mengambil daftar semua users
  static const String users = '/users';

  /// GET /users/{id} - Mengambil detail user berdasarkan ID
  static String userById(int id) => '/users/$id';

  /// POST /users - Membuat user baru
  static const String createUser = '/users';

  // ===========================================
  // Post Endpoints (Contoh tambahan)
  // ===========================================

  /// GET /posts - Mengambil daftar semua posts
  static const String posts = '/posts';

  /// GET /posts/{id} - Mengambil detail post berdasarkan ID
  static String postById(int id) => '/posts/$id';

  /// POST /posts - Membuat post baru
  static const String createPost = '/posts';
}
