/// ===========================================
/// App Constants
/// ===========================================
/// Kumpulan konstanta yang digunakan di seluruh aplikasi.
///
/// Pisahkan konstanta berdasarkan kategori untuk kemudahan maintenance.

/// StorageKeys - Konstanta key untuk local storage
///
/// Gunakan konstanta ini saat menyimpan/mengambil data dari StorageService
/// untuk menghindari typo dan memudahkan refactoring.
class StorageKeys {
  StorageKeys._(); // Private constructor

  // User Data Keys
  static const String userId = 'user_id';
  static const String userName = 'user_name';
  static const String userEmail = 'user_email';
  static const String authToken = 'auth_token';

  // App Settings Keys
  static const String isDarkMode = 'is_dark_mode';
  static const String languageCode = 'language_code';
  static const String isFirstLaunch = 'is_first_launch';

  // Cache Keys
  static const String cachedUsers = 'cached_users';
  static const String lastFetchTime = 'last_fetch_time';
}

/// AppDurations - Konstanta durasi untuk animasi dan delay
class AppDurations {
  AppDurations._();

  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationNormal = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);

  static const Duration snackbarDuration = Duration(seconds: 3);
  static const Duration splashDuration = Duration(seconds: 2);
}

/// AppSizes - Konstanta ukuran untuk spacing, padding, dan radius
class AppSizes {
  AppSizes._();

  // Padding & Margin
  static const double paddingXS = 4.0;
  static const double paddingS = 8.0;
  static const double paddingM = 16.0;
  static const double paddingL = 24.0;
  static const double paddingXL = 32.0;

  // Border Radius
  static const double radiusS = 4.0;
  static const double radiusM = 8.0;
  static const double radiusL = 12.0;
  static const double radiusXL = 16.0;
  static const double radiusRound = 100.0;

  // Icon Sizes
  static const double iconS = 16.0;
  static const double iconM = 24.0;
  static const double iconL = 32.0;
  static const double iconXL = 48.0;
}
