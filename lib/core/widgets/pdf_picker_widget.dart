import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/widgets/svg_icon.dart';
import 'package:sparko/generated/l10n.dart';

/// Reusable and customizable PDF/File Picker container card.
/// Renders the upload container, selected file chips, dynamic styles (centered vs full row),
/// and error warnings based on state.
class PdfPickerWidget extends StatelessWidget {
  const PdfPickerWidget({
    super.key,
    required this.onTap,
    required this.onClear,
    this.uploadedFileName,
    this.isFileError = false,
  });

  final VoidCallback onTap;
  final VoidCallback onClear;
  final String? uploadedFileName;
  final bool isFileError;

  Widget _buildFileChip(BuildContext context) {
    final fileName = uploadedFileName!;

    // Case 1: Centered Error Layout (xlms.analysis_v1)
    if (isFileError) {
      return Container(
        width: double.infinity,
        height: 56.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.gray3, width: 1.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              fileName,
              style: AppTextStyles.semiBold14(context).copyWith(
                color: AppColors.slateBlack,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 8.w),
            SvgIcon(
              asset: AppAssets.closeCircle,
              width: 20.w,
              height: 20.h,
              color: AppColors.error,
            ),
          ],
        ),
      );
    }

    // Case 2: Centered Success Layout (pdf.analysis_v1) - Centered check, no clear button
    if (fileName == "pdf.analysis_v1") {
      return Container(
        width: double.infinity,
        height: 56.h,
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: AppColors.gray3, width: 1.w),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              fileName,
              style: AppTextStyles.semiBold14(context).copyWith(
                color: AppColors.slateBlack,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(width: 8.w),
            SvgIcon(
              asset: AppAssets.checkSelected,
              width: 20.w,
              height: 20.h,
              color: AppColors.successGreen,
            ),
          ],
        ),
      );
    }

    // Case 3: Row Success Layout (تقرير_التدريب_النهائي.pdf) - check on right, delete cross on left
    return Container(
      width: double.infinity,
      height: 56.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: AppColors.gray3, width: 1.w),
      ),
      child: Row(
        children: [
          // Green check circle on far right under RTL (rendered first)
          SvgIcon(
            asset: AppAssets.tickCircle,
            width: 20.w,
            height: 20.h,
            color: AppColors.successGreen,
          ),
          const Spacer(),
          // File Name (Centered)
          Text(
            fileName,
            style: AppTextStyles.semiBold14(context).copyWith(
              color: AppColors.slateBlack,
              fontWeight: FontWeight.w600,
            ),
          ),
          const Spacer(),
          // Grey delete cross on far left under RTL (rendered last)
          GestureDetector(
            onTap: onClear,
            child: Icon(Icons.close, color: AppColors.gray4, size: 20.sp),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(20.w),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(24.r),
          border: Border.all(
            color: AppColors.offWhite,
            width: 1.w,
          ),
        ),
        child: Column(
          children: [
            // Light yellow circular arrow icon container
            Container(
              width: 56.w,
              height: 56.h,
              decoration: const BoxDecoration(
                color: Color(0xFFFDFCE6), // Soft light yellow
                shape: BoxShape.circle,
              ),
              child: Center(
                child: SvgIcon(
                  asset: AppAssets.export,
                  width: 24.w,
                  height: 24.h,
                  color: const Color(0xFFD97706), // Dark gold icon color
                ),
              ),
            ),
             SizedBox(height: 16.h),
             Text(
               S.of(context).pdfPickerTitle,
               style: AppTextStyles.semiBold16(context).copyWith(
                 color: AppColors.slateBlack,
                 fontWeight: FontWeight.bold,
               ),
             ),
             SizedBox(height: 8.h),
             Text(
               S.of(context).pdfPickerSubtitle,
               style: AppTextStyles.regular12(context).copyWith(
                 color: AppColors.gray4,
               ),
             ),
 
             // Render selected file chip if uploaded
             if (uploadedFileName != null) ...[
               SizedBox(height: 20.h),
               _buildFileChip(context),
             ],
 
             // Render unsupported warning alert banner if file format has error
             if (isFileError) ...[
               SizedBox(height: 16.h),
               Row(
                 mainAxisAlignment: MainAxisAlignment.center,
                 children: [
                   // Orange text warning
                   Expanded(
                     child: Text(
                       S.of(context).pdfPickerUnsupportedWarning,
                       textAlign: TextAlign.start,
                       style: AppTextStyles.medium12(context).copyWith(
                         color: const Color(0xFFEA580C), // Orange text
                         fontWeight: FontWeight.w500,
                       ),
                     ),
                   ),
                   SizedBox(width: 8.w),
                   // Orange triangle warning icon
                   Icon(
                     Icons.warning_amber_rounded,
                     color: const Color(0xFFEA580C),
                     size: 20.sp,
                   ),
                 ],
               ),
             ],
          ],
        ),
      ),
    );
  }
}
