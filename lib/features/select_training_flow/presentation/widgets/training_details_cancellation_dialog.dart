import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/generated/l10n.dart';

class TrainingDetailsCancellationDialog extends StatelessWidget {
  const TrainingDetailsCancellationDialog({
    super.key,
    required this.actionRoute,
  });

  final String actionRoute;

  @override
  Widget build(BuildContext context) {
    final l10n = S.of(context);

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24.sp),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.sp, vertical: 32.sp),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 56.sp,
              height: 56.sp,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(
                  Icons.info_outline,
                  color: AppColors.primary,
                  size: 28.sp,
                ),
              ),
            ),
            SizedBox(height: 20.sp),
            Text(
              l10n.trainingDetailsCancellationMessage,
              textAlign: TextAlign.center,
              style: AppTextStyles.semiBold16(context).copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.neutralBlack,
              ),
            ),
            SizedBox(height: 24.sp),
            SizedBox(
              width: double.infinity,
              child: CustomButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pushReplacementNamed(context, actionRoute);
                },
                text: l10n.trainingDetailsBackToHome,
                textStyle: AppTextStyles.semiBold16(context).copyWith(
                  color: AppColors.white,
                  fontWeight: FontWeight.w700,
                ),
                backgroundColor: AppColors.primary,
                textColor: AppColors.white,
                borderRadius: 12.sp,
                height: 48.sp,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
