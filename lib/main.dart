/// ===========================================
/// Main Entry Point
/// ===========================================
/// Entry point aplikasi dengan GetX initialization.
///
/// Flow startup:
/// 1. WidgetsFlutterBinding.ensureInitialized()
/// 2. Load environment variables
/// 3. Initialize GetStorage
/// 4. Initialize services (DioClient, StorageService)
/// 5. Run app dengan GetMaterialApp

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'app/core/config/env_config.dart';
import 'app/core/network/dio_client.dart';
import 'app/core/storage/storage_service.dart';
import 'app/routes/app_pages.dart';
import 'app/theme/theme.dart';

void main() async {
  // ===========================================
  // 1. Flutter Binding Initialization
  // ===========================================
  // Wajib dipanggil jika ada async operation sebelum runApp()
  WidgetsFlutterBinding.ensureInitialized();

  // ===========================================
  // 2. Load Environment Variables
  // ===========================================
  // Untuk production, ganti dengan: EnvConfig.load(fileName: '.env.production')
  await EnvConfig.load(fileName: '.env');

  // ===========================================
  // 3. Initialize GetStorage
  // ===========================================
  // GetStorage perlu di-init sebelum digunakan
  await GetStorage.init();

  // ===========================================
  // 4. Initialize Services (Dependency Injection)
  // ===========================================
  // Services yang dibutuhkan di seluruh aplikasi
  // diregistrasi sebagai permanent (tidak akan di-dispose)
  await _initServices();

  // ===========================================
  // 5. Run App
  // ===========================================
  runApp(const MyApp());
}

/// Initialize global services
///
/// Services ini akan tersedia di seluruh aplikasi
/// dan tidak akan di-dispose sampai aplikasi ditutup
Future<void> _initServices() async {
  // StorageService - Local storage wrapper
  await Get.putAsync<StorageService>(
    () async => await StorageService().init(),
    permanent: true,
  );

  // DioClient - HTTP client
  await Get.putAsync<DioClient>(
    () async => await DioClient().init(),
    permanent: true,
  );
}

/// MyApp - Root widget aplikasi
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      // ===========================================
      // App Configuration
      // ===========================================
      title: EnvConfig.appName,
      debugShowCheckedModeBanner: EnvConfig.debugMode,

      // ===========================================
      // Theme Configuration
      // ===========================================
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system, // Mengikuti system theme
      // ===========================================
      // Routing Configuration
      // ===========================================
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,

      // ===========================================
      // Default Transition
      // ===========================================
      defaultTransition: Transition.cupertino,
      transitionDuration: const Duration(milliseconds: 300),

      // ===========================================
      // Locale Configuration (Optional)
      // ===========================================
      // locale: const Locale('id', 'ID'),
      // fallbackLocale: const Locale('en', 'US'),
    );
  }
}
