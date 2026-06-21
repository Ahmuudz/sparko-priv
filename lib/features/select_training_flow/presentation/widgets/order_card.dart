import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';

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

  bool get _hasExpandedContent {
    return recommendationText != null ||
        messageText != null ||
        buttonText != null ||
        reasonText != null;
  }

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.offWhite),
      ),
      child: _hasExpandedContent
          ? _ExpandedStatusCard(
              title: title,
              subtitle: subtitle,
              initials: initials,
              statusLabel: statusLabel,
              statusColor: statusColor,
              statusBackgroundColor: statusBackgroundColor,
              borderColor: borderColor,
              recommendationText: recommendationText,
              messageText: messageText,
              buttonText: buttonText,
              onButtonClick: onButtonClick,
              reasonText: reasonText,
            )
          : _CompactStatusCard(
              title: title,
              subtitle: subtitle,
              initials: initials,
              statusLabel: statusLabel,
              statusColor: statusColor,
              statusBackgroundColor: statusBackgroundColor,
            ),
    );

    if (onTap == null) {
      return card;
    }

    return GestureDetector(onTap: onTap, child: card);
  }
}

class _CompactStatusCard extends StatelessWidget {
  const _CompactStatusCard({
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _InitialsBox(initials: initials),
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
    );
  }
}

class _ExpandedStatusCard extends StatelessWidget {
  const _ExpandedStatusCard({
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

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (recommendationText != null) ...[
          _InlineBanner(
            text: recommendationText!,
            color: statusColor,
            backgroundColor: statusBackgroundColor,
          ),
          SizedBox(height: 12.h),
        ],
        Container(
          padding: EdgeInsets.all(17.w),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(24.r),
            border: Border.all(color: borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  _StatusChip(
                    label: statusLabel,
                    color: statusColor,
                    backgroundColor: statusBackgroundColor,
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: _OrderTitle(title: title, subtitle: subtitle),
                  ),
                  SizedBox(width: 12.w),
                  _InitialsBox(initials: initials),
                ],
              ),
              if (messageText != null) ...[
                SizedBox(height: 12.h),
                Text(
                  messageText!,
                  textAlign: TextAlign.right,
                  style: AppTextStyles.medium14(
                    context,
                  ).copyWith(color: statusColor),
                ),
              ],
              if (buttonText != null) ...[
                SizedBox(height: 8.h),
                OutlinedButton(
                  onPressed: onButtonClick,
                  style: OutlinedButton.styleFrom(
                    side: BorderSide(color: statusColor),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12.h),
                  ),
                  child: Text(
                    buttonText!,
                    style: AppTextStyles.semiBold14(
                      context,
                    ).copyWith(color: statusColor),
                  ),
                ),
              ],
              if (reasonText != null) ...[
                SizedBox(height: 12.h),
                _InlineBanner(
                  text: reasonText!,
                  color: statusColor,
                  backgroundColor: statusBackgroundColor,
                ),
              ],
            ],
          ),
        ),
      ],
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
          textAlign: TextAlign.start,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.semiBold16(
            context,
          ).copyWith(color: AppColors.darkBlack, height: 1.4),
        ),
        SizedBox(height: 4.h),
        Text(
          subtitle,
          textAlign: TextAlign.start,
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
  const _InitialsBox({required this.initials});

  final String initials;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48.w,
      height: 48.w,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: AppColors.gray4.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(color: AppColors.gray3),
      ),
      child: Text(
        initials,
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.semiBold14(
          context,
        ).copyWith(color: AppColors.darkBlack),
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
        ).copyWith(color: color, fontSize: 12.sp, letterSpacing: 0.2),
      ),
    );
  }
}

class _InlineBanner extends StatelessWidget {
  const _InlineBanner({
    required this.text,
    required this.color,
    required this.backgroundColor,
  });

  final String text;
  final Color color;
  final Color backgroundColor;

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
        style: AppTextStyles.medium14(context).copyWith(color: color),
      ),
    );
  }
}
