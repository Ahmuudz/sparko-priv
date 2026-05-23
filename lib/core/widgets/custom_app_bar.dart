import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/arrow_back_button.dart';
import 'package:sparko/core/widgets/svg_icon.dart';

/// App header: optional back control + centered logo.
///
/// When [showBackButton] is false, the logo is horizontally centered using two
/// [SizedBox] placeholders (width **52**) so layout stays symmetric.
class CustomAppBar extends StatelessWidget {
  const CustomAppBar({
    super.key,
    this.showBackButton = true,
    this.rightArrow = false,
    this.showLogo = true,
    this.onBack,
    this.title,
  });

  final bool showBackButton;
  final bool rightArrow;
  final bool showLogo;
  final VoidCallback? onBack;
  final String? title;

  static double _balanceWidth(BuildContext context) => 52.sp;

  Widget _back(BuildContext context) {
    return ArrowBackButton(
      onTap: onBack ?? () => Navigator.pop(context),
      iconOnRight: rightArrow,
    );
  }

  @override
  Widget build(BuildContext context) {
    final double balance = _balanceWidth(context);

    final Widget startSide = showBackButton && !rightArrow
        ? _back(context)
        : SizedBox(width: balance);

    final Widget endSide = showBackButton && rightArrow
        ? _back(context)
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
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      title!,
                      textAlign: TextAlign.start,
                      style: AppTextStyles.semiBold20(context).copyWith(
                        color: AppColors.darkBlack,
                        fontWeight: FontWeight.w600,
                      ),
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
