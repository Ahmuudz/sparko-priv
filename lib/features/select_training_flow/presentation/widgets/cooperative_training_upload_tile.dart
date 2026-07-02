import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/generated/l10n.dart';

class CooperativeTrainingUploadTile extends StatelessWidget {
  const CooperativeTrainingUploadTile({
    super.key,
    required this.title,
    this.subtitle,
    this.onTap,
    required this.icon,
    this.isLoading = false,
    this.isSuccess = false,
    this.isError = false,
  });

  final String title;
  final String? subtitle;
  final VoidCallback? onTap;
  final String icon;
  final bool isLoading;
  final bool isSuccess;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    Color tileBgColor = AppColors.white;
    Color borderColor = AppColors.gray3;
    Color titleColor = AppColors.darkBlack;
    Color iconBgColor = AppColors.warning.withOpacity(0.08);
    Widget iconWidget;

    if (isLoading) {
      tileBgColor = AppColors.secondary.withOpacity(0.08);
      borderColor = AppColors.secondary.withOpacity(0.4);
      titleColor = AppColors.secondary;
      iconBgColor = AppColors.secondary.withOpacity(0.12);
      iconWidget = _GradientSpinner(
        color: AppColors.secondary,
        size: 24.sp,
      );
    } else if (isSuccess) {
      tileBgColor = AppColors.successGreenBg;
      borderColor = const Color(0xFF5EE9B5);
      titleColor = const Color(0xFF007A55);
      iconBgColor = AppColors.successGreen.withOpacity(0.12);
      iconWidget = SvgIcon(
        asset: 'assets/icons/tick-circle.svg',
        width: 24.sp,
        height: 24.sp,
        color: const Color(0xFF007A55),
      );
    } else if (isError) {
      tileBgColor = AppColors.error.withOpacity(0.08);
      borderColor = AppColors.error.withOpacity(0.4);
      titleColor = AppColors.error;
      iconBgColor = AppColors.error.withOpacity(0.12);
      iconWidget = SvgIcon(
        asset: 'assets/icons/close-circle.svg',
        width: 24.sp,
        height: 24.sp,
        color: AppColors.error,
      );
    } else {
      iconWidget = SvgIcon(
        asset: icon,
        width: 24.sp,
        height: 24.sp,
        color: AppColors.warning,
      );
    }

    final effectiveSubtitle = subtitle ?? S.of(context).pressToAddFile;

    return Material(
      color: tileBgColor,
      borderRadius: BorderRadius.circular(16.r),
      child: InkWell(
        onTap: isLoading ? null : onTap,
        borderRadius: BorderRadius.circular(16.r),
        child: Container(
          padding: EdgeInsets.all(12.sp),
          decoration: BoxDecoration(
            border: Border.all(color: borderColor),
            borderRadius: BorderRadius.circular(16.r),
          ),
          child: Row(
            children: [
              Container(
                width: 42.sp,
                height: 42.sp,
                decoration: BoxDecoration(
                  color: iconBgColor,
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: iconWidget,
                ),
              ),
              SizedBox(width: 12.sp),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      textAlign: TextAlign.start,
                      style: AppTextStyles.semiBold14(
                        context,
                      ).copyWith(color: titleColor),
                    ),
                    SizedBox(height: 4.sp),
                    Text(
                      effectiveSubtitle,
                      textAlign: TextAlign.start,
                      style: AppTextStyles.regular12(
                        context,
                      ).copyWith(
                        color: isLoading
                            ? AppColors.darkBlack.withOpacity(0.5)
                            : isSuccess
                                ? const Color(0xFF007A55).withOpacity(0.6)
                                : isError
                                    ? AppColors.error.withOpacity(0.6)
                                    : AppColors.darkBlack.withOpacity(0.5),
                      ),
                    ),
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

class _GradientSpinner extends StatefulWidget {
  const _GradientSpinner({
    required this.color,
    required this.size,
  });

  final Color color;
  final double size;

  @override
  State<_GradientSpinner> createState() => _GradientSpinnerState();
}

class _GradientSpinnerState extends State<_GradientSpinner>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: ShaderMask(
        shaderCallback: (bounds) {
          return SweepGradient(
            colors: [
              widget.color.withOpacity(0.0),
              widget.color,
            ],
            stops: const [0.0, 1.0],
          ).createShader(bounds);
        },
        blendMode: BlendMode.srcIn,
        child: Container(
          width: widget.size,
          height: widget.size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: 2.5.sp,
            ),
          ),
        ),
      ),
    );
  }
}
