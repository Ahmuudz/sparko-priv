import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class SupportChatBubble extends StatelessWidget {
  const SupportChatBubble({
    super.key,
    required this.text,
    required this.isUser,
    required this.timeStr,
  });

  final String text;
  final bool isUser;
  final String timeStr;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.72,
        ),
        decoration: BoxDecoration(
          color: isUser ? AppColors.gray2 : AppColors.secondary,
          borderRadius: isUser
              ? BorderRadius.only(
                  topLeft: Radius.circular(16.r),
                  bottomLeft: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                )
              : BorderRadius.only(
                  topRight: Radius.circular(16.r),
                  bottomLeft: Radius.circular(16.r),
                  bottomRight: Radius.circular(16.r),
                ),
        ),
        child: Column(
          crossAxisAlignment: isUser ? CrossAxisAlignment.start : CrossAxisAlignment.end,
          children: [
            Text(
              text,
              style: AppTextStyles.regular14(context).copyWith(
                color: isUser ? AppColors.slateBlack : AppColors.white,
                fontSize: 14.sp,
                height: 1.4,
              ),
            ),
            SizedBox(height: 6.h),
            Row(
              mainAxisAlignment: isUser ? MainAxisAlignment.start : MainAxisAlignment.end,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  timeStr,
                  style: AppTextStyles.regular14(context).copyWith(
                    color: isUser
                        ? AppColors.gray4
                        : AppColors.white.withValues(alpha: 0.7),
                    fontSize: 10.sp,
                  ),
                ),
                if (isUser) ...[
                  SizedBox(width: 4.w),
                  Icon(
                    Icons.done_all_rounded,
                    color: AppColors.gray4,
                    size: 14.sp,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
