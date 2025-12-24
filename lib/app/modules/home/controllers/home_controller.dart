/// ===========================================
/// Home Controller
/// ===========================================
/// Controller untuk halaman Home dengan StateMixin.
///
/// StateMixin menyediakan status management built-in:
/// - RxStatus.loading() - Menampilkan loading indicator
/// - RxStatus.success() - Data berhasil dimuat
/// - RxStatus.error(message) - Terjadi error
/// - RxStatus.empty() - Data kosong
///
/// Penggunaan StateMixin di View:
/// ```dart
/// controller.obx(
///   (state) => SuccessWidget(data: state),
///   onLoading: LoadingWidget(),
///   onError: (error) => ErrorWidget(message: error),
///   onEmpty: EmptyWidget(),
/// )
/// ```

import 'package:get/get.dart';

import '../../../data/models/user_model.dart';
import '../../../data/repositories/user_repository.dart';
import '../../../routes/app_routes.dart';

/// HomeController - Controller dengan StateMixin untuk state management
///
/// Menggunakan StateMixin<List<UserModel>> karena state utama adalah list users.
/// StateMixin otomatis handle loading/success/error states.
class HomeController extends GetxController with StateMixin<List<UserModel>> {
  final UserRepository _userRepository;

  HomeController({required UserRepository userRepository})
    : _userRepository = userRepository;

  // ===========================================
  // Lifecycle Methods
  // ===========================================

  @override
  void onInit() {
    super.onInit();
    // Fetch data saat controller diinisialisasi
    fetchUsers();
  }

  // ===========================================
  // Data Fetching - GET Request
  // ===========================================

  /// Fetch users dari API
  ///
  /// Method ini:
  /// 1. Set status ke loading
  /// 2. Call repository untuk fetch data
  /// 3. Set status ke success/error/empty berdasarkan hasil
  Future<void> fetchUsers() async {
    try {
      // 1. Set loading state
      change(null, status: RxStatus.loading());

      // 2. Fetch data dari repository
      final users = await _userRepository.fetchUsers();

      // 3. Set success/empty state berdasarkan hasil
      if (users.isEmpty) {
        change(null, status: RxStatus.empty());
      } else {
        change(users, status: RxStatus.success());
      }
    } catch (e) {
      // 4. Set error state dengan message
      change(null, status: RxStatus.error(e.toString()));
    }
  }

  // ===========================================
  // Data Submission - POST Request
  // ===========================================

  /// Create user baru
  ///
  /// Contoh POST request dengan loading state handling.
  /// [user] - UserModel baru yang akan dibuat
  Future<void> createUser(UserModel user) async {
    try {
      // Set loading
      change(state, status: RxStatus.loading());

      // POST ke API
      final newUser = await _userRepository.createUser(user);

      // Tampilkan snackbar success
      Get.snackbar(
        'Success',
        'User ${newUser.name} created successfully!',
        snackPosition: SnackPosition.BOTTOM,
      );

      // Refresh data
      await fetchUsers();
    } catch (e) {
      // Set error state
      change(state, status: RxStatus.error(e.toString()));

      // Tampilkan snackbar error
      Get.snackbar('Error', e.toString(), snackPosition: SnackPosition.BOTTOM);
    }
  }

  // ===========================================
  // Navigation Methods
  // ===========================================

  /// Navigasi ke halaman Detail TANPA data
  ///
  /// Contoh navigasi sederhana tanpa passing arguments
  void goToDetail() {
    Get.toNamed(Routes.DETAIL);
  }

  /// Navigasi ke halaman Detail DENGAN data (single object)
  ///
  /// [user] - UserModel yang akan dikirim ke halaman detail
  ///
  /// Data bisa diakses di DetailController dengan:
  /// ```dart
  /// final user = Get.arguments as UserModel;
  /// ```
  void goToDetailWithUser(UserModel user) {
    Get.toNamed(
      Routes.DETAIL,
      arguments: user, // Passing single object
    );
  }

  /// Navigasi ke halaman Detail DENGAN multiple data
  ///
  /// Berguna jika perlu passing lebih dari satu value
  ///
  /// Data bisa diakses di DetailController dengan:
  /// ```dart
  /// final args = Get.arguments as Map<String, dynamic>;
  /// final user = args['user'] as UserModel;
  /// final fromPage = args['fromPage'] as String;
  /// ```
  void goToDetailWithMultipleData(UserModel user, {String fromPage = 'home'}) {
    Get.toNamed(
      Routes.DETAIL,
      arguments: {
        'user': user,
        'fromPage': fromPage,
        'timestamp': DateTime.now().toIso8601String(),
      },
    );
  }

  /// Navigasi dengan result (async)
  ///
  /// Menunggu result dari halaman detail sebelum melanjutkan.
  /// Di halaman detail, gunakan Get.back(result: data) untuk return nilai.
  Future<void> goToDetailAndWaitResult(UserModel user) async {
    // Navigasi dan tunggu result
    final result = await Get.toNamed(Routes.DETAIL, arguments: user);

    // Handle result yang dikembalikan
    if (result != null) {
      Get.snackbar(
        'Result Received',
        'Got result from detail: $result',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // ===========================================
  // Local Storage Methods
  // ===========================================

  /// Mengambil data user yang tersimpan di local storage
  Map<String, dynamic>? getCachedUser() {
    return _userRepository.getCachedUserData();
  }
}
