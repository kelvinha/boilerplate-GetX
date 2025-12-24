/// ===========================================
/// Detail Controller
/// ===========================================
/// Controller untuk halaman Detail yang menerima data dari navigation arguments.
///
/// Contoh berbagai cara menerima data dari halaman sebelumnya:
/// 1. Single object: Get.arguments as UserModel
/// 2. Multiple data: Get.arguments as Map<String, dynamic>
/// 3. Nullable check untuk handle navigasi tanpa data

import 'package:get/get.dart';

import '../../../data/models/user_model.dart';

/// DetailController - Menerima dan mengelola data dari arguments
class DetailController extends GetxController {
  // ===========================================
  // Properties dari Arguments
  // ===========================================

  /// User data yang diterima dari arguments
  /// Bisa null jika navigasi tanpa data
  UserModel? user;

  /// Halaman asal (jika menggunakan multiple arguments)
  String? fromPage;

  /// Timestamp navigasi (jika menggunakan multiple arguments)
  String? timestamp;

  // ===========================================
  // Lifecycle Methods
  // ===========================================

  @override
  void onInit() {
    super.onInit();
    _parseArguments();
  }

  /// Parse arguments yang dikirim dari halaman sebelumnya
  ///
  /// Contoh handling berbagai tipe arguments:
  /// - UserModel langsung
  /// - Map<String, dynamic> untuk multiple data
  /// - null jika tidak ada arguments
  void _parseArguments() {
    final args = Get.arguments;

    if (args == null) {
      // ===========================================
      // Case 1: Navigasi TANPA arguments
      // ===========================================
      // Get.toNamed(Routes.DETAIL);
      print('📭 No arguments received');
      return;
    }

    if (args is UserModel) {
      // ===========================================
      // Case 2: Single object (UserModel)
      // ===========================================
      // Get.toNamed(Routes.DETAIL, arguments: user);
      user = args;
      print('👤 Received user: ${user?.name}');
    } else if (args is Map<String, dynamic>) {
      // ===========================================
      // Case 3: Multiple arguments (Map)
      // ===========================================
      // Get.toNamed(Routes.DETAIL, arguments: {'user': user, 'fromPage': 'home'});
      user = args['user'] as UserModel?;
      fromPage = args['fromPage'] as String?;
      timestamp = args['timestamp'] as String?;
      print('📦 Received multiple args: user=${user?.name}, from=$fromPage');
    }
  }

  // ===========================================
  // Navigation Methods - Kembali ke halaman sebelumnya
  // ===========================================

  /// Kembali ke halaman sebelumnya TANPA result
  void goBack() {
    Get.back();
  }

  /// Kembali ke halaman sebelumnya DENGAN result
  ///
  /// Result bisa ditangkap di halaman sebelumnya dengan:
  /// ```dart
  /// final result = await Get.toNamed(Routes.DETAIL, arguments: user);
  /// if (result != null) {
  ///   // Handle result
  /// }
  /// ```
  void goBackWithResult() {
    // Kirim data kembali ke halaman sebelumnya
    Get.back(
      result: {
        'success': true,
        'message': 'User ${user?.name} was viewed',
        'viewedAt': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Contoh kembali dengan boolean result
  void goBackWithBoolResult(bool isSuccess) {
    Get.back(result: isSuccess);
  }

  /// Contoh kembali dengan string result
  void goBackWithStringResult(String message) {
    Get.back(result: message);
  }
}
