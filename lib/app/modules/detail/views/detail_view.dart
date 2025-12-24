/// ===========================================
/// Detail View
/// ===========================================
/// Halaman detail yang menampilkan data user dari arguments.
///
/// Mendemonstrasikan:
/// - Mengakses data dari navigation arguments
/// - Menampilkan data dengan UI yang konsisten
/// - Navigasi kembali dengan/tanpa result

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/values/app_constants.dart';
import '../../../theme/theme.dart';
import '../../../widgets/custom_button.dart';
import '../controllers/detail_controller.dart';

/// DetailView - Halaman detail user
class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: _buildAppBar(), body: _buildBody());
  }

  /// Build AppBar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      title: Text(controller.user?.name ?? 'Detail'),
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => controller.goBack(),
      ),
    );
  }

  /// Build Body
  Widget _buildBody() {
    // Jika tidak ada user (navigasi tanpa arguments)
    if (controller.user == null) {
      return _buildNoDataState();
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSizes.paddingM),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // User Avatar & Basic Info
          _buildProfileCard(),
          const SizedBox(height: AppSizes.paddingM),

          // Contact Info
          _buildInfoCard(
            title: 'Contact Information',
            children: [
              _buildInfoRow(Icons.email, 'Email', controller.user?.email),
              _buildInfoRow(Icons.phone, 'Phone', controller.user?.phone),
              _buildInfoRow(
                Icons.language,
                'Website',
                controller.user?.website,
              ),
            ],
          ),
          const SizedBox(height: AppSizes.paddingM),

          // Address Info
          if (controller.user?.address != null)
            _buildInfoCard(
              title: 'Address',
              children: [
                _buildInfoRow(
                  Icons.location_on,
                  'Street',
                  controller.user?.address?.street,
                ),
                _buildInfoRow(
                  Icons.apartment,
                  'Suite',
                  controller.user?.address?.suite,
                ),
                _buildInfoRow(
                  Icons.location_city,
                  'City',
                  controller.user?.address?.city,
                ),
                _buildInfoRow(
                  Icons.markunread_mailbox,
                  'Zipcode',
                  controller.user?.address?.zipcode,
                ),
              ],
            ),
          const SizedBox(height: AppSizes.paddingM),

          // Company Info
          if (controller.user?.company != null)
            _buildInfoCard(
              title: 'Company',
              children: [
                _buildInfoRow(
                  Icons.business,
                  'Name',
                  controller.user?.company?.name,
                ),
                _buildInfoRow(
                  Icons.format_quote,
                  'Catch Phrase',
                  controller.user?.company?.catchPhrase,
                ),
                _buildInfoRow(Icons.work, 'BS', controller.user?.company?.bs),
              ],
            ),
          const SizedBox(height: AppSizes.paddingM),

          // Navigation Info (jika ada)
          if (controller.fromPage != null) _buildNavigationInfo(),
          const SizedBox(height: AppSizes.paddingL),

          // Action Buttons
          _buildActionButtons(),
          const SizedBox(height: AppSizes.paddingXL),
        ],
      ),
    );
  }

  /// Build state ketika tidak ada data
  Widget _buildNoDataState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.info_outline,
              size: 64,
              color: AppColors.textSecondary,
            ),
            const SizedBox(height: AppSizes.paddingM),
            Text('No Data Received', style: AppTextStyles.heading3),
            const SizedBox(height: AppSizes.paddingS),
            Text(
              'This page was opened without any arguments.\n'
              'Try navigating from Home page by tapping on a user.',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppSizes.paddingL),
            CustomButton(
              text: 'Go Back',
              width: 200,
              onPressed: () => controller.goBack(),
            ),
          ],
        ),
      ),
    );
  }

  /// Build profile card dengan avatar
  Widget _buildProfileCard() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingL),
        child: Column(
          children: [
            // Avatar
            CircleAvatar(
              backgroundColor: AppColors.primary,
              radius: 48,
              child: Text(
                controller.user?.name?.substring(0, 1).toUpperCase() ?? '?',
                style: AppTextStyles.heading1.copyWith(
                  color: AppColors.textOnPrimary,
                ),
              ),
            ),
            const SizedBox(height: AppSizes.paddingM),

            // Name
            Text(
              controller.user?.name ?? 'Unknown',
              style: AppTextStyles.heading2,
              textAlign: TextAlign.center,
            ),

            // Username
            Text(
              '@${controller.user?.username ?? 'unknown'}',
              style: AppTextStyles.bodyMedium.copyWith(
                color: AppColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Build info card dengan title dan children
  Widget _buildInfoCard({
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.heading3.copyWith(color: AppColors.primary),
            ),
            const Divider(),
            ...children,
          ],
        ),
      ),
    );
  }

  /// Build info row dengan icon, label, dan value
  Widget _buildInfoRow(IconData icon, String label, String? value) {
    if (value == null || value.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.paddingS),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: AppSizes.iconM, color: AppColors.textSecondary),
          const SizedBox(width: AppSizes.paddingM),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: AppTextStyles.caption),
                Text(value, style: AppTextStyles.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Build info navigasi (dari mana halaman ini dibuka)
  Widget _buildNavigationInfo() {
    return Card(
      color: AppColors.surfaceVariant,
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingM),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('📍 Navigation Info', style: AppTextStyles.labelLarge),
            const SizedBox(height: AppSizes.paddingS),
            Text(
              'Navigated from: ${controller.fromPage ?? 'Unknown'}',
              style: AppTextStyles.bodySmall,
            ),
            if (controller.timestamp != null)
              Text(
                'Timestamp: ${controller.timestamp}',
                style: AppTextStyles.bodySmall,
              ),
          ],
        ),
      ),
    );
  }

  /// Build action buttons untuk demo navigasi kembali
  Widget _buildActionButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Navigation Examples',
          style: AppTextStyles.heading3,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppSizes.paddingM),

        // Back tanpa result
        CustomButton.outlined(
          text: 'Go Back (No Result)',
          icon: Icons.arrow_back,
          onPressed: () => controller.goBack(),
        ),
        const SizedBox(height: AppSizes.paddingS),

        // Back dengan result
        CustomButton(
          text: 'Go Back with Result',
          icon: Icons.reply,
          onPressed: () => controller.goBackWithResult(),
        ),
      ],
    );
  }
}
