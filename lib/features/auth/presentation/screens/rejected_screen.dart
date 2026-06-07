import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/auth/presentation/widgets/rejection_reason_chip.dart';

class RejectedScreen extends StatelessWidget {
  const RejectedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Column(
            children: [
              const CustomAppBar(showLogo: true, showBackButton: false),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'تم رفض تسجيلك',
                        textAlign: TextAlign.center,
                        style: AppTextStyles.semiBold24(context).copyWith(
                          color: AppColors.darkBlack,
                          fontWeight: FontWeight.w700,
                          height: 1.38,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      const RejectionReasonChip(
                        text: 'سبب الرفض : بيانات التسجيل وهمية',
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
                child: CustomButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.register,
                      (route) => false,
                    );
                  },
                  text: 'تعديل بيانات التسجيل',
                  height: 48.h,
                  borderRadius: 12,
                  textStyle: AppTextStyles.semiBold16(context).copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(height: 24.h),
            ],
          ),
        ),
      ),
    );
  }
}
