/// ===========================================
/// App Pages
/// ===========================================
/// Konfigurasi routing GetX dengan GetPage.
///
/// Setiap GetPage mendefinisikan:
/// - name: Route name (dari Routes class)
/// - page: Builder function untuk View
/// - binding: Binding untuk dependency injection
/// - transition: Animasi transisi (optional)

import 'package:get/get.dart';

import '../modules/detail/bindings/detail_binding.dart';
import '../modules/detail/views/detail_view.dart';
import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import 'app_routes.dart';

/// AppPages - Konfigurasi semua halaman aplikasi
///
/// Class ini berisi list semua GetPage yang ada di aplikasi.
/// Setiap halaman didaftarkan dengan route name, page builder, dan binding.
class AppPages {
  AppPages._();

  /// Initial route - halaman pertama yang ditampilkan
  static const String INITIAL = Routes.HOME;

  /// Daftar semua pages dalam aplikasi
  static final routes = <GetPage>[
    // ===========================================
    // Home Page
    // ===========================================
    GetPage(
      name: Routes.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
      // Transition animation saat masuk ke halaman ini
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // ===========================================
    // Detail Page - Contoh navigasi dengan arguments
    // ===========================================
    GetPage(
      name: Routes.DETAIL,
      page: () => const DetailView(),
      binding: DetailBinding(),
      // Slide animation untuk detail page
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 300),
    ),

    // ===========================================
    // Tambahkan halaman lain di sini
    // ===========================================
    // GetPage(
    //   name: Routes.SETTINGS,
    //   page: () => const SettingsView(),
    //   binding: SettingsBinding(),
    // ),
  ];
}
