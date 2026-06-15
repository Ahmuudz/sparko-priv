import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class VirtualCardScreen extends StatelessWidget {
  const VirtualCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(flex: 1),

                // Student Virtual Card
                Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF39C499), Color(0xFF037B47)],
                    ),
                    borderRadius: BorderRadius.circular(24.r),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 15,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Header Row: Logo & STC Company Info
                      Padding(
                        padding: EdgeInsets.only(
                          left: 20.w,
                          right: 20.w,
                          top: 20.h,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Sparko Logo on the left
                            SvgIcon(
                              asset: AppAssets.logo,
                              width: 80.w,
                              height: 24.h,
                              color: Colors.white,
                            ),

                            // STC Container on the right
                            Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  'شركة الاتصالات السعودية (stc)',
                                  style: AppTextStyles.semiBold12(context).copyWith(
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 8.w),
                                Container(
                                  width: 36.w,
                                  height: 36.w,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(14.r),
                                    border: Border.all(
                                      color: Colors.white.withOpacity(0.2),
                                      width: 1,
                                    ),
                                  ),
                                  alignment: Alignment.center,
                                  child: Text(
                                    'STC',
                                    style: AppTextStyles.semiBold14(context)
                                        .copyWith(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16.h),

                      // Center Content: Avatar & Name
                      Column(
                        children: [
                          // Avatar Container
                          Container(
                            width: 72.w,
                            height: 72.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white,
                                width: 1.5,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Icon(
                              Icons.person_rounded,
                              color: Colors.white,
                              size: 44.sp,
                            ),
                          ),
                          SizedBox(height: 8.h),
                          Text(
                            'ماجد بقشان',
                            style: AppTextStyles.semiBold18(context).copyWith(
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'طالب - " تدريب تعاوني "',
                            style: AppTextStyles.regular14(context).copyWith(
                              color: Colors.white.withOpacity(0.8),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: 24.h),

                      // Details Row: Official Verification QR & SPK ID
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            // Left side: Official Verification QR placeholder
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 54.w,
                                  height: 54.w,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  alignment: Alignment.center,
                                  child: Icon(
                                    Icons.qr_code_2_rounded,
                                    color: AppColors.darkBlack,
                                    size: 44.sp,
                                  ),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  'التحقق الرسمي',
                                  style: AppTextStyles.regular10(context)
                                      .copyWith(color: Colors.white),
                                ),
                              ],
                            ),

                            // Right side: SPK ID
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Text(
                                  'SPK ID',
                                  style: AppTextStyles.semiBold16(context)
                                      .copyWith(color: Colors.white),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  'SPK-U-2026-01',
                                  style: AppTextStyles.regular16(context)
                                      .copyWith(color: Colors.white),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: 16.h),

                      // Footer Bar
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withOpacity(0.2),
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(24.r),
                            bottomRight: Radius.circular(24.r),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            // Active Tag
                            Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: 10.w,
                                vertical: 4.h,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0x3300D492),
                                borderRadius: BorderRadius.circular(100.r),
                                border: Border.all(
                                  color: const Color(0x6600D492),
                                  width: 0.6,
                                ),
                              ),
                              child: Text(
                                'نشط',
                                style: AppTextStyles.semiBold10(context).copyWith(
                                  color: AppColors.accent,
                                ),
                              ),
                            ),

                            // Brand title text
                            Text(
                              'SPARKO DIGITAL ID',
                              style: AppTextStyles.regular12(context).copyWith(
                                color: Colors.white.withOpacity(0.7),
                                letterSpacing: 0.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 1),

                // Warning Banner Below Card
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
                  decoration: BoxDecoration(
                    color: AppColors.warning.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14.r),
                    border: Border.all(color: AppColors.warning, width: 1),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Text
                      Expanded(
                        child: Text(
                          'ﺗُستخدم بطاقة Sparko عند دخولك إﱃ الجهة المستضيفة للتدريب الميداني، وتظل سارية طوال مدة البرنامج المعتمد.',
                          textAlign: TextAlign.right,
                          style: AppTextStyles.medium12(context).copyWith(
                            color: AppColors.warning,
                            height: 1.5,
                          ),
                        ),
                      ),
                      SizedBox(width: 8.w),

                      // Lightbulb Icon Container
                      Container(
                        width: 32.w,
                        height: 32.w,
                        decoration: BoxDecoration(
                          color: AppColors.warning.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: SvgIcon(
                          asset: AppAssets.lightBulb,
                          width: 16.w,
                          height: 16.h,
                          color: AppColors.warning,
                        ),
                      ),
                    ],
                  ),
                ),

                const Spacer(flex: 2),

                // Bottom Button
                CustomButton(
                  onPressed: () {
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      AppRoutes.dashboard,
                      (route) => false,
                    );
                  },
                  text: 'ابدأ رحلتك المهنية الآن',
                  backgroundColor: AppColors.primary,
                  borderRadius: 12.r,
                  height: 48.h,
                  textStyle: AppTextStyles.semiBold16(context).copyWith(
                    color: AppColors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
