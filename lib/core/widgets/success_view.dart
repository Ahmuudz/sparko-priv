import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class SuccessView extends StatelessWidget {
  const SuccessView({super.key, required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(vertical: 8.sp),
                child: SvgIcon(
                  asset: AppAssets.logo,
                  height: 40.sp,
                  width: 84.56.sp,
                  color: AppColors.primary,
                ),
              ),
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Image.asset(
                        AppAssets.success,
                        height: 200.sp,
                        width: 200.sp,
                      ),
                      SizedBox(height: 16.sp),
                      Text(
                        title,
                        style: AppTextStyles.semiBold24(
                          context,
                        ).copyWith(color: AppColors.darkBlack),
                      ),
                      SizedBox(height: 10.sp),
                      Text(
                        subtitle,
                        style: AppTextStyles.regular14(
                          context,
                        ).copyWith(color: AppColors.gray4),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}