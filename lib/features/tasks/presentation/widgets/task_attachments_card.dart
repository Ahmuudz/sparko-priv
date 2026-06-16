import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/generated/l10n.dart';

class TaskAttachmentsCard extends StatelessWidget {
  const TaskAttachmentsCard({
    super.key,
    required this.isSubmitted,
    required this.uploadedFileName,
    required this.isFileError,
    required this.notesController,
    required this.charCount,
    required this.onUploadTap,
    required this.onClearUpload,
    required this.onSubmit,
  });

  final bool isSubmitted;
  final String? uploadedFileName;
  final bool isFileError;
  final TextEditingController notesController;
  final int charCount;
  final VoidCallback onUploadTap;
  final VoidCallback onClearUpload;
  final VoidCallback onSubmit;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(24.r),
        border: Border.all(
          color: AppColors.offWhite,
          width: 1.w,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            S.of(context).attachmentsTitle,
            style: AppTextStyles.medium12(context).copyWith(
              color: AppColors.darkBlack.withOpacity(0.5),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16.h),

          if (!isSubmitted) ...[
            // Active In-Progress Submission
            GestureDetector(
              onTap: onUploadTap,
              child: CustomPaint(
                painter: DashedBorderPainter(
                  color: AppColors.gray3,
                  borderRadius: 12.r,
                  dashLength: 6.w,
                  gap: 4.w,
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 24.h,
                  ),
                  alignment: Alignment.center,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: EdgeInsets.all(12.w),
                        decoration: BoxDecoration(
                          color: AppColors.warning.withOpacity(0.08),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.file_upload_outlined,
                          color: AppColors.warning,
                          size: 24.sp,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        S.of(context).pdfPickerTitle,
                        style: AppTextStyles.semiBold14(
                          context,
                        ).copyWith(
                          color: AppColors.slateBlack,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        S.of(context).pdfPickerSubtitle,
                        style: AppTextStyles.regular12(
                          context,
                        ).copyWith(
                          color: AppColors.darkBlack.withOpacity(0.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            if (uploadedFileName != null) ...[
              SizedBox(height: 12.h),
              Container(
                height: 52.h,
                padding: EdgeInsets.symmetric(
                  horizontal: 16.w,
                ),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14.r),
                  border: Border.all(
                    color: AppColors.offWhite,
                    width: 1.w,
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      isFileError
                          ? Icons.cancel_rounded
                          : Icons.check_circle_rounded,
                      color: isFileError ? AppColors.error : AppColors.accent,
                      size: 20.sp,
                    ),
                    SizedBox(width: 8.w),
                    Expanded(
                      child: Text(
                        uploadedFileName!,
                        style: AppTextStyles.medium14(
                          context,
                        ).copyWith(
                          color: AppColors.slateBlack,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    IconButton(
                      onPressed: onClearUpload,
                      icon: Icon(
                        Icons.delete_outline_rounded,
                        color: AppColors.error,
                        size: 20.sp,
                      ),
                    ),
                  ],
                ),
              ),
              if (isFileError) ...[
                SizedBox(height: 8.h),
                Row(
                  children: [
                    Icon(
                      Icons.error_outline_rounded,
                      color: AppColors.error,
                      size: 16.sp,
                    ),
                    SizedBox(width: 6.w),
                    Expanded(
                      child: Text(
                        S.of(context).pdfPickerUnsupportedWarning,
                        style: AppTextStyles.medium12(
                          context,
                        ).copyWith(color: AppColors.error),
                      ),
                    ),
                  ],
                ),
              ],
            ],
            SizedBox(height: 16.h),

            // Notes input text field
            Text(
              S.of(context).notesTitle,
              style: AppTextStyles.medium14(context).copyWith(
                color: AppColors.slateGrey,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              height: 132.h,
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 8.h,
              ),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: AppColors.offWhite,
                  width: 1.w,
                ),
              ),
              child: Column(
                children: [
                  Expanded(
                    child: TextField(
                      controller: notesController,
                      maxLines: null,
                      maxLength: 120,
                      style: AppTextStyles.regular12(
                        context,
                      ).copyWith(
                        color: AppColors.slateBlack,
                      ),
                      buildCounter: (
                        context, {
                        required currentLength,
                        required isFocused,
                        maxLength,
                      }) =>
                          null,
                      decoration: InputDecoration(
                        hintText: S.of(context).notesPlaceholder,
                        hintStyle: AppTextStyles.regular12(
                          context,
                        ).copyWith(
                          color: AppColors.darkBlack.withOpacity(0.5),
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "$charCount/120",
                      style: AppTextStyles.regular11(
                        context,
                      ).copyWith(
                        color: AppColors.darkBlack.withOpacity(0.5),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20.h),

            // Confirm submission button
            Opacity(
              opacity: (uploadedFileName == null || isFileError) ? 0.5 : 1.0,
              child: CustomButton(
                onPressed: (uploadedFileName == null || isFileError)
                    ? () {}
                    : onSubmit,
                text: S.of(context).confirmSubmissionButtonText,
                backgroundColor: const Color(0xFF34DEA7),
                borderRadius: 16.r,
                height: 48.h,
              ),
            ),
          ] else ...[
            // Completed/Submitted State details
            Container(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              decoration: const BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: AppColors.gray1,
                  ),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: AppColors.gray1,
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(
                      AppAssets.paper,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.of(context).downloadLabel,
                          style: AppTextStyles.medium12(
                            context,
                          ).copyWith(
                            color: const Color(0xFF1E293B),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          S.of(context).fileSizePDF,
                          style: AppTextStyles.regular11(
                            context,
                          ).copyWith(
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              padding: EdgeInsets.symmetric(vertical: 8.h),
              child: Row(
                children: [
                  Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: AppColors.gray1,
                      shape: BoxShape.circle,
                    ),
                    child: SvgPicture.asset(
                      AppAssets.paper,
                    ),
                  ),
                  SizedBox(width: 12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          S.of(context).downloadLabel,
                          style: AppTextStyles.medium12(
                            context,
                          ).copyWith(
                            color: const Color(0xFF1E293B),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          S.of(context).fileSizePDF,
                          style: AppTextStyles.regular11(
                            context,
                          ).copyWith(
                            color: const Color(0xFF94A3B8),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 200.h),

            // Read-only notes display
            Text(
              S.of(context).notesTitle,
              style: AppTextStyles.medium14(context).copyWith(
                color: AppColors.slateGrey,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            Container(
              width: double.infinity,
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: AppColors.gray1,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: AppColors.offWhite,
                  width: 1.w,
                ),
              ),
              child: Text(
                notesController.text.isNotEmpty
                    ? notesController.text
                    : S.of(context).manualSubmissionNotes,
                style: AppTextStyles.regular12(context).copyWith(
                  color: AppColors.darkBlack.withOpacity(0.8),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class DashedBorderPainter extends CustomPainter {
  final Color color;
  final double strokeWidth;
  final double gap;
  final double dashLength;
  final double borderRadius;

  DashedBorderPainter({
    required this.color,
    this.strokeWidth = 1.0,
    this.gap = 4.0,
    this.dashLength = 6.0,
    this.borderRadius = 12.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(0, 0, size.width, size.height),
          Radius.circular(borderRadius),
        ),
      );

    final dashedPath = Path();
    for (final pathMetric in path.computeMetrics()) {
      double distance = 0.0;
      bool draw = true;
      while (distance < pathMetric.length) {
        final length = draw ? dashLength : gap;
        if (draw) {
          dashedPath.addPath(
            pathMetric.extractPath(distance, distance + length),
            Offset.zero,
          );
        }
        distance += length;
        draw = !draw;
      }
    }
    canvas.drawPath(dashedPath, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
