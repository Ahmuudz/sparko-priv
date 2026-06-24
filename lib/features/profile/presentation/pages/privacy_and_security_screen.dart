import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_switch_tile.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_state.dart';
import 'package:sparko/generated/l10n.dart';

class PrivacyAndSecurityScreen extends StatefulWidget {
  const PrivacyAndSecurityScreen({super.key});

  @override
  State<PrivacyAndSecurityScreen> createState() =>
      _PrivacyAndSecurityScreenState();
}

class _PrivacyAndSecurityScreenState extends State<PrivacyAndSecurityScreen> {
  bool _hideIdentity = false;
  bool _allowPhotos = true;
  bool _didApplyProfile = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        final profile = state.profile;
        if (!_didApplyProfile && profile != null) {
          _didApplyProfile = true;
          setState(() {
            _hideIdentity = profile.isIdentityHidden;
            _allowPhotos = profile.allowPhotosInFinalReport;
          });
        }
        final message = state.message;
        if (state.status == ProfileStatus.error &&
            message != null &&
            message.isNotEmpty) {
          AppSnackBar.show(context, message, type: AppSnackBarType.error);
        }
      },
      builder: (context, state) {
        final profile = state.profile;
        final hideIdentity = profile?.isIdentityHidden ?? _hideIdentity;
        final allowPhotos = profile?.allowPhotosInFinalReport ?? _allowPhotos;

        return Scaffold(
          backgroundColor: AppColors.gray1,
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Reusable Custom App Bar (renders centered title and RTL-aligned back button)
                  CustomAppBar(
                    showBackButton: true,
                    rightArrow:
                        false, // Sits back button on right side under RTL
                    showLogo: false,
                    title: S.of(context).privacyAndSecurity,
                    centerTitle: true,
                    onBack: () => Navigator.of(context).pop(),
                  ),

                  SizedBox(height: 32.h),

                  // 1. Privacy Preferences Section
                  Text(
                    S.of(context).privacyPreferences,
                    style: AppTextStyles.medium14(context).copyWith(
                      color: AppColors.slateBlack,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // Hide Identity Switch Card
                  CustomSwitchTile(
                    title: S.of(context).hideIdentity,
                    subtitle: S.of(context).hideIdentitySubtitle,
                    value: hideIdentity,
                    onChanged: state.isSaving
                        ? (_) {}
                        : (value) => _updatePrivacy(
                            isIdentityHidden: value,
                            allowPhotosInFinalReport: allowPhotos,
                            successMessage: value
                                ? S.of(context).hideIdentityEnabled
                                : S.of(context).hideIdentityDisabled,
                          ),
                  ),

                  SizedBox(height: 14.h),

                  // Allow Photos Switch Card
                  CustomSwitchTile(
                    title: S.of(context).allowPhotos,
                    subtitle: S.of(context).allowPhotosSubtitle,
                    value: allowPhotos,
                    onChanged: state.isSaving
                        ? (_) {}
                        : (value) => _updatePrivacy(
                            isIdentityHidden: hideIdentity,
                            allowPhotosInFinalReport: value,
                            successMessage: value
                                ? S.of(context).allowPhotosEnabled
                                : S.of(context).allowPhotosDisabled,
                          ),
                  ),

                  SizedBox(height: 28.h),

                  // 2. Manage Permissions Section
                  Text(
                    S.of(context).managePermissions,
                    style: AppTextStyles.medium14(context).copyWith(
                      color: AppColors.slateBlack,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12.h),

                  // Camera Permission Card
                  PermissionTile(
                    title: S.of(context).camera,
                    subtitle: S.of(context).cameraSubtitle,
                    iconAsset: AppAssets.camera,
                  ),

                  SizedBox(height: 14.h),

                  // Photos & Gallery Permission Card
                  PermissionTile(
                    title: S.of(context).photos,
                    subtitle: S.of(context).photosSubtitle,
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
        );
      },
    );
  }

  Future<void> _updatePrivacy({
    required bool isIdentityHidden,
    required bool allowPhotosInFinalReport,
    required String successMessage,
  }) async {
    final success = await context.read<ProfileCubit>().updatePrivacy(
      isIdentityHidden: isIdentityHidden,
      allowPhotosInFinalReport: allowPhotosInFinalReport,
    );
    if (!mounted || !success) return;
    setState(() {
      _hideIdentity = isIdentityHidden;
      _allowPhotos = allowPhotosInFinalReport;
    });
    AppSnackBar.show(context, successMessage, type: AppSnackBarType.success);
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
        border: Border.all(color: AppColors.gray3, width: 1.w),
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
                  S.of(context).allowed,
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
