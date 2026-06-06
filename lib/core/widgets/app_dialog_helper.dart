import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/widgets/app_dialog.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/generated/l10n.dart';

class AppDialogHelper {
  AppDialogHelper._();

  /// Shows a general custom dialog.
  static void showCustom({
    required BuildContext context,
    required String message,
    String? subtitle,
    Widget? icon,
    List<Widget>? actions,
    Color? barrierColor,
    bool barrierDismissible = true,
    Duration? autoDismissDuration,
    VoidCallback? onDismiss,
  }) {
    showDialog(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierColor: barrierColor ?? Colors.black.withOpacity(0.4),
      builder: (BuildContext dialogContext) {
        if (autoDismissDuration != null) {
          Timer(autoDismissDuration, () {
            if (Navigator.canPop(dialogContext)) {
              Navigator.pop(dialogContext);
              if (onDismiss != null) {
                onDismiss();
              }
            }
          });
        }

        return WillPopScope(
          onWillPop: () async => barrierDismissible,
          child: AppDialog(
            message: message,
            subtitle: subtitle,
            icon: icon,
            actions: actions,
          ),
        );
      },
    );
  }

  /// Shows a success dialog with an auto-dismiss timer.
  static void showSuccess({
    required BuildContext context,
    required String message,
    String? subtitle,
    required Widget icon,
    Duration duration = const Duration(seconds: 2),
    VoidCallback? onDismiss,
  }) {
    showCustom(
      context: context,
      message: message,
      subtitle: subtitle,
      icon: icon,
      barrierDismissible: false,
      autoDismissDuration: duration,
      onDismiss: onDismiss,
    );
  }

  /// Displays a premium success dialog using the generic AppDialog reusable system.
  /// The dialog automatically dismisses after [duration] (default 2 seconds)
  /// and invokes the [onDismiss] callback.
  static void showSuccessDialog({
    required BuildContext context,
    required String message,
    Duration duration = const Duration(seconds: 2),
    VoidCallback? onDismiss,
  }) {
    showSuccess(
      context: context,
      message: message,
      icon: Image.asset(AppAssets.sparkoBrand, width: 140.w, height: 140.h),
      duration: duration,
      onDismiss: onDismiss,
    );
  }

  /// Displays the premium logout confirmation dialog.
  static void showLogoutDialog({
    required BuildContext context,
    required VoidCallback onConfirm,
  }) {
    showCustom(
      context: context,
      barrierDismissible: true,
      icon: SvgIcon(
        asset: AppAssets.danger,
        color: AppColors.primary,
        width: 80.w,
        height: 80.h,
      ),
      message: S.of(context).confirmLogout,
      actions: [
        Row(
          children: [
            // Cancel Button (renders on the left in RTL)
            Expanded(
              child: CustomButton(
                onPressed: () => Navigator.pop(context),
                text: S.of(context).no,
                backgroundColor: AppColors.white,
                textColor: AppColors.slateBlack,
                borderColor: AppColors.gray3,
                borderWidth: 1.w,
                borderRadius: 16.r,
                height: 48.h,
              ),
            ),
            SizedBox(width: 12.w),
            // Confirm Button (renders on the right in RTL)
            Expanded(
              child: CustomButton(
                onPressed: onConfirm,
                text: S.of(context).yes,
                backgroundColor: AppColors.primary,
                borderRadius: 16.r,
                height: 48.h,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
