import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/app_dialog_helper.dart';
import 'package:sparko/generated/l10n.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/utils/avatar_url_resolver.dart';
import 'package:sparko/features/home/presentation/cubit/home_cubit.dart';
import 'package:sparko/features/home/presentation/cubit/home_state.dart';
import 'package:sparko/features/profile/domain/entities/user_profile.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_cubit.dart';
import 'package:sparko/features/profile/presentation/cubit/profile_state.dart';
import 'package:sparko/features/profile/presentation/widgets/profile_menu_tile.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  void _showLogoutDialog() {
    AppDialogHelper.showLogoutDialog(
      context: context,
      onConfirm: () async {
        Navigator.of(context).pop();
        await context.read<ProfileCubit>().logout();
        if (!mounted) return;
        Navigator.of(
          context,
        ).pushNamedAndRemoveUntil(AppRoutes.login, (route) => false);
        AppSnackBar.show(
          context,
          S.of(context).logoutSuccess,
          type: AppSnackBarType.success,
        );
      },
    );
  }

  Widget _buildAvatarImage(String? avatarUrl) {
    final fullUrl = resolveAvatarUrl(avatarUrl);
    if (fullUrl != null) {
      return Image.network(
        fullUrl,
        headers: buildAvatarHeaders(avatarUrl),
        fit: BoxFit.cover,
        errorBuilder: (_, error, _) {
          if (kDebugMode) {
            debugPrint('Failed to load avatar image from: $fullUrl');
            debugPrint('Image loading error detail: $error');
          }
          return _buildAvatarPlaceholder();
        },
      );
    }
    return _buildAvatarPlaceholder();
  }

  Widget _buildAvatarPlaceholder() {
    return Container(
      color: AppColors.gray2,
      child: Center(
        child: Icon(Icons.person, color: AppColors.gray4, size: 22.w),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        final message = state.message;
        if (state.status == ProfileStatus.error &&
            message != null &&
            message.isNotEmpty) {
          AppSnackBar.show(context, message, type: AppSnackBarType.error);
        }
      },
      builder: (context, state) {
        final profile = state.profile ?? const UserProfile();
        final notificationEnabled = profile.isNotificationEnabled;

        return Scaffold(
          backgroundColor: AppColors.gray1,
          body: SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.only(
                left: 16.w,
                right: 16.w,
                top: 20.h,
                bottom: 110.h, // Bottom floating nav bar offset spacing
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Top User Profile Card
                  GestureDetector(
                    onTap: () async {
                      await Navigator.pushNamed(
                        context,
                        AppRoutes.accountDetails,
                      );
                      if (!context.mounted) return;
                      context.read<ProfileCubit>().loadProfile();
                    },
                    child: BlocBuilder<HomeCubit, HomeState>(
                      builder: (context, homeState) {
                        final summary = homeState.summary;
                        final summaryName = summary?.traineeName.trim() ?? '';
                        final summaryPhotoUrl = summary?.photoUrl.trim() ?? '';
                        final summarySpkId = summary?.spkId.trim() ?? '';
                        final fallbackSpkId =
                            profile.spkId?.trim().isNotEmpty == true
                            ? profile.spkId!.trim()
                            : profile.nationalId.trim();
                        final displayName = summaryName.isNotEmpty
                            ? summaryName
                            : profile.fullName.trim().isEmpty
                            ? S.of(context).mockStudentName
                            : profile.displayName;
                        final avatarUrl = summaryPhotoUrl.isNotEmpty
                            ? summaryPhotoUrl
                            : profile.avatarUrl;
                        final displaySpkId = summarySpkId.isNotEmpty
                            ? summarySpkId
                            : fallbackSpkId;

                        return Container(
                          padding: EdgeInsets.all(16.w),
                          decoration: BoxDecoration(
                            color: AppColors.white,
                            borderRadius: BorderRadius.circular(24.r),
                            border: Border.all(
                              color: const Color(0xFFE2E8F0),
                              width: 1.w,
                            ),
                          ),
                          child: Row(
                            children: [
                              // User profile card avatar (rendered on far-right under RTL)
                              Container(
                                width: 44.w,
                                height: 44.h,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.primary.withValues(
                                        alpha: 0.15,
                                      ),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: ClipOval(
                                  child: _buildAvatarImage(avatarUrl),
                                ),
                              ),
                              SizedBox(width: 12.w),

                              // User Info details
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      displayName,
                                      style: AppTextStyles.semiBold16(context)
                                          .copyWith(
                                            color: AppColors.darkBlack,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16.sp,
                                          ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Row(
                                      children: [
                                        Text(
                                          displaySpkId,
                                          style:
                                              AppTextStyles.regular14(
                                                context,
                                              ).copyWith(
                                                color: AppColors.primary,
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                        ),
                                        SizedBox(width: 12.w),
                                        // Active Badge
                                        Container(
                                          padding: EdgeInsets.symmetric(
                                            horizontal: 10.w,
                                            vertical: 4.h,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(
                                              0xFF34DEA7,
                                            ).withValues(alpha: 0.08),
                                            borderRadius: BorderRadius.circular(
                                              100.r,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Text(
                                                S.of(context).active,
                                                style:
                                                    AppTextStyles.semiBold10(
                                                      context,
                                                    ).copyWith(
                                                      color: const Color(
                                                        0xFF34DEA7,
                                                      ),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                    ),
                                              ),
                                              SizedBox(width: 4.w),
                                              Icon(
                                                Icons
                                                    .check_circle_outline_rounded,
                                                color: const Color(0xFF34DEA7),
                                                size: 12.sp,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 12.w),

                              // Navigation edit indicator arrow on far-left
                              Opacity(
                                opacity: 0.3,
                                child: SvgIcon(
                                  asset: AppAssets.arrowLeft,
                                  width: 16.w,
                                  height: 16.h,
                                ),
                              ),
                              Icon(
                                Directionality.of(context) == TextDirection.rtl
                                    ? Icons.arrow_forward_ios_rounded
                                    : Icons.arrow_back_ios_new_rounded,
                                size: 14.sp,
                                color: AppColors.gray4.withValues(alpha: 0.5),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),

                  SizedBox(height: 20.h),

                  // 2. Settings Section ("الإعدادات")
                  Text(
                    S.of(context).settings,
                    style: AppTextStyles.medium14(context).copyWith(
                      color: AppColors.slateBlack,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Column(
                    children: [
                      // Notifications
                      ProfileMenuTile(
                        title: S.of(context).notifications,
                        subtitle: notificationEnabled
                            ? S.of(context).enabled
                            : S.of(context).disabled,
                        icon: SvgIcon(
                          asset: AppAssets.notification,
                          color: AppColors.warning,
                          width: 24.w,
                          height: 24.h,
                        ),
                        trailing: Directionality(
                          textDirection: TextDirection.ltr,
                          child: CupertinoSwitch(
                            value: notificationEnabled,
                            activeTrackColor: AppColors.accent,
                            onChanged: state.isSaving
                                ? null
                                : (value) async {
                                    final success = await context
                                        .read<ProfileCubit>()
                                        .updateNotifications(value);
                                    if (!context.mounted || !success) return;
                                    AppSnackBar.show(
                                      context,
                                      value
                                          ? S
                                                .of(context)
                                                .notificationsEnabledSuccess
                                          : S
                                                .of(context)
                                                .notificationsDisabledSuccess,
                                      type: AppSnackBarType.success,
                                    );
                                  },
                          ),
                        ),
                      ),
                      SizedBox(height: 12.h),

                      // Language
                      ProfileMenuTile(
                        title: S.of(context).language,
                        subtitle: profile.languageCode == 'en'
                            ? S.of(context).english
                            : S.of(context).arabic,
                        icon: SvgIcon(
                          asset: AppAssets.translate,
                          color: AppColors.warning,
                          width: 24.w,
                          height: 24.h,
                        ),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.languageSelection,
                          );
                        },
                      ),
                      SizedBox(height: 12.h),

                      // Privacy & Security
                      ProfileMenuTile(
                        title: S.of(context).privacyAndSecurity,
                        subtitle: S.of(context).managePassword,
                        icon: SvgIcon(
                          asset: AppAssets.lock,
                          color: AppColors.warning,
                          width: 24.w,
                          height: 24.h,
                        ),
                        onTap: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes.privacyAndSecurity,
                          );
                        },
                      ),
                    ],
                  ),

                  SizedBox(height: 20.h),

                  // 3. Services Section
                  // Text(
                  //   S.of(context).services,
                  //   style: AppTextStyles.medium14(context).copyWith(
                  //     color: AppColors.slateBlack,
                  //     fontWeight: FontWeight.bold,
                  //   ),
                  // ),
                  // SizedBox(height: 8.h),
                  // Column(
                  //   children: [
                  //     // Field training opportunities
                  //     ProfileMenuTile(
                  //       title: S.of(context).fieldTrainingOpportunities,
                  //       subtitle: S.of(context).toExplore,
                  //       icon: SvgIcon(
                  //         asset: AppAssets.work,
                  //         color: AppColors.warning,
                  //         width: 24.w,
                  //         height: 24.h,
                  //       ),
                  //     ),
                  //     SizedBox(height: 12.h),

                  //     // Sparko moments
                  //     ProfileMenuTile(
                  //       title: S.of(context).sparkoMoments,
                  //       subtitle: S.of(context).communityAndPhotos,
                  //       icon: SvgIcon(
                  //         asset: AppAssets.global,
                  //         color: AppColors.warning,
                  //         width: 24.w,
                  //         height: 24.h,
                  //       ),
                  //     ),
                  //   ],
                  // ),

                  // SizedBox(height: 20.h),

                  // 4. About Section ("عن Sparko")
                  Text(
                    S.of(context).aboutSparko,
                    style: AppTextStyles.medium14(context).copyWith(
                      color: AppColors.slateBlack,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Column(
                    children: [
                      // Support
                      ProfileMenuTile(
                        title: S.of(context).support,
                        subtitle: S.of(context).contactUs,
                        icon: SvgIcon(
                          asset: AppAssets.support,
                          color: AppColors.warning,
                          width: 24.w,
                          height: 24.h,
                        ),
                        onTap: () {
                          Navigator.pushNamed(context, AppRoutes.support);
                        },
                      ),
                      SizedBox(height: 14.h),

                      // Reusable Logout button card styled precisely as Figma (#F0F2F4 grey bg)
                      GestureDetector(
                        onTap: _showLogoutDialog,
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 16.h,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors
                                .gray2, // Figma background color #F0F2F4
                            borderRadius: BorderRadius.circular(24.r),
                            border: Border.all(
                              color: const Color(0xFFF1F5F9), // Stroke color
                              width: 1.w,
                            ),
                          ),
                          child: Row(
                            children: [
                              // Logout icon Container (on the far-right under RTL)
                              Container(
                                padding: EdgeInsets.all(12.w),
                                decoration: BoxDecoration(
                                  color: AppColors.white,
                                  borderRadius: BorderRadius.circular(14.r),
                                ),
                                child: SvgIcon(
                                  asset: AppAssets.logout,
                                  color: AppColors.slateGrey,
                                  width: 24.w,
                                  height: 24.h,
                                ),
                              ),
                              SizedBox(width: 12.w),

                              // Text Label
                              Expanded(
                                child: Text(
                                  S.of(context).logout,
                                  style: AppTextStyles.semiBold16(context)
                                      .copyWith(
                                        color: AppColors.slateGrey,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16.sp,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
