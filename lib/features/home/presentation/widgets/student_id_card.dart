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
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          gradient: const LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [
              Color(0xFF037B47), // rgb(3, 123, 71)
              Color(0xFF39C499), // rgb(57, 196, 153)
            ],
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF037B47).withValues(alpha: 0.2),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (!hasActiveTraining) ...[
              Padding(
                padding: EdgeInsets.all(16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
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
                          ],
                        ),
                      ],
                    ),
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
                        color: AppColors.white.withValues(alpha: 0.8),
                        fontSize: 14.sp,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ] else ...[
              Padding(
                padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 16.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Top Row: status pill "نشط" (aligned left in RTL, so far-left. Far-right in LTR)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const SizedBox.shrink(),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 4.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(100.r),
                          ),
                          child: Text(
                            statusText,
                            style: AppTextStyles.semiBold10(context).copyWith(
                              color: const Color(0xFF34DEA7),
                              fontSize: 10.sp,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),

                    // Middle Row: "SPK ID" and code on the right (first child in RTL)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Right side: SPK ID & Code Column (first child in RTL)
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "SPK ID",
                              style: AppTextStyles.semiBold16(context).copyWith(
                                color: AppColors.white,
                                fontSize: 16.sp,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              studentId,
                              style: AppTextStyles.regular16(context).copyWith(
                                color: AppColors.white,
                                fontSize: 16.sp,
                              ),
                            ),
                          ],
                        ),
                        // Left side: Empty placeholder matching Figma size 60x60 opacity-0
                        const SizedBox(width: 60, height: 60),
                      ],
                    ),
                    SizedBox(height: 16.h),
                  ],
                ),
              ),

              // Bottom Banner: "عرض البطاقة" (Show Card) stretching fully edge-to-edge
              Container(
                color: Colors.black.withValues(alpha: 0.2),
                padding: EdgeInsets.symmetric(vertical: 9.h, horizontal: 20.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      S.of(context).showCardButtonText,
                      style: AppTextStyles.regular12(
                        context,
                      ).copyWith(color: AppColors.white, fontSize: 12.sp),
                    ),
                    SizedBox(width: 8.w),
                    Icon(
                      Directionality.of(context) == TextDirection.rtl
                          ? Icons.chevron_right_rounded
                          : Icons.chevron_left_rounded,
                      color: AppColors.white,
                      size: 16.sp,
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
