/// ===========================================
/// Environment Configuration
/// ===========================================
/// Kelas untuk mengakses environment variables dari file .env
///
/// Penggunaan:
/// ```dart
/// final baseUrl = EnvConfig.baseUrl;
/// final timeout = EnvConfig.apiTimeout;
/// ```

import 'package:flutter_dotenv/flutter_dotenv.dart';

/// EnvConfig - Singleton class untuk mengakses environment variables
///
/// Class ini menyediakan akses terpusat ke semua konfigurasi environment.
/// Pastikan memanggil [EnvConfig.load()] di main.dart sebelum runApp().
class EnvConfig {
  EnvConfig._(); // Private constructor untuk mencegah instantiation

  /// Load environment file
  ///
  /// [fileName] - Nama file environment (default: '.env')
  /// Contoh penggunaan untuk production: EnvConfig.load(fileName: '.env.production')
  static Future<void> load({String fileName = '.env'}) async {
    await dotenv.load(fileName: fileName);
  }

  // ===========================================
  // API Configuration
  // ===========================================

  /// Base URL untuk API requests
  /// Diambil dari BASE_URL di file .env
  static String get baseUrl => dotenv.env['BASE_URL'] ?? '';

  /// API Timeout dalam milliseconds
  /// Diambil dari API_TIMEOUT di file .env (default: 30000ms / 30 detik)
  static int get apiTimeout =>
      int.tryParse(dotenv.env['API_TIMEOUT'] ?? '30000') ?? 30000;

  // ===========================================
  // App Configuration
  // ===========================================

  /// Nama aplikasi
  static String get appName => dotenv.env['APP_NAME'] ?? 'GetX Boilerplate';

  /// Environment saat ini (development/production/staging)
  static String get appEnv => dotenv.env['APP_ENV'] ?? 'development';

  /// Debug mode flag
  /// True jika DEBUG_MODE=true di file .env
  static bool get debugMode =>
      dotenv.env['DEBUG_MODE']?.toLowerCase() == 'true';

  /// Check apakah environment adalah production
  static bool get isProduction => appEnv == 'production';

  /// Check apakah environment adalah development
  static bool get isDevelopment => appEnv == 'development';
}
