/// ===========================================
/// Custom Button Widget
/// ===========================================
/// Reusable button widget dengan berbagai variant.
///
/// Penggunaan:
/// ```dart
/// // Primary Button
/// CustomButton(
///   text: 'Submit',
///   onPressed: () => controller.submit(),
/// )
///
/// // Loading Button
/// CustomButton(
///   text: 'Loading',
///   isLoading: true,
///   onPressed: null,
/// )
///
/// // Outlined Button
/// CustomButton.outlined(
///   text: 'Cancel',
///   onPressed: () => Get.back(),
/// )
/// ```

import 'package:flutter/material.dart';

import '../theme/theme.dart';
import '../core/values/app_constants.dart';

/// CustomButton - Reusable button dengan berbagai style
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isOutlined;
  final IconData? icon;
  final double? width;
  final double height;
  final Color? backgroundColor;
  final Color? textColor;

  /// Primary filled button
  const CustomButton({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
    this.height = 50,
    this.backgroundColor,
    this.textColor,
  }) : isOutlined = false;

  /// Outlined button variant
  const CustomButton.outlined({
    super.key,
    required this.text,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.width,
    this.height = 50,
    this.backgroundColor,
    this.textColor,
  }) : isOutlined = true;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: isOutlined ? _buildOutlinedButton() : _buildFilledButton(),
    );
  }

  /// Build filled/primary button
  Widget _buildFilledButton() {
    return ElevatedButton(
      onPressed: isLoading ? null : onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? AppColors.primary,
        foregroundColor: textColor ?? AppColors.textOnPrimary,
        disabledBackgroundColor: Color.fromRGBO(
          AppColors.primary.r.toInt(),
          AppColors.primary.g.toInt(),
          AppColors.primary.b.toInt(),
          0.6,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
        ),
      ),
      child: _buildButtonContent(),
    );
  }

  /// Build outlined button
  Widget _buildOutlinedButton() {
    return OutlinedButton(
      onPressed: isLoading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        foregroundColor: textColor ?? AppColors.primary,
        side: BorderSide(
          color: backgroundColor ?? AppColors.primary,
          width: 1.5,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizes.radiusL),
        ),
      ),
      child: _buildButtonContent(),
    );
  }

  /// Build button content (text/icon/loading)
  Widget _buildButtonContent() {
    if (isLoading) {
      return const SizedBox(
        width: 24,
        height: 24,
        child: CircularProgressIndicator(
          strokeWidth: 2,
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.textOnPrimary),
        ),
      );
    }

    if (icon != null) {
      return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: AppSizes.iconM),
          const SizedBox(width: AppSizes.paddingS),
          Text(text, style: AppTextStyles.buttonText),
        ],
      );
    }

    return Text(
      text,
      style: AppTextStyles.buttonText.copyWith(
        color: isOutlined ? (textColor ?? AppColors.primary) : null,
      ),
    );
  }
}
