import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

/// Semantic styles for [AppSnackBar.show].
enum AppSnackBarType {
  success,
  error,
  info,
  warning,
}

/// Floating snack bars styled with Sparko colors, soft shadows, and icons.
///
/// Call [show] from UI code after actions complete (errors, validation, success hints).
final class AppSnackBar {
  AppSnackBar._();

  static void show(
    BuildContext context,
    String message, {
    AppSnackBarType type = AppSnackBarType.info,
    Duration duration = const Duration(seconds: 3),
  }) {
    if (!context.mounted || message.isEmpty) return;

    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();

    final style = _styleFor(type);

    messenger.showSnackBar(
      SnackBar(
        elevation: 0,
        padding: EdgeInsets.zero,
        backgroundColor: Colors.transparent,
        behavior: SnackBarBehavior.floating,
        duration: duration,
        margin: EdgeInsets.fromLTRB(
          AppSpacing.lg,
          0,
          AppSpacing.lg,
          24.h,
        ),
        content: Container(
          decoration: BoxDecoration(
            color: style.background,
            borderRadius: BorderRadius.circular(16.r),
            border: Border.all(color: style.border),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: AppColors.darkBlack.withValues(alpha: 0.08),
                blurRadius: 20,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Icon(style.icon, color: style.iconColor, size: 24.sp),
                SizedBox(width: 12.w),
                Expanded(
                  child: Text(
                    message,
                    textAlign: TextAlign.right,
                    style: AppTextStyles.medium14(context).copyWith(
                      color: AppColors.darkBlack,
                      height: 1.4,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static _SnackStyle _styleFor(AppSnackBarType type) {
    return switch (type) {
      AppSnackBarType.success => _SnackStyle(
        background: const Color(0xFFE8F7F0),
        border: const Color(0xFFABE4CC),
        iconColor: const Color(0xFF0B7A4B),
        icon: Icons.check_circle_rounded,
      ),
      AppSnackBarType.error => _SnackStyle(
        background: const Color(0xFFFFF1ED),
        border: const Color(0xFFFFC9B8),
        iconColor: const Color(0xFFC62828),
        icon: Icons.error_outline_rounded,
      ),
      AppSnackBarType.info => _SnackStyle(
        background: const Color(0xFFEEF0FF),
        border: const Color(0xFFC9CEFF),
        iconColor: AppColors.secondary,
        icon: Icons.info_outline_rounded,
      ),
      AppSnackBarType.warning => _SnackStyle(
        background: const Color(0xFFFFFBE6),
        border: const Color(0xFFF5E6A3),
        iconColor: const Color(0xFFB8860B),
        icon: Icons.warning_amber_rounded,
      ),
    };
  }
}

class _SnackStyle {
  const _SnackStyle({
    required this.background,
    required this.border,
    required this.iconColor,
    required this.icon,
  });

  final Color background;
  final Color border;
  final Color iconColor;
  final IconData icon;
}
