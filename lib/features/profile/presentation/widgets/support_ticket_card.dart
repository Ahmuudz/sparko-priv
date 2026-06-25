import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class SupportTicketCard extends StatelessWidget {
  const SupportTicketCard({
    super.key,
    required this.isRtl,
    required this.title,
    required this.statusText,
    required this.isActive,
    required this.dateLabel,
    required this.dateValue,
    required this.onTap,
  });

  final bool isRtl;
  final String title;
  final String statusText;
  final bool isActive;
  final String dateLabel;
  final String dateValue;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: EdgeInsetsDirectional.only(
          start: 16.w,
          end: 16.w,
          top: 8.h,
          bottom: 16.h,
        ),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: AppColors.gray3),
        ),
        child: Row(
          textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          textAlign: TextAlign.start,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.semiBold14(context).copyWith(
                            color: AppColors.slateBlack,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      SizedBox(width: 12.w),
                      TicketStatusPill(text: statusText, isActive: isActive),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Container(height: 1, color: const Color(0xFFE2E8F0)),
                  SizedBox(height: 12.h),
                  Row(
                    textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
                    children: [
                      Text(
                        dateLabel,
                        style: AppTextStyles.medium12(context).copyWith(color: AppColors.gray4),
                      ),
                      const Spacer(),
                      Text(
                        dateValue,
                        style: AppTextStyles.medium14(context).copyWith(color: AppColors.slateBlack),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 10.w),
            Transform.rotate(
              angle: isRtl ? 0 : math.pi,
              child: SvgIcon(
                asset: AppAssets.arrowLeft,
                color: AppColors.neutralBlack.withValues(alpha: 0.8),
                width: 18.w,
                height: 18.w,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class TicketStatusPill extends StatelessWidget {
  const TicketStatusPill({
    super.key,
    required this.text,
    required this.isActive,
  });

  final String text;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minWidth: 79.w),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFFECFDF5) : AppColors.gray1,
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: AppTextStyles.medium12(context).copyWith(
          color: isActive ? AppColors.accent : AppColors.gray4,
        ),
      ),
    );
  }
}
