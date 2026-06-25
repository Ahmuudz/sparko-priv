import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/generated/l10n.dart';

class SupportChatComposer extends StatelessWidget {
  const SupportChatComposer({
    super.key,
    required this.isRtl,
    required this.controller,
    required this.onSend,
  });

  final bool isRtl;
  final TextEditingController controller;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28.r),
        border: Border.all(color: AppColors.gray3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: isRtl
            ? [
                _buildSendButton(isRtl),
                SizedBox(width: 8.w),
                Expanded(child: _buildTextField(context)),
              ]
            : [
                Expanded(child: _buildTextField(context)),
                SizedBox(width: 8.w),
                _buildSendButton(isRtl),
              ],
      ),
    );
  }

  Widget _buildTextField(BuildContext context) {
    return TextField(
      controller: controller,
      style: AppTextStyles.regular14(context).copyWith(
        color: AppColors.slateBlack,
        fontSize: 14.sp,
      ),
      decoration: InputDecoration(
        hintText: S.of(context).writeMessage,
        hintStyle: AppTextStyles.regular14(context).copyWith(
          color: AppColors.gray4,
          fontSize: 14.sp,
        ),
        border: InputBorder.none,
        contentPadding: EdgeInsets.symmetric(vertical: 14.h),
      ),
      onSubmitted: (_) => onSend(),
    );
  }

  Widget _buildSendButton(bool isRtl) {
    return GestureDetector(
      onTap: onSend,
      child: Container(
        width: 40.w,
        height: 40.w,
        decoration: BoxDecoration(
          color: AppColors.gray2,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Transform.rotate(
            angle: isRtl ? 3.14159 : 0.0,
            child: Icon(
              Icons.send_rounded,
              color: AppColors.gray4,
              size: 20.sp,
            ),
          ),
        ),
      ),
    );
  }
}
