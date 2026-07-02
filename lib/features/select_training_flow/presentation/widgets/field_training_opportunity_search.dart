import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class FieldTrainingOpportunitySearch extends StatelessWidget {
  const FieldTrainingOpportunitySearch({
    super.key,
    required this.controller,
    required this.onChanged,
  });

  final TextEditingController controller;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 48.sp,
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: AppColors.offWhite,
          width: 1.sp,
        ),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textAlign: TextAlign.start,
        style: AppTextStyles.regular16(context).copyWith(
          color: AppColors.darkBlack,
        ),
        decoration: InputDecoration(
          hintText: 'البحث عن جهة معينة',
          hintStyle: AppTextStyles.regular16(context).copyWith(
            color: AppColors.darkBlack.withOpacity(0.3),
          ),
          prefixIcon: Icon(
            Icons.search,
            color: AppColors.darkBlack.withOpacity(0.3),
            size: 24.sp,
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(
            vertical: 12.sp,
          ),
        ),
      ),
    );
  }
}
