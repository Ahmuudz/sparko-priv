import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/routes/app_routes.dart';

class TermsAndConditionsHeader extends StatelessWidget {
  const TermsAndConditionsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(width: 52.sp), // Placeholder for spacing
        SvgPicture.asset(
          'assets/images/Group.svg',
          height: 40.sp,
          width: 84.56.sp,
          color: AppColors.primary,
        ),

        GestureDetector(
          onTap: () => Navigator.popAndPushNamed(context, AppRoutes.entry),
          child: Row(
            children: [
              Text(
                'رجوع',
                style: AppTextStyles.medium12(
                  context,
                ).copyWith(color: AppColors.darkBlack.withOpacity(0.5)),
              ),
              SizedBox(width: 10.sp),
              Container(
                width: 52.sp,
                height: 52.sp,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.gray3),
                ),
                child: Icon(
                  Icons.arrow_forward,
                  size: 22.sp,
                  color: AppColors.neutralBlack,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class TermsAndConditionsPolicyItem extends StatelessWidget {
  const TermsAndConditionsPolicyItem({
    super.key,
    required this.number,
    required this.text,
  });

  final String number;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.sp),
      child: Row(
        children: [
          Container(
            width: 24.sp,
            height: 24.sp,
            decoration: BoxDecoration(
              color: AppColors.primary.withOpacity(0.15),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                number,
                style: AppTextStyles.regular12(
                  context,
                ).copyWith(color: AppColors.primary),
              ),
            ),
          ),
          SizedBox(width: 12.sp),
          Expanded(
            child: Text(
              text,
              style: AppTextStyles.regular14(
                context,
              ).copyWith(color: AppColors.darkBlack, height: 1.5),
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
