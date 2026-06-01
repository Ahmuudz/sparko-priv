import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/generated/l10n.dart';

class ArrowBackButton extends StatelessWidget {
  const ArrowBackButton({super.key, this.onTap, this.iconOnRight = true});
  final VoidCallback? onTap;
  final bool iconOnRight;

  @override
  Widget build(BuildContext context) {
    final iconWidget = Container(
      width: 52.sp,
      height: 52.sp,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.gray3),
      ),
      child: Icon(
        iconOnRight ? Icons.arrow_forward : Icons.arrow_back,
        size: 22.sp,
        color: AppColors.neutralBlack,
      ),
    );

    final textWidget = Text(
      S.of(context).back,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            color: AppColors.gray4,
            fontSize: 12,
          ),
    );

    return GestureDetector(
      onTap: onTap ?? () => Navigator.pop(context),
      child: Row(
        children: [
          if (!iconOnRight) ...[iconWidget, SizedBox(width: 10.sp)],
          textWidget,
          if (iconOnRight) ...[SizedBox(width: 10.sp), iconWidget],
        ],
      ),
    );
  }
}
