import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'انجازاتي',
                style: AppTextStyles.semiBold20(context).copyWith(
                  color: AppColors.darkBlack,
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'قريباً في Sparko',
                style: AppTextStyles.medium16(context).copyWith(
                  color: AppColors.gray4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
