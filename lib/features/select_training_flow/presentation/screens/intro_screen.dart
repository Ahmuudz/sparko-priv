import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/vert_divider.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/service_card_widget.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/stat_item_widget.dart';

class IntroScreen extends StatelessWidget {
  const IntroScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 8.sp),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                const CustomAppBar(
                  showBackButton: false,
                  rightArrow: true,
                  showLogo: true,
                ),
                SizedBox(height: 24.sp),
                // Title & Subtitle
                Text(
                  AppStrings.selectTrainingFlowTitle,
                  style: AppTextStyles.semiBold20(context).copyWith(
                    color: AppColors.darkBlack,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.start,
                ),
                SizedBox(height: 8.sp),
                Text(
                  AppStrings.selectTrainingFlowSubtitle,
                  textAlign: TextAlign.start,
                  style: AppTextStyles.regular14(context).copyWith(
                    color: AppColors.darkBlack.withOpacity(0.5),
                    height: 1.6,
                  ),
                ),
                SizedBox(height: 16.sp),

                // Stats Container
                Container(
                  padding: EdgeInsets.symmetric(vertical: 20.sp),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.gray3),
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      StatItemWidget(
                        value: AppStrings.statsHostsValue,
                        label: AppStrings.statsHostsLabel,
                      ),
                      VertDivider(),
                      StatItemWidget(
                        value: AppStrings.statsRegisteredValue,
                        label: AppStrings.statsRegisteredLabel,
                      ),
                      VertDivider(),
                      StatItemWidget(
                        value: AppStrings.statsCountriesValue,
                        label: AppStrings.statsCountriesLabel,
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 16.sp),

                // Features List
                Text(
                  AppStrings.whySparko,
                  style: AppTextStyles.semiBold16(context).copyWith(
                    fontSize: 18.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkBlack,
                  ),
                ),
                SizedBox(height: 16.sp),

                Column(
                  children: [
                    ServiceCardWidget(
                      icon: AppAssets.vector,
                      title: AppStrings.service1Title,
                      description: AppStrings.service1Description,
                    ),
                    ServiceCardWidget(
                      icon: AppAssets.location,
                      title: AppStrings.service2Title,
                      description: AppStrings.service2Description,
                    ),
                    ServiceCardWidget(
                      icon: AppAssets.medalStar,
                      title: AppStrings.service3Title,
                      description: AppStrings.service3Description,
                    ),
                    ServiceCardWidget(
                      icon: AppAssets.profile2user,
                      title: AppStrings.service4Title,
                      description: AppStrings.service4Description,
                    ),
                  ],
                ),
                SizedBox(height: 20.sp),

                // Button
                CustomButton(
                  height: 56.sp,
                  backgroundColor: AppColors.primary,
                  onPressed: () async {
                    await Future.delayed(const Duration(seconds: 5));
                    if (!context.mounted) return;
                    Navigator.of(
                      context,
                    ).pushNamed(AppRoutes.selectTrainingProgram);
                  },

                  iconSize: 20.sp,
                  iconColor: AppColors.white,
                  text: AppStrings.buttonSelectTraining,
                  textStyle: AppTextStyles.semiBold16(
                    context,
                  ).copyWith(color: AppColors.white),
                  icon: Icons.arrow_forward,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
