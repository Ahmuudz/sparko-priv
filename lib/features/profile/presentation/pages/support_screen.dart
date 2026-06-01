import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/generated/l10n.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Reusable Custom App Bar (renders centered title, support icon, and RTL-aligned back button)
                CustomAppBar(
                  showBackButton: true,
                  rightArrow: false, // Sits back button on right side under RTL
                  showLogo: false,
                  title: S.of(context).support,
                  centerTitle: true,
                  prefixTitleIcon: SvgIcon(
                    asset: AppAssets.support,
                    color: AppColors.darkBlack,
                    width: 24.w,
                    height: 24.h,
                  ),
                  onBack: () => Navigator.of(context).pop(),
                ),

                SizedBox(height: 32.h),

                // Section Label
                Text(
                  S.of(context).contactUs,
                  style: AppTextStyles.medium14(context).copyWith(
                    color: AppColors.slateBlack,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 12.h),

                // 1. Live Chat Card
                SupportContactTile(
                  title: S.of(context).liveChat,
                  subtitle: S.of(context).liveChatHours,
                  actionText: S.of(context).openChat,
                  iconAsset: AppAssets.translate,
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.supportChat);
                  },
                ),

                SizedBox(height: 14.h),

                // 2. Email Support Card
                SupportContactTile(
                  title: S.of(context).emailSupport,
                  subtitle: "support@sparko.sa",
                  actionText: S.of(context).sendEmail,
                  iconAsset: AppAssets.notification,
                  onTap: () {
                    AppSnackBar.show(
                      context,
                      S.of(context).openingEmailApp,
                      type: AppSnackBarType.success,
                    );
                  },
                ),

                SizedBox(height: 14.h),

                // 3. Phone Support Card
                SupportContactTile(
                  title: S.of(context).phoneSupport,
                  subtitle: "920-XXX-XXXX",
                  actionText: S.of(context).callNow,
                  iconAsset: AppAssets.call,
                  onTap: () {
                    AppSnackBar.show(
                      context,
                      S.of(context).preparingPhoneCall,
                      type: AppSnackBarType.success,
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Helper tile widget for rendering support contacts elegantly.
class SupportContactTile extends StatelessWidget {
  const SupportContactTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.actionText,
    required this.iconAsset,
    this.onTap,
  });

  final String title;
  final String subtitle;
  final String actionText;
  final String iconAsset;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 16.h),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: AppColors.gray3,
            width: 1.w,
          ),
        ),
        child: Row(
          children: [
            // 1. Icon Container on the far right under RTL
            Container(
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppColors.warning.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14.r),
              ),
              child: SvgIcon(
                asset: iconAsset,
                color: AppColors.warning,
                width: 24.w,
                height: 24.h,
              ),
            ),
            SizedBox(width: 12.w),

            // 2. Texts (Name & Description)
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: AppTextStyles.semiBold16(context).copyWith(
                      color: AppColors.darkBlack,
                      fontWeight: FontWeight.bold,
                      fontSize: 16.sp,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: AppTextStyles.medium12(context).copyWith(
                      color: AppColors.slateGrey.withOpacity(0.5),
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: 12.w),

            // 3. Action text on the far left under RTL
            Text(
              actionText,
              style: AppTextStyles.semiBold12(context).copyWith(
                color: AppColors.gray4,
                fontWeight: FontWeight.w600,
                fontSize: 12.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
