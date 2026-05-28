import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_switch_tile.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';

class PrivacyAndSecurityScreen extends StatefulWidget {
  const PrivacyAndSecurityScreen({super.key});

  @override
  State<PrivacyAndSecurityScreen> createState() => _PrivacyAndSecurityScreenState();
}

class _PrivacyAndSecurityScreenState extends State<PrivacyAndSecurityScreen> {
  bool _hideIdentity = false;
  bool _allowPhotos = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Reusable Custom App Bar (renders centered title and RTL-aligned back button)
                CustomAppBar(
                  showBackButton: true,
                  rightArrow: false, // Sits back button on right side under RTL
                  showLogo: false,
                  title: "الخصوصية والأمان",
                  centerTitle: true,
                  onBack: () => Navigator.of(context).pop(),
                ),

                SizedBox(height: 32.h),

                // 1. Privacy Preferences Section
                Text(
                  "تفضيلات الخصوصية في لحظات Sparko",
                  style: AppTextStyles.medium14(context).copyWith(
                    color: AppColors.slateBlack,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12.h),

                // Hide Identity Switch Card
                CustomSwitchTile(
                  title: "إخفاء هويتي في لحظات Sparko",
                  subtitle: "تظهر باسم \"مستخدم مجهول\" في المحتوى",
                  value: _hideIdentity,
                  onChanged: (value) {
                    setState(() {
                      _hideIdentity = value;
                    });
                    AppSnackBar.show(
                      context,
                      _hideIdentity ? "تم تفعيل إخفاء الهوية بنجاح." : "تم إلغاء إخفاء الهوية.",
                      type: AppSnackBarType.success,
                    );
                  },
                ),

                SizedBox(height: 14.h),

                // Allow Photos Switch Card
                CustomSwitchTile(
                  title: "السماح بالصور داخل التقرير النهائي",
                  subtitle: "تضمين صورك في التقرير الرسمي",
                  value: _allowPhotos,
                  onChanged: (value) {
                    setState(() {
                      _allowPhotos = value;
                    });
                    AppSnackBar.show(
                      context,
                      _allowPhotos ? "تم تفعيل السماح بتضمين الصور." : "تم إلغاء السماح بتضمين الصور.",
                      type: AppSnackBarType.success,
                    );
                  },
                ),

                SizedBox(height: 28.h),

                // 2. Manage Permissions Section
                Text(
                  "إدارة الصلاحيات",
                  style: AppTextStyles.medium14(context).copyWith(
                    color: AppColors.slateBlack,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 12.h),

                // Camera Permission Card
                const PermissionTile(
                  title: "الكاميرا",
                  subtitle: "التقاط الصور والفيديو",
                  iconAsset: AppAssets.camera,
                ),

                SizedBox(height: 14.h),

                // Photos & Gallery Permission Card
                const PermissionTile(
                  title: "الصور والمعرض",
                  subtitle: "الوصول لصور الجهاز",
                  iconAsset: AppAssets.gallery,
                ),

                SizedBox(height: 14.h),

                // Notifications Permission Card
                const PermissionTile(
                  title: "الإشهارات",
                  subtitle: "تلقّي تنبيهات Sparko",
                  iconAsset: AppAssets.notification,
                ),
                SizedBox(height: 20.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Dedicated sub-widget for rendering permissions elegantly.
class PermissionTile extends StatelessWidget {
  const PermissionTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.iconAsset,
  });

  final String title;
  final String subtitle;
  final String iconAsset;

  @override
  Widget build(BuildContext context) {
    return Container(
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

          // 3. Green "Allowed" Badge on the far left under RTL
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.08),
              borderRadius: BorderRadius.circular(100.r),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "مسموح",
                  style: AppTextStyles.semiBold10(context).copyWith(
                    color: AppColors.accent,
                    fontWeight: FontWeight.bold,
                    fontSize: 10.sp,
                  ),
                ),
                SizedBox(width: 4.w),
                SvgIcon(
                  asset: AppAssets.tickCircle,
                  color: AppColors.accent,
                  width: 12.w,
                  height: 12.h,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
