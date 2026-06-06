import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

/// Reusable Task notes input field with a dynamic character count tracker (0/120).
class TaskNotesInputWidget extends StatelessWidget {
  const TaskNotesInputWidget({
    super.key,
    required this.controller,
    required this.charCount,
  });

  final TextEditingController controller;
  final int charCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          "ملاحظات (اختياري)",
          style: AppTextStyles.semiBold16(
            context,
          ).copyWith(color: AppColors.slateBlack, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 10.h),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 4.sp),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: AppColors.offWhite, width: 1.w),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                controller: controller,
                maxLines: 4,
                maxLength: 120,
                textDirection: TextDirection.rtl,
                style: AppTextStyles.medium14(
                  context,
                ).copyWith(color: AppColors.slateBlack),
                decoration: InputDecoration(
                  hintText: "أضف أي ملاحظات للمشرف هنا.....",
                  hintTextDirection: TextDirection.rtl,
                  hintStyle: AppTextStyles.regular14(
                    context,
                  ).copyWith(color: AppColors.gray4),
                  border: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  counterText:
                      "", // Hide default counter to render custom premium counter
                ),
              ),
              SizedBox(height: 8.h),
              // Custom character counter aligned to the bottom-left (end of Row in RTL)
              Align(
                alignment: Alignment.bottomLeft,
                child: Text(
                  "$charCount/120",
                  style: AppTextStyles.regular12(
                    context,
                  ).copyWith(color: AppColors.gray4),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
