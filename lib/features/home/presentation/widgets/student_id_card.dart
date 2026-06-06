import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/generated/l10n.dart';

class StudentIdCard extends StatelessWidget {
  const StudentIdCard({
    super.key,
    this.hasActiveTraining = true,
    this.studentName = "",
    this.studentId = "",
    this.university = "",
    this.specialty = "",
    this.statusText = "",
    this.onCardPressed,
  });

  final bool hasActiveTraining;
  final String studentName;
  final String studentId;
  final String university;
  final String specialty;
  final String statusText;
  final VoidCallback? onCardPressed;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: hasActiveTraining ? onCardPressed : null,
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          gradient: const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              AppColors.accent, // rgb(52, 222, 167)
              AppColors.gradientTealEnd, // rgb(24, 149, 109)
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.gradientTealEnd.withOpacity(0.2),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Row (Student Label + Status & SPK ID Label)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Right: Active status pill and "SPK ID" text (first child, goes to right in RTL)
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "SPK ID",
                      style: AppTextStyles.regular12(context).copyWith(
                        color: AppColors.white,
                        fontSize: 12.sp,
                      ),
                    ),
                    if (hasActiveTraining) ...[
                      SizedBox(width: 8.w),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(100.r),
                        ),
                        child: Text(
                          statusText,
                          style: AppTextStyles.semiBold10(context).copyWith(
                            color: AppColors.accent,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),

                // Left: "طالب" (Student label, last child, goes to left in RTL)
                if (hasActiveTraining)
                  Text(
                    S.of(context).studentLabel,
                    style: AppTextStyles.medium12(context).copyWith(
                      color: AppColors.white,
                      fontSize: 12.sp,
                    ),
                  ),
              ],
            ),

            if (!hasActiveTraining) ...[
              SizedBox(height: 28.h),
              Text(
                S.of(context).noCardText,
                style: AppTextStyles.semiBold24(context).copyWith(
                  color: AppColors.white,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 6.h),
              Text(
                S.of(context).cardIssuedAfterJoining,
                style: AppTextStyles.regular14(context).copyWith(
                  color: AppColors.white.withOpacity(0.8),
                  fontSize: 14.sp,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
            ] else ...[
              SizedBox(height: 12.h),

              // Middle Row (White Photo box on left, Info column on right)
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Right: Name, ID, University details (RTL aligned, first child, goes to right in RTL)
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          studentName,
                          style: AppTextStyles.semiBold16(context).copyWith(
                            color: AppColors.white,
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          studentId,
                          style: AppTextStyles.regular12(context).copyWith(
                            color: AppColors.white.withOpacity(0.9),
                            fontSize: 12.sp,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        // Info row: wraps or flows nicely in RTL
                        Wrap(
                          alignment: WrapAlignment.start,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 6.w,
                          children: [
                            Text(
                              university,
                              style: AppTextStyles.regular11(context).copyWith(
                                color: AppColors.white.withOpacity(0.9),
                                fontSize: 11.sp,
                              ),
                              textAlign: TextAlign.right,
                            ),
                            Text(
                              "•",
                              style: TextStyle(
                                color: AppColors.white.withOpacity(0.9),
                                fontSize: 12.sp,
                              ),
                            ),
                            Text(
                              specialty,
                              style: AppTextStyles.regular11(context).copyWith(
                                color: AppColors.white.withOpacity(0.9),
                                fontSize: 11.sp,
                              ),
                              textAlign: TextAlign.right,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  SizedBox(width: 12.w),

                  // Left: White rounded card placeholder (last child, goes to left in RTL)
                  Container(
                    width: 60.w,
                    height: 60.h,
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.qr_code_2_rounded,
                        size: 40.sp,
                        color: AppColors.gradientTealEnd.withOpacity(0.8),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 12.h),

              // Bottom Row: "عرض البطاقة" (Show Card) with left arrow
              Row(
                mainAxisAlignment: MainAxisAlignment.end, // mainAxisAlignment.end aligns to far-left in RTL mode
                children: [
                  Text(
                    S.of(context).showCardButtonText,
                    style: AppTextStyles.regular12(context).copyWith(
                      color: AppColors.white,
                      fontSize: 12.sp,
                    ),
                  ),
                  SizedBox(width: 4.w),
                  Icon(
                    Directionality.of(context) == TextDirection.rtl
                        ? Icons.chevron_left_rounded
                        : Icons.chevron_right_rounded,
                    color: AppColors.white,
                    size: 16.sp,
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
