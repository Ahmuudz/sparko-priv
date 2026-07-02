import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/generated/l10n.dart';

class CustomFloatingNavBar extends StatelessWidget {
  const CustomFloatingNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    // Navigation items from right to left (RTL)
    // 0: الرئيسية (Home)
    // 1: مهامي (Tasks list)
    // 2: انجازاتي (Star/Favorite)
    // 3: حسابي (Profile)
    
    return Container(
      width: 398.w,
      height: 74.h,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(100.r),
        border: Border.all(
          color: AppColors.offWhite,
          width: 1.w,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Index 0: الرئيسية (Home) - Rendered on the right side in RTL
          _buildNavItem(
            context: context,
            index: 0,
            label: S.of(context).navHome,
            asset: AppAssets.home,
          ),
          
          // Index 1: مهامي (Tasks list)
          _buildNavItem(
            context: context,
            index: 1,
            label: S.of(context).navTasks,
            asset: AppAssets.tasks,
          ),
          
          // Index 2: انجازاتي (Star)
          _buildNavItem(
            context: context,
            index: 2,
            label: S.of(context).navRequests,
            asset: AppAssets.favorite,
          ),
          
          // Index 3: حسابي (Profile) - Rendered on the left side in RTL (right-to-left layout)
          _buildNavItem(
            context: context,
            index: 3,
            label: S.of(context).navProfile,
            asset: AppAssets.profile,
          ),
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required BuildContext context,
    required int index,
    required String label,
    required String asset,
  }) {
    final bool isActive = selectedIndex == index;
    
    return GestureDetector(
      onTap: () => onTabSelected(index),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeInOut,
        padding: EdgeInsets.symmetric(
          horizontal: isActive ? 16.w : 12.w,
          vertical: 8.h,
        ),
        decoration: BoxDecoration(
          color: isActive 
              ? AppColors.primary.withOpacity(0.08) 
              : Colors.transparent,
          borderRadius: BorderRadius.circular(100.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgIcon(
              asset: asset,
              width: asset == AppAssets.home ? 30.sp : 30.sp,
              height: asset == AppAssets.home ? 30.sp : 30.sp,
              color: isActive ? AppColors.primary : AppColors.gray4,
            ),
            if (isActive) ...[
              SizedBox(width: 8.w),
              Text(
                label,
                style: AppTextStyles.semiBold14(context).copyWith(
                  color: AppColors.primary,
                  fontSize: 14.sp,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
