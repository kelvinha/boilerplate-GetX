/// ===========================================
/// Loading Widget
/// ===========================================
/// Reusable loading indicator widget.
///
/// Penggunaan:
/// ```dart
/// // Full screen loading
/// LoadingWidget()
///
/// // Small inline loading
/// LoadingWidget.small()
///
/// // Custom loading dengan message
/// LoadingWidget(
///   message: 'Loading data...',
/// )
/// ```

import 'package:flutter/material.dart';

import '../theme/theme.dart';
import '../core/values/app_constants.dart';

/// LoadingWidget - Reusable loading indicator
class LoadingWidget extends StatelessWidget {
  final String? message;
  final double size;
  final Color? color;
  final bool isOverlay;

  /// Standard loading widget
  const LoadingWidget({
    super.key,
    this.message,
    this.size = 40,
    this.color,
    this.isOverlay = false,
  });

  /// Small inline loading
  const LoadingWidget.small({super.key, this.message, this.color})
    : size = 24,
      isOverlay = false;

  /// Large centered loading
  const LoadingWidget.large({super.key, this.message, this.color})
    : size = 56,
      isOverlay = false;

  /// Overlay loading (covers entire screen)
  const LoadingWidget.overlay({
    super.key,
    this.message,
    this.color,
    this.size = 48,
  }) : isOverlay = true;

  @override
  Widget build(BuildContext context) {
    final loadingWidget = Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: size,
          height: size,
          child: CircularProgressIndicator(
            strokeWidth: size > 30 ? 4 : 2,
            valueColor: AlwaysStoppedAnimation<Color>(
              color ?? AppColors.primary,
            ),
          ),
        ),
        if (message != null) ...[
          const SizedBox(height: AppSizes.paddingM),
          Text(
            message!,
            style: AppTextStyles.bodyMedium.copyWith(
              color: isOverlay
                  ? AppColors.textOnPrimary
                  : AppColors.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );

    if (isOverlay) {
      return Container(
        color: const Color.fromRGBO(0, 0, 0, 0.5),
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(AppSizes.paddingL),
            decoration: BoxDecoration(
              color: AppColors.darkSurface,
              borderRadius: BorderRadius.circular(AppSizes.radiusL),
            ),
            child: loadingWidget,
          ),
        ),
      );
    }

    return Center(child: loadingWidget);
  }
}

/// ErrorWidget - Reusable error state widget
///
/// Penggunaan:
/// ```dart
/// CustomErrorWidget(
///   message: 'Something went wrong',
///   onRetry: () => controller.fetchData(),
/// )
/// ```
class CustomErrorWidget extends StatelessWidget {
  final String message;
  final VoidCallback? onRetry;
  final IconData icon;

  const CustomErrorWidget({
    super.key,
    required this.message,
    this.onRetry,
    this.icon = Icons.error_outline,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: AppSizes.iconXL, color: AppColors.error),
            const SizedBox(height: AppSizes.paddingM),
            Text(
              message,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              const SizedBox(height: AppSizes.paddingL),
              ElevatedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh),
                label: const Text('Retry'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// EmptyWidget - Reusable empty state widget
///
/// Penggunaan:
/// ```dart
/// EmptyWidget(
///   message: 'No data available',
///   icon: Icons.inbox_outlined,
/// )
/// ```
class EmptyWidget extends StatelessWidget {
  final String message;
  final IconData icon;
  final VoidCallback? onAction;
  final String? actionText;

  const EmptyWidget({
    super.key,
    required this.message,
    this.icon = Icons.inbox_outlined,
    this.onAction,
    this.actionText,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSizes.paddingL),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: AppColors.textDisabled),
            const SizedBox(height: AppSizes.paddingM),
            Text(
              message,
              style: AppTextStyles.bodyLarge.copyWith(
                color: AppColors.textSecondary,
              ),
              textAlign: TextAlign.center,
            ),
            if (onAction != null && actionText != null) ...[
              const SizedBox(height: AppSizes.paddingL),
              TextButton(onPressed: onAction, child: Text(actionText!)),
            ],
          ],
        ),
      ),
    );
  }
}
