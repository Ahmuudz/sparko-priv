import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/core/utils/constants.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/network/auth_token_storage.dart';
import 'package:sparko/generated/l10n.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.name,
    required this.notificationCount,
    required this.onNotificationPressed,
    this.photoUrl,
  });

  final String name;
  final int notificationCount;
  final VoidCallback onNotificationPressed;
  final String? photoUrl;

  Widget _buildAvatarImage(String? avatarUrl) {
    final url = avatarUrl?.trim();
    if (url != null && url.isNotEmpty) {
      final String fullUrl = url.startsWith('http')
          ? url
          : '${AppConstants.baseUrl}${url.startsWith('/') ? '' : '/'}$url';
      final token = sl<AuthTokenStorage>().accessToken;
      return Image.network(
        fullUrl,
        headers: token != null && token.isNotEmpty
            ? {'Authorization': 'Bearer $token'}
            : null,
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
        child: Icon(
          Icons.person,
          color: AppColors.gray4,
          size: 22.w,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Profile Image (far right in RTL / far left in LTR)
        Container(
          width: 44.w,
          height: 44.h,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
          ),
          child: ClipOval(
            child: _buildAvatarImage(photoUrl),
          ),
        ),
        SizedBox(width: 12.w),

        // Welcome text in the middle
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                S.of(context).hello,
                style: AppTextStyles.medium12(context).copyWith(
                  color: Colors.black.withOpacity(0.5),
                  fontSize: 12.sp,
                ),
              ),
              SizedBox(height: 4.h),
              Text(
                name,
                style: AppTextStyles.semiBold16(context).copyWith(
                  color: const Color(0xFF0F172B),
                  fontSize: 16.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 12.w),

        // Notification bell button (far left in RTL / far right in LTR)
        GestureDetector(
          onTap: onNotificationPressed,
          behavior: HitTestBehavior.opaque,
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 44.w,
                height: 44.h,
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(12.r),
                  border: Border.all(color: AppColors.gray3, width: 1.w),
                ),
                child: const Center(
                  child: SvgIcon(
                    asset: AppAssets.notificationSolid,
                    height: 24,
                    width: 24,
                    color: AppColors.gray3,
                  ),
                ),
              ),
              if (notificationCount > 0)
                Positioned(
                  top: 10.h,
                  right: 12.w,
                  child: Container(
                    width: 7.w,
                    height: 7.h,
                    decoration: const BoxDecoration(
                      color: AppColors.primary,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
