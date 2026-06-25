import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/generated/l10n.dart';

class SupportTabs extends StatelessWidget {
  const SupportTabs({
    super.key,
    required this.isRtl,
    required this.selectedIndex,
    required this.onTabChanged,
  });

  final bool isRtl;
  final int selectedIndex;
  final ValueChanged<int> onTabChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 74.h,
      padding: EdgeInsets.all(6.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(color: AppColors.gray3),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
        children: [
          Expanded(
            child: SupportTabItem(
              title: S.of(context).liveChat,
              subtitle: S.of(context).liveChatHours,
              iconAsset: AppAssets.support,
              isActive: selectedIndex == 1,
              isRtl: isRtl,
              onTap: () => onTabChanged(1),
            ),
          ),
          SizedBox(width: 24.w),
          Expanded(
            child: SupportTabItem(
              title: S.of(context).supportTicketsTab,
              isActive: selectedIndex == 0,
              isRtl: isRtl,
              onTap: () => onTabChanged(0),
            ),
          ),
        ],
      ),
    );
  }
}

class SupportTabItem extends StatelessWidget {
  const SupportTabItem({
    super.key,
    required this.title,
    this.subtitle,
    this.iconAsset,
    required this.isActive,
    required this.isRtl,
    required this.onTap,
  });

  final String title;
  final String? subtitle;
  final String? iconAsset;
  final bool isActive;
  final bool isRtl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    if (isActive) {
      return Container(
        height: double.infinity,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: AppColors.gray1,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.gray3),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 4,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16.r),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Row(
                textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (iconAsset != null) ...[
                    SvgIcon(
                      asset: iconAsset!,
                      color: AppColors.slateBlack,
                      width: 24.w,
                      height: 24.w,
                    ),
                    SizedBox(width: 8.w),
                  ],
                  Flexible(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.semiBold14(context).copyWith(
                            color: AppColors.slateBlack,
                          ),
                        ),
                        if (subtitle != null) ...[
                          SizedBox(height: 2.h),
                          Text(
                            subtitle!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.medium11(context).copyWith(
                              color: AppColors.darkBlack.withValues(alpha: 0.5),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    } else {
      return Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w),
            child: Row(
              textDirection: isRtl ? ui.TextDirection.rtl : ui.TextDirection.ltr,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (iconAsset != null) ...[
                  SvgIcon(
                    asset: iconAsset!,
                    color: AppColors.gray4,
                    width: 24.w,
                    height: 24.w,
                  ),
                  SizedBox(width: 8.w),
                ],
                Flexible(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.semiBold14(context).copyWith(
                          color: AppColors.gray4,
                        ),
                      ),
                      if (subtitle != null) ...[
                        SizedBox(height: 2.h),
                        Text(
                          subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.medium11(context).copyWith(
                            color: AppColors.gray4.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }
}
