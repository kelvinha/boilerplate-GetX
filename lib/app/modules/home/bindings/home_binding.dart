/// ===========================================
/// Home Binding
/// ===========================================
/// Binding untuk dependency injection HomeController dan dependencies-nya.
///
/// Binding dipanggil secara otomatis saat navigasi ke halaman Home.
/// Semua dependencies yang dibutuhkan HomeController di-inject di sini.

import 'package:get/get.dart';

import '../../../core/network/dio_client.dart';
import '../../../core/storage/storage_service.dart';
import '../../../data/repositories/user_repository.dart';
import '../controllers/home_controller.dart';

/// HomeBinding - Dependency injection untuk Home module
///
/// Implements Bindings untuk lazy loading dependencies.
/// Dependencies hanya di-create saat halaman Home diakses.
class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // ===========================================
    // Repository Injection
    // ===========================================
    // UserRepository membutuhkan DioClient dan StorageService
    // yang sudah di-inject di main.dart sebagai permanent services
    Get.lazyPut<UserRepository>(
      () => UserRepository(
        dioClient: Get.find<DioClient>(),
        storageService: Get.find<StorageService>(),
      ),
    );

    // ===========================================
    // Controller Injection
    // ===========================================
    // HomeController membutuhkan UserRepository
    Get.lazyPut<HomeController>(
      () => HomeController(userRepository: Get.find<UserRepository>()),
    );
  }
}
