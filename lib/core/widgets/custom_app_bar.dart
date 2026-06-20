import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/arrow_back_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

/// App header: optional back control + centered logo.
///
/// Automatically handles RTL/LTR placement based on the active locale.
class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    this.showBackButton = true,
    this.rightArrow = false,
    this.showLogo = true,
    this.onBack,
    this.title,
    this.centerTitle = false,
    this.prefixTitleIcon,
    this.trailingAction,
  });

  final bool showBackButton;
  final bool rightArrow;
  final bool showLogo;
  final VoidCallback? onBack;
  final String? title;
  final bool centerTitle;
  final Widget? prefixTitleIcon;
  final Widget? trailingAction;
  

  static double _balanceWidth(BuildContext context) => 52.sp;

  Widget _back(BuildContext context) {
    return ArrowBackButton(
      onTap: onBack ?? () => Navigator.pop(context),
    );
  }

  @override
  Widget build(BuildContext context) {
    final double balance = _balanceWidth(context);

    // The back button is naturally placed on the start side (right in RTL, left in LTR)
    // The trailing action is naturally placed on the end side (left in RTL, right in LTR)
    final Widget startSide = showBackButton
        ? _back(context)
        : SizedBox(width: balance);

    final Widget endSide = trailingAction != null
        ? SizedBox(
            width: balance,
            child: Center(child: trailingAction!),
          )
        : SizedBox(width: balance);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        startSide,
        Expanded(
          child: showLogo
              ? Center(
                  child: SvgIcon(
                    asset: 'assets/images/Group.svg',
                    height: 40.sp,
                    width: 84.56.sp,
                    color: AppColors.primary,
                  ),
                )
              : title != null && title!.isNotEmpty
              ? Padding(
                  padding: EdgeInsetsDirectional.only(start: centerTitle ? 0.0 : 16.sp),
                  child: Align(
                    alignment: centerTitle ? Alignment.center : AlignmentDirectional.centerStart,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: centerTitle ? MainAxisAlignment.center : MainAxisAlignment.start,
                      children: [
                        if (prefixTitleIcon != null) ...[
                          prefixTitleIcon!,
                          SizedBox(width: 8.sp),
                        ],
                        Text(
                          title!,
                          textAlign: centerTitle ? TextAlign.center : TextAlign.start,
                          style: AppTextStyles.semiBold20(context).copyWith(
                            color: AppColors.darkBlack,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
        endSide,
      ],
    );
  }
}
