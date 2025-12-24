/// ===========================================
/// App Routes
/// ===========================================
/// Definisi route names sebagai konstanta.
///
/// Gunakan class ini untuk navigasi agar type-safe dan menghindari typo.
///
/// Contoh penggunaan:
/// ```dart
/// Get.toNamed(Routes.HOME);
/// Get.toNamed(Routes.DETAIL);
/// ```

/// Routes - Konstanta nama route
///
/// Semua route name didefinisikan di sini sebagai single source of truth.
abstract class Routes {
  Routes._();

  // Root Routes
  static const String HOME = '/home';
  static const String DETAIL = '/detail';

  // Auth Routes (contoh untuk expansion)
  // static const String LOGIN = '/login';
  // static const String REGISTER = '/register';

  // Settings Routes (contoh untuk expansion)
  // static const String SETTINGS = '/settings';
  // static const String PROFILE = '/profile';
}
