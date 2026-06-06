import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/app_dialog_helper.dart';
import 'package:sparko/core/widgets/pdf_picker_widget.dart';
import 'package:sparko/features/tasks/presentation/pages/tasks_screen.dart';
import 'package:sparko/features/tasks/presentation/widgets/task_notes_input_widget.dart';

class TaskSubmissionScreen extends StatefulWidget {
  const TaskSubmissionScreen({super.key, required this.task});

  final TaskItem task;

  @override
  State<TaskSubmissionScreen> createState() => _TaskSubmissionScreenState();
}

class _TaskSubmissionScreenState extends State<TaskSubmissionScreen> {
  String? _uploadedFileName;
  bool _isFileError = false;

  final TextEditingController _notesController = TextEditingController();
  int _charCount = 0;

  @override
  void initState() {
    super.initState();
    _notesController.addListener(_onNotesChanged);
  }

  @override
  void dispose() {
    _notesController.removeListener(_onNotesChanged);
    _notesController.dispose();
    super.dispose();
  }

  void _onNotesChanged() {
    setState(() {
      _charCount = _notesController.text.length;
    });
  }

  /// Opens a modern interactive bottom sheet simulating a premium file browser selection.
  /// Allows the user to select between three cases to test all Figma layouts.
  void _showFilePickerDialog() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      backgroundColor: AppColors.white,
      builder: (BuildContext context) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Modal Handle Bar
                Center(
                  child: Container(
                    width: 48.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: AppColors.gray3,
                      borderRadius: BorderRadius.circular(2.r),
                    ),
                  ),
                ),
                SizedBox(height: 20.h),
                Text(
                  "رفع ملف المهمة",
                  textAlign: TextAlign.right,
                  style: AppTextStyles.semiBold18(context).copyWith(
                    color: AppColors.slateBlack,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  "يرجى اختيار ملف للمحاكاة وتجربة الحالات المطلوبة:",
                  style: AppTextStyles.regular12(
                    context,
                  ).copyWith(color: AppColors.gray4),
                ),
                SizedBox(height: 20.h),

                // Case 1: Unsupported File (Error Simulation - xlms.analysis_v1)
                ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 4.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    side: BorderSide(color: AppColors.gray3, width: 1.w),
                  ),
                  leading: Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: AppColors.error.withOpacity(0.08),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.insert_drive_file_outlined,
                      color: AppColors.error,
                      size: 24.sp,
                    ),
                  ),
                  title: Text(
                    "xlms.analysis_v1",
                    style: AppTextStyles.semiBold14(context).copyWith(
                      color: AppColors.slateBlack,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "محاكاة صيغة ملف غير مدعوم مع تنبيه خطأ برتقالي",
                    style: AppTextStyles.regular11(
                      context,
                    ).copyWith(color: AppColors.error),
                  ),
                  onTap: () {
                    setState(() {
                      _uploadedFileName = "xlms.analysis_v1";
                      _isFileError = true;
                    });
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 12.h),

                // Case 2: Supported File (Centered Success - pdf.analysis_v1)
                ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 4.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    side: BorderSide(color: AppColors.gray3, width: 1.w),
                  ),
                  leading: Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: AppColors.successGreen.withOpacity(0.08),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check_circle_outline_rounded,
                      color: AppColors.successGreen,
                      size: 24.sp,
                    ),
                  ),
                  title: Text(
                    "pdf.analysis_v1",
                    style: AppTextStyles.semiBold14(context).copyWith(
                      color: AppColors.slateBlack,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "محاكاة تصميم ممركز بدون زر حذف (حالة نجاح)",
                    style: AppTextStyles.regular11(
                      context,
                    ).copyWith(color: AppColors.successGreen),
                  ),
                  onTap: () {
                    setState(() {
                      _uploadedFileName = "pdf.analysis_v1";
                      _isFileError = false;
                    });
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 12.h),

                // Case 3: Supported PDF File (Full Row with Delete - تقرير_التدريب_النهائي.pdf)
                ListTile(
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: 12.w,
                    vertical: 4.h,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                    side: BorderSide(color: AppColors.gray3, width: 1.w),
                  ),
                  leading: Container(
                    padding: EdgeInsets.all(10.w),
                    decoration: BoxDecoration(
                      color: AppColors.successGreen.withOpacity(0.08),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.picture_as_pdf_outlined,
                      color: AppColors.successGreen,
                      size: 24.sp,
                    ),
                  ),
                  title: Text(
                    "تقرير_التدريب_النهائي.pdf",
                    style: AppTextStyles.semiBold14(context).copyWith(
                      color: AppColors.slateBlack,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    "محاكاة تصميم كامل مع زر حذف على اليسار وعلامة صح على اليمين",
                    style: AppTextStyles.regular11(
                      context,
                    ).copyWith(color: AppColors.successGreen),
                  ),
                  onTap: () {
                    setState(() {
                      _uploadedFileName = "تقرير_التدريب_النهائي.pdf";
                      _isFileError = false;
                    });
                    Navigator.pop(context);
                  },
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        );
      },
    );
  }

  void _clearUploadedFile() {
    setState(() {
      _uploadedFileName = null;
      _isFileError = false;
    });
  }

  void _onSubmit() {
    if (_uploadedFileName == null) {
      AppSnackBar.show(
        context,
        "برجاء اختيار ملف تسليم المهمة أولاً للرفع.",
        type: AppSnackBarType.error,
      );
      return;
    }

    if (_isFileError) {
      AppSnackBar.show(
        context,
        "لا يمكن تسليم المهمة! يرجى تصحيح الخطأ ورفع صيغة مدعومة.",
        type: AppSnackBarType.error,
      );
      return;
    }

    // Success Case - Trigger Premium Dialog Helper
    AppDialogHelper.showSuccessDialog(
      context: context,
      message: "تم التسليم بنجاح",
      onDismiss: () {
        // Automatically pop back to the dashboard/tasks list screen
        Navigator.of(context).pop(); // Back to Task Details
        Navigator.of(context).pop(); // Back to Daily Tasks List
        AppSnackBar.show(
          context,
          "تم إرسال تسليم المهمة للمشرف بنجاح.",
          type: AppSnackBarType.success,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: SafeArea(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // App Bar (RTL aligned, right back button)
                CustomAppBar(
                  showBackButton: true,
                  rightArrow: false, // Placed on right under RTL
                  showLogo: false,
                  title: "تسليم المهمة",
                  centerTitle: true,
                  onBack: () => Navigator.of(context).pop(),
                ),
                SizedBox(height: 24.h),

                PdfPickerWidget(
                  onTap: _showFilePickerDialog,
                  onClear: _clearUploadedFile,
                  uploadedFileName: _uploadedFileName,
                  isFileError: _isFileError,
                ),

                SizedBox(height: 24.h),

                // Reusable modular Notes Input Widget
                TaskNotesInputWidget(
                  controller: _notesController,
                  charCount: _charCount,
                ),

                Spacer(),
                // Submit Button
                CustomButton(
                  onPressed: _onSubmit,
                  text: "تأكيد التسليم",
                  backgroundColor: AppColors.primary,
                  borderRadius: 16.r,
                  height: 56.h,
                ),
                SizedBox(height: 16.h),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
