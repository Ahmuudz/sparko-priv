import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';

class ArrowBackButton extends StatelessWidget {
  const ArrowBackButton({super.key, this.onTap});
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => Navigator.pop(context),
      child: Row(
        children: [
          Container(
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
          SizedBox(width: 10.sp),
          Text(
            'رجوع',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: const Color.fromARGB(255, 0, 0, 0),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
