import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/generated/l10n.dart';

class ArrowBackButton extends StatelessWidget {
  const ArrowBackButton({super.key, this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.pop(context),
      child: Container(
        width: 52.sp,
        height: 52.sp,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.gray3),
        ),
        child: Icon(
          Icons.arrow_back,
          size: 22.sp,
          color: AppColors.neutralBlack,
        ),
      ),
    );
  }
}
