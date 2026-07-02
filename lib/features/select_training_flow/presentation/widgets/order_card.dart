import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.initials,
    required this.statusLabel,
    required this.statusColor,
    required this.statusBackgroundColor,
    required this.borderColor,
    this.recommendationText,
    this.messageText,
    this.buttonText,
    this.onButtonClick,
    this.reasonText,
    this.onTap,
    this.isGrouped = false,
  });

  final String title;
  final String subtitle;
  final String initials;
  final String statusLabel;
  final Color statusColor;
  final Color statusBackgroundColor;
  final Color borderColor;
  final String? recommendationText;
  final String? messageText;
  final String? buttonText;
  final VoidCallback? onButtonClick;
  final String? reasonText;
  final VoidCallback? onTap;
  final bool isGrouped;

  bool get _isAcceptedVariant =>
      messageText != null && buttonText != null;

  bool get _isRejectedVariant => reasonText != null && reasonText!.isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final Widget cardChild = _buildVariant(context);

    final Widget child = isGrouped
        ? cardChild
        : Container(
            width: double.infinity,
            padding: EdgeInsets.all(16.w),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(16.r),
              border: Border.all(color: AppColors.offWhite, width: 1.w),
            ),
            child: cardChild,
          );

    if (onTap == null) {
      return child;
    }

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: child,
    );
  }

  Widget _buildVariant(BuildContext context) {
    if (_isAcceptedVariant) {
      return _AcceptedOrderCard(
        title: title,
        subtitle: subtitle,
        initials: initials,
        statusLabel: statusLabel,
        statusColor: statusColor,
        statusBackgroundColor: statusBackgroundColor,
        borderColor: borderColor,
        recommendationText: recommendationText,
        messageText: messageText!,
        buttonText: buttonText!,
        onButtonClick: onButtonClick,
      );
    }

    if (_isRejectedVariant) {
      return _RejectedOrderCard(
        title: title,
        subtitle: subtitle,
        initials: initials,
        statusLabel: statusLabel,
        statusColor: statusColor,
        statusBackgroundColor: statusBackgroundColor,
        reasonText: reasonText!,
      );
    }

    return _PendingOrderCard(
      title: title,
      subtitle: subtitle,
      initials: initials,
      statusLabel: statusLabel,
      statusColor: statusColor,
      statusBackgroundColor: statusBackgroundColor,
    );
  }
}

class _AcceptedOrderCard extends StatelessWidget {
  const _AcceptedOrderCard({
    required this.title,
    required this.subtitle,
    required this.initials,
    required this.statusLabel,
    required this.statusColor,
    required this.statusBackgroundColor,
    required this.borderColor,
    this.recommendationText,
    required this.messageText,
    required this.buttonText,
    required this.onButtonClick,
  });

  final String title;
  final String subtitle;
  final String initials;
  final String statusLabel;
  final Color statusColor;
  final Color statusBackgroundColor;
  final Color borderColor;
  final String? recommendationText;
  final String messageText;
  final String buttonText;
  final VoidCallback? onButtonClick;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (recommendationText != null && recommendationText!.isNotEmpty) ...[
          _InlineBanner(
            text: recommendationText!,
            color: statusColor,
            backgroundColor: statusBackgroundColor,
          ),
          SizedBox(height: 12.h),
        ],
        Directionality(
          textDirection: TextDirection.rtl,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _AcceptedStateIcon(color: statusColor),
              SizedBox(width: 12.w),
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(17.w),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(24.r),
                    border: Border.all(color: borderColor, width: 1.w),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _InitialsBox(
                            initials: initials,
                            size: 40.w,
                            borderRadius: 12.r,
                          ),
                          SizedBox(width: 12.w),
                          Expanded(
                            child: _OrderTitle(
                              title: title,
                              subtitle: subtitle,
                            ),
                          ),
                          SizedBox(width: 12.w),
                          _StatusChip(
                            label: statusLabel,
                            color: statusColor,
                            backgroundColor: statusBackgroundColor,
                          ),
                        ],
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        messageText,
                        textAlign: TextAlign.right,
                        style: AppTextStyles.medium14(
                          context,
                        ).copyWith(color: statusColor, fontWeight: FontWeight.bold),
                      ),
                      SizedBox(height: 8.h),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: onButtonClick,
                          style: OutlinedButton.styleFrom(
                            side: BorderSide(color: statusColor, width: 1.w),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14.r),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 12.h),
                            minimumSize: Size.fromHeight(45.h),
                          ),
                          child: Text(
                            buttonText,
                            style: AppTextStyles.semiBold14(
                              context,
                            ).copyWith(color: statusColor, fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                    ],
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

class _PendingOrderCard extends StatelessWidget {
  const _PendingOrderCard({
    required this.title,
    required this.subtitle,
    required this.initials,
    required this.statusLabel,
    required this.statusColor,
    required this.statusBackgroundColor,
  });

  final String title;
  final String subtitle;
  final String initials;
  final String statusLabel;
  final Color statusColor;
  final Color statusBackgroundColor;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: EdgeInsets.all(17.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: AppColors.offWhite, width: 1.w),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _InitialsBox(initials: initials, size: 60.w, borderRadius: 14.r),
            SizedBox(width: 12.w),
            Expanded(
              child: _OrderTitle(title: title, subtitle: subtitle),
            ),
            SizedBox(width: 12.w),
            _StatusChip(
              label: statusLabel,
              color: statusColor,
              backgroundColor: statusBackgroundColor,
            ),
          ],
        ),
      ),
    );
  }
}

class _RejectedOrderCard extends StatelessWidget {
  const _RejectedOrderCard({
    required this.title,
    required this.subtitle,
    required this.initials,
    required this.statusLabel,
    required this.statusColor,
    required this.statusBackgroundColor,
    required this.reasonText,
  });

  final String title;
  final String subtitle;
  final String initials;
  final String statusLabel;
  final Color statusColor;
  final Color statusBackgroundColor;
  final String reasonText;

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        padding: EdgeInsets.all(17.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(color: AppColors.offWhite, width: 1.w),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _InitialsBox(initials: initials, size: 60.w, borderRadius: 14.r),
                SizedBox(width: 12.w),
                Expanded(
                  child: _OrderTitle(title: title, subtitle: subtitle),
                ),
                SizedBox(width: 12.w),
                _StatusChip(
                  label: statusLabel,
                  color: statusColor,
                  backgroundColor: statusBackgroundColor,
                ),
              ],
            ),
            SizedBox(height: 12.h),
            _InlineBanner(
              text: reasonText,
              color: const Color(0xFF64748B),
              backgroundColor: AppColors.gray1,
              fontSize: 12.sp,
            ),
          ],
        ),
      ),
    );
  }
}

class _OrderTitle extends StatelessWidget {
  const _OrderTitle({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          title,
          textAlign: TextAlign.right,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.semiBold16(
            context,
          ).copyWith(
            color: AppColors.darkBlack,
            height: 1.75,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 4.h),
        Text(
          subtitle,
          textAlign: TextAlign.right,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.regular12(context).copyWith(
            color: AppColors.darkBlack.withValues(alpha: 0.5),
            height: 1.33,
          ),
        ),
      ],
    );
  }
}

class _InitialsBox extends StatelessWidget {
  const _InitialsBox({
    required this.initials,
    required this.size,
    required this.borderRadius,
  });

  final String initials;
  final double size;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.gray4.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: AppColors.gray3, width: 1.w),
      ),
      child: Text(
        initials,
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.semiBold14(
          context,
        ).copyWith(
          color: AppColors.darkBlack,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({
    required this.label,
    required this.color,
    required this.backgroundColor,
  });

  final String label;
  final Color color;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minWidth: 73.w),
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(137.r),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: AppTextStyles.semiBold14(
          context,
        ).copyWith(
          color: color,
          fontSize: 12.sp,
          letterSpacing: 0.2,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _InlineBanner extends StatelessWidget {
  const _InlineBanner({
    required this.text,
    required this.color,
    required this.backgroundColor,
    this.fontSize,
  });

  final String text;
  final Color color;
  final Color backgroundColor;
  final double? fontSize;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Text(
        text,
        textAlign: TextAlign.right,
        style: AppTextStyles.medium14(context).copyWith(
          color: color,
          fontSize: fontSize,
        ),
      ),
    );
  }
}

class _AcceptedStateIcon extends StatelessWidget {
  const _AcceptedStateIcon({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56.w,
      height: 56.w,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 1.5.r,
            offset: Offset(0, 1.h),
          ),
        ],
      ),
      child: Center(
        child: SvgIcon(
          asset: AppAssets.tickCircle,
          width: 24.w,
          height: 24.w,
          color: AppColors.white,
        ),
      ),
    );
  }
}
