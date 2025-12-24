/// ===========================================
/// Home View
/// ===========================================
/// Halaman utama yang menampilkan list users.
///
/// Menggunakan:
/// - GetView untuk akses controller
/// - controller.obx() untuk reactive UI berdasarkan status
/// - Reusable widgets dari folder widgets/

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/values/app_constants.dart';
import '../../../data/models/user_model.dart';
import '../../../theme/theme.dart';
import '../../../widgets/custom_button.dart';
import '../../../widgets/loading_widget.dart';
import '../controllers/home_controller.dart';

/// HomeView - Halaman utama aplikasi
///
/// Extends GetView<HomeController> untuk akses mudah ke controller
/// melalui property `controller` tanpa perlu Get.find()
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBody(),
      floatingActionButton: _buildFAB(),
    );
  }

  /// Build AppBar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: const Text('GetX Boilerplate'),
      centerTitle: true,
      actions: [
        // Tombol untuk menampilkan cached user data
        IconButton(
          icon: const Icon(Icons.storage),
          tooltip: 'View Cached Data',
          onPressed: () => _showCachedData(),
        ),
      ],
    );
  }

  /// Build Body dengan controller.obx untuk reactive UI
  ///
  /// controller.obx() otomatis menampilkan:
  /// - onLoading saat status = RxStatus.loading()
  /// - onError saat status = RxStatus.error()
  /// - onEmpty saat status = RxStatus.empty()
  /// - Widget utama saat status = RxStatus.success()
  Widget _buildBody() {
    return RefreshIndicator(
      onRefresh: () => controller.fetchUsers(),
      child: controller.obx(
        // Success State - Menampilkan list users
        (users) => _buildUserList(users!),

        // Loading State
        onLoading: const LoadingWidget(message: 'Loading users...'),

        // Error State
        onError: (error) => CustomErrorWidget(
          message: error ?? 'Something went wrong',
          onRetry: () => controller.fetchUsers(),
        ),

        // Empty State
        onEmpty: const EmptyWidget(
          message: 'No users found',
          icon: Icons.person_off_outlined,
        ),
      ),
    );
  }

  /// Build list of users
  Widget _buildUserList(List<UserModel> users) {
    return ListView.separated(
      padding: const EdgeInsets.all(AppSizes.paddingM),
      itemCount: users.length,
      separatorBuilder: (_, index) => const SizedBox(height: AppSizes.paddingS),
      itemBuilder: (context, index) {
        final user = users[index];
        return _buildUserCard(user);
      },
    );
  }

  /// Build individual user card
  Widget _buildUserCard(UserModel user) {
    return Card(
      child: InkWell(
        onTap: () => controller.goToDetailWithUser(user),
        borderRadius: BorderRadius.circular(AppSizes.radiusL),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.paddingM),
          child: Row(
            children: [
              // Avatar
              CircleAvatar(
                backgroundColor: AppColors.primary,
                radius: 24,
                child: Text(
                  user.name?.substring(0, 1).toUpperCase() ?? '?',
                  style: AppTextStyles.heading3.copyWith(
                    color: AppColors.textOnPrimary,
                  ),
                ),
              ),
              const SizedBox(width: AppSizes.paddingM),

              // User info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.name ?? 'Unknown',
                      style: AppTextStyles.labelLarge,
                    ),
                    const SizedBox(height: AppSizes.paddingXS),
                    Text(user.email ?? '', style: AppTextStyles.bodySmall),
                    if (user.company?.name != null) ...[
                      const SizedBox(height: AppSizes.paddingXS),
                      Text(
                        user.company!.name!,
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              // Arrow icon
              const Icon(
                Icons.arrow_forward_ios,
                size: AppSizes.iconS,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Build Floating Action Button
  Widget _buildFAB() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // FAB untuk create user baru (contoh POST)
        FloatingActionButton.extended(
          heroTag: 'createUser',
          onPressed: () => _showCreateUserDialog(),
          icon: const Icon(Icons.add),
          label: const Text('Add User'),
        ),
      ],
    );
  }

  /// Show dialog to create new user (contoh POST request)
  void _showCreateUserDialog() {
    final nameController = TextEditingController();
    final emailController = TextEditingController();

    Get.dialog(
      AlertDialog(
        title: const Text('Create New User'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Name',
                hintText: 'Enter user name',
              ),
            ),
            const SizedBox(height: AppSizes.paddingM),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                hintText: 'Enter email',
              ),
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          CustomButton(
            text: 'Create',
            width: 100,
            height: 40,
            onPressed: () {
              final newUser = UserModel(
                name: nameController.text,
                email: emailController.text,
                username: nameController.text.toLowerCase().replaceAll(
                  ' ',
                  '_',
                ),
              );
              Get.back();
              controller.createUser(newUser);
            },
          ),
        ],
      ),
    );
  }

  /// Show cached user data from GetStorage
  void _showCachedData() {
    final cachedData = controller.getCachedUser();

    if (cachedData == null) {
      Get.snackbar(
        'No Cached Data',
        'No user data found in local storage',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    Get.dialog(
      AlertDialog(
        title: const Text('Cached User Data'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('ID: ${cachedData['id']}'),
            const SizedBox(height: AppSizes.paddingS),
            Text('Name: ${cachedData['name']}'),
            const SizedBox(height: AppSizes.paddingS),
            Text('Email: ${cachedData['email']}'),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Close')),
        ],
      ),
    );
  }
}
