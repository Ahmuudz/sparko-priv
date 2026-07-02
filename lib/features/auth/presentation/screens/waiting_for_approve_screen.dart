import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/auth/presentation/widgets/double_circle_progress_indicator.dart';

class WaitingForApproveScreen extends StatelessWidget {
  const WaitingForApproveScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Column(
            children: [
              CustomAppBar(showLogo: true, showBackButton: false),
              Expanded(
                child: Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const DoubleCircleProgressIndicator(),
                        SizedBox(height: 30.h),
                        Text(
                          'تم ارسال طلب تسجيلك',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.semiBold18(
                            context,
                          ).copyWith(color: AppColors.darkBlack),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'يتم الآن معالجة بياناتك و تأكيد حاسبك خلال 24 ساعة.',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.regular14(context).copyWith(
                            color: AppColors.darkBlack.withOpacity(0.5),
                            height: 1.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
                child: CustomButton(
                  onPressed: () {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      AppRoutes.login,
                      (route) => false,
                    );
                  },
                  text: 'العودة لا حقاً',
                  height: 48.h,
                  borderRadius: 12,
                  textStyle: AppTextStyles.semiBold16(
                    context,
                  ).copyWith(color: AppColors.white),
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
