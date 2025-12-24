/// ===========================================
/// Detail Binding
/// ===========================================
/// Binding untuk dependency injection DetailController.

import 'package:get/get.dart';

import '../controllers/detail_controller.dart';

/// DetailBinding - Dependency injection untuk Detail module
class DetailBinding extends Bindings {
  @override
  void dependencies() {
    // DetailController tidak membutuhkan repository
    // karena hanya menampilkan data dari arguments
    Get.lazyPut<DetailController>(() => DetailController());
  }
}
