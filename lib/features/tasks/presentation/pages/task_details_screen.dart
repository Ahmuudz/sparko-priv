import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_note_container.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/generated/l10n.dart';
import 'tasks_screen.dart';

class TaskDetails {
  const TaskDetails({
    required this.goal,
    required this.steps,
    required this.deliverable,
    required this.deadline,
    required this.statusText,
    required this.statusColor,
    required this.statusBgColor,
  });

  final String goal;
  final List<String> steps;
  final String deliverable;
  final String deadline;
  final String statusText;
  final Color statusColor;
  final Color statusBgColor;
}

class TaskDetailsScreen extends StatefulWidget {
  const TaskDetailsScreen({
    super.key,
    required this.task,
  });

  final TaskItem task;

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  String? _uploadedFileName;
  bool _isFileError = false;
  bool _isSubmitted = false;
  bool _showSuccessOverlay = false;

  final TextEditingController _notesController = TextEditingController();
  int _charCount = 0;

  @override
  void initState() {
    super.initState();
    _isSubmitted = widget.task.isCompleted;
    _notesController.addListener(_onNotesChanged);
    
    // If already completed, simulate the uploaded file name
    if (_isSubmitted) {
      _uploadedFileName = "pdf.analysis_v1";
    }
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

  static TaskDetails getDetailsFor(TaskItem task, BuildContext context) {
    if (task.id == "2" || task.title.contains("تصميم واجهة Mock") || task.title.contains("Design mock interface")) {
      return TaskDetails(
        goal: S.of(context).task2DetailsGoal,
        steps: [
          S.of(context).task2DetailsStep1,
          S.of(context).task2DetailsStep2,
          S.of(context).task2DetailsStep3,
          S.of(context).task2DetailsStep4,
          S.of(context).task2DetailsStep5,
        ],
        deliverable: S.of(context).task2DetailsDeliverable,
        deadline: task.time,
        statusText: task.isCompleted ? S.of(context).taskStatusCompleted : S.of(context).taskStatusInProgress,
        statusColor: task.isCompleted ? AppColors.accent : AppColors.warning,
        statusBgColor: task.isCompleted ? const Color(0xFF34DEA7).withOpacity(0.08) : AppColors.warning.withOpacity(0.08),
      );
    }
    
    return TaskDetails(
      goal: S.of(context).defaultTaskGoal,
      steps: [
        S.of(context).defaultTaskStep1,
        S.of(context).defaultTaskStep2,
        S.of(context).defaultTaskStep3,
        S.of(context).defaultTaskStep4,
        S.of(context).defaultTaskStep5,
      ],
      deliverable: S.of(context).defaultTaskDeliverable,
      deadline: task.time,
      statusText: task.isCompleted ? S.of(context).taskStatusCompleted : S.of(context).taskStatusInProgress,
      statusColor: task.isCompleted ? AppColors.accent : AppColors.warning,
      statusBgColor: task.isCompleted ? const Color(0xFF34DEA7).withOpacity(0.08) : AppColors.warning.withOpacity(0.08),
    );
  }

  /// Opens bottom sheet simulation to select uploaded file type.
  void _showFilePickerDialog() {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28.r)),
      ),
      backgroundColor: AppColors.white,
      builder: (BuildContext context) {
        return Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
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
                S.of(context).uploadTaskFileTitle,
                textAlign: TextAlign.start,
                style: AppTextStyles.semiBold18(context).copyWith(
                  color: AppColors.slateBlack,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                S.of(context).simulatedFilePickerSubtitle,
                style: AppTextStyles.regular12(context).copyWith(color: AppColors.gray4),
              ),
              SizedBox(height: 20.h),

              // Case 1: Unsupported File (Error Simulation)
              ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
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
                  S.of(context).simulatedCase1Subtitle,
                  style: AppTextStyles.regular11(context).copyWith(color: AppColors.error),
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

              // Case 2: Supported File (Centered Success)
              ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  side: BorderSide(color: AppColors.gray3, width: 1.w),
                ),
                leading: Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.check_circle_outline_rounded,
                    color: AppColors.accent,
                    size: 24,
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
                  S.of(context).simulatedCase2Subtitle,
                  style: AppTextStyles.regular11(context).copyWith(color: AppColors.accent),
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

              // Case 3: Supported PDF File (Full Row with Delete)
              ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.r),
                  side: BorderSide(color: AppColors.gray3, width: 1.w),
                ),
                leading: Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: AppColors.accent.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.picture_as_pdf_outlined,
                    color: AppColors.accent,
                    size: 24,
                  ),
                ),
                title: Text(
                  S.of(context).simulatedCase3FileName,
                  style: AppTextStyles.semiBold14(context).copyWith(
                    color: AppColors.slateBlack,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: Text(
                  S.of(context).simulatedCase3Subtitle,
                  style: AppTextStyles.regular11(context).copyWith(color: AppColors.accent),
                ),
                onTap: () {
                  setState(() {
                    _uploadedFileName = S.of(context).simulatedCase3FileName;
                    _isFileError = false;
                  });
                  Navigator.pop(context);
                },
              ),
              SizedBox(height: 16.h),
            ],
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
        S.of(context).pleaseSelectFileFirst,
        type: AppSnackBarType.error,
      );
      return;
    }

    if (_isFileError) {
      AppSnackBar.show(
        context,
        S.of(context).cannotSubmitFileError,
        type: AppSnackBarType.error,
      );
      return;
    }

    // Trigger Success Overlay Simulation
    setState(() {
      _showSuccessOverlay = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _showSuccessOverlay = false;
          _isSubmitted = true;
        });
        AppSnackBar.show(
          context,
          S.of(context).submissionSentToSupervisor,
          type: AppSnackBarType.success,
        );
      }
    });
  }

  String _getTaskRatingLabel(String taskId) {
    if (taskId == '2' || taskId == '5') return S.of(context).ratingGood;
    if (taskId == '4') return S.of(context).ratingNeedsImprovement;
    return S.of(context).ratingExcellent;
  }

  int _getTaskRatingStars(String taskId) {
    if (taskId == '2' || taskId == '5') return 2;
    if (taskId == '4') return 1;
    return 3;
  }

  Widget _buildEvaluationTile(String label, int starCount, bool isSelected) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: isSelected
            ? const Color(0xFF34DEA7).withOpacity(0.08)
            : AppColors.white,
        borderRadius: BorderRadius.circular(12.r),
        border: Border.all(
          color: isSelected
              ? const Color(0xFF34DEA7).withOpacity(0.4)
              : const Color(0xFFE2E8F0),
          width: 1.w,
        ),
      ),
      child: Row(
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: List.generate(
                  starCount,
                  (index) => Icon(
                    Icons.star_rounded,
                    color: isSelected ? const Color(0xFFFCD34D) : const Color(0xFFA8B0BA),
                    size: 20.sp,
                  ),
                ),
              ),
              SizedBox(width: 8.w),
              Text(
                label,
                style: AppTextStyles.medium14(context).copyWith(
                  color: isSelected ? AppColors.darkBlack : AppColors.darkBlack.withOpacity(0.5),
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            width: 18.w,
            height: 18.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isSelected ? const Color(0xFF34DEA7) : Colors.transparent,
              border: Border.all(
                color: isSelected ? const Color(0xFF34DEA7) : const Color(0xFFCAD5E2),
                width: 1.8.w,
              ),
            ),
            child: isSelected
                ? Center(
                    child: Icon(
                      Icons.check,
                      color: AppColors.white,
                      size: 11.sp,
                    ),
                  )
                : null,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final details = getDetailsFor(widget.task, context);

    // Determine task status badge values based on state
    final Color statusColor;
    final Color statusBg;
    final String statusText;

    if (_isSubmitted) {
      statusColor = AppColors.accent;
      statusBg = const Color(0xFF34DEA7).withOpacity(0.08);
      statusText = S.of(context).taskStatusCompleted;
    } else if (_isFileError) {
      statusColor = AppColors.error;
      statusBg = AppColors.error.withOpacity(0.08);
      statusText = S.of(context).statusLate;
    } else {
      statusColor = AppColors.warning;
      statusBg = AppColors.warning.withOpacity(0.08);
      statusText = S.of(context).taskStatusInProgress;
    }

    return Scaffold(
      backgroundColor: AppColors.gray1,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                const SizedBox(height: 12),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: CustomAppBar(
                    showBackButton: true,
                    rightArrow: false,
                    showLogo: false,
                    title: S.of(context).taskDetailsTitle,
                    centerTitle: true,
                    onBack: () => Navigator.of(context).pop(),
                  ),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Task Title & Category Card
                        Container(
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      widget.task.title,
                                      style: AppTextStyles.semiBold16(context).copyWith(
                                        color: AppColors.slateBlack,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  SizedBox(width: 12.w),
                                  Container(
                                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.08),
                                      borderRadius: BorderRadius.circular(100.r),
                                    ),
                                    child: Text(
                                      widget.task.category,
                                      style: AppTextStyles.semiBold12(context).copyWith(
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                "المهمة (${widget.task.id})",
                                style: AppTextStyles.medium12(context).copyWith(
                                  color: AppColors.darkBlack.withOpacity(0.5),
                                ),
                              ),
                              SizedBox(height: 16.h),

                              // Status and Deadline Blue Box Row
                              Container(
                                padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFEFF6FF),
                                  borderRadius: BorderRadius.circular(16.r),
                                  border: Border.all(
                                    color: const Color(0xFFBFDBFE),
                                    width: 0.6.w,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Status info
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          S.of(context).taskStatus,
                                          style: AppTextStyles.regular12(context).copyWith(
                                            color: AppColors.secondary.withOpacity(0.8),
                                          ),
                                        ),
                                        SizedBox(height: 4.h),
                                        Container(
                                          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                                          decoration: BoxDecoration(
                                            color: statusBg,
                                            borderRadius: BorderRadius.circular(100.r),
                                          ),
                                          child: Text(
                                            statusText,
                                            style: AppTextStyles.semiBold12(context).copyWith(
                                              color: statusColor,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),

                                    // Deadline info
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          S.of(context).taskDeadline,
                                          style: AppTextStyles.regular12(context).copyWith(
                                            color: AppColors.secondary.withOpacity(0.8),
                                          ),
                                        ),
                                        SizedBox(height: 4.h),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              details.deadline,
                                              style: AppTextStyles.semiBold13(context).copyWith(
                                                color: AppColors.secondary,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            SizedBox(width: 4.w),
                                            Icon(
                                              Icons.access_time_rounded,
                                              color: AppColors.secondary,
                                              size: 14.sp,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Goal, steps and deliverables shown for reference
                        Container(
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                S.of(context).taskGoal,
                                style: AppTextStyles.medium12(context).copyWith(
                                  color: AppColors.gray4,
                                ),
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                details.goal,
                                style: AppTextStyles.semiBold14(context).copyWith(
                                  color: AppColors.slateBlack,
                                  fontWeight: FontWeight.w600,
                                  height: 1.6,
                                ),
                              ),
                              const Divider(height: 24, color: AppColors.gray2),
                              Text(
                                S.of(context).taskSteps,
                                style: AppTextStyles.medium12(context).copyWith(
                                  color: AppColors.gray4,
                                ),
                              ),
                              SizedBox(height: 12.h),
                              ...details.steps.map((step) => Padding(
                                padding: EdgeInsets.only(bottom: 10.h),
                                child: Text(
                                  step,
                                  style: AppTextStyles.medium14(context).copyWith(
                                    color: AppColors.slateGrey,
                                    height: 1.6,
                                  ),
                                ),
                              )),
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Attachments Card (Merged Task Submission details)
                        Container(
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

                              if (!_isSubmitted) ...[
                                // Active In-Progress Submission
                                GestureDetector(
                                  onTap: _showFilePickerDialog,
                                  child: CustomPaint(
                                    painter: DashedBorderPainter(
                                      color: AppColors.gray3,
                                      borderRadius: 12.r,
                                      dashLength: 6.w,
                                      gap: 4.w,
                                    ),
                                    child: Container(
                                      padding: EdgeInsets.symmetric(vertical: 24.h),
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
                                            style: AppTextStyles.semiBold14(context).copyWith(
                                              color: AppColors.slateBlack,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          SizedBox(height: 4.h),
                                          Text(
                                            S.of(context).pdfPickerSubtitle,
                                            style: AppTextStyles.regular12(context).copyWith(
                                              color: AppColors.darkBlack.withOpacity(0.5),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                if (_uploadedFileName != null) ...[
                                  SizedBox(height: 12.h),
                                  Container(
                                    height: 52.h,
                                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14.r),
                                      border: Border.all(color: AppColors.offWhite, width: 1.w),
                                    ),
                                    child: Row(
                                      children: [
                                        Icon(
                                          _isFileError ? Icons.cancel_rounded : Icons.check_circle_rounded,
                                          color: _isFileError ? AppColors.error : AppColors.accent,
                                          size: 20.sp,
                                        ),
                                        SizedBox(width: 8.w),
                                        Expanded(
                                          child: Text(
                                            _uploadedFileName!,
                                            style: AppTextStyles.medium14(context).copyWith(
                                              color: AppColors.slateBlack,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                        IconButton(
                                          onPressed: _clearUploadedFile,
                                          icon: Icon(
                                            Icons.delete_outline_rounded,
                                            color: AppColors.error,
                                            size: 20.sp,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  if (_isFileError) ...[
                                    SizedBox(height: 8.h),
                                    Row(
                                      children: [
                                        Icon(Icons.error_outline_rounded, color: AppColors.error, size: 16.sp),
                                        SizedBox(width: 6.w),
                                        Expanded(
                                          child: Text(
                                            S.of(context).pdfPickerUnsupportedWarning,
                                            style: AppTextStyles.medium12(context).copyWith(
                                              color: AppColors.error,
                                            ),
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
                                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(16.r),
                                    border: Border.all(color: AppColors.offWhite, width: 1.w),
                                  ),
                                  child: Column(
                                    children: [
                                      Expanded(
                                        child: TextField(
                                          controller: _notesController,
                                          maxLines: null,
                                          maxLength: 120,
                                          style: AppTextStyles.regular12(context).copyWith(
                                            color: AppColors.slateBlack,
                                          ),
                                          buildCounter: (context, {required currentLength, required isFocused, maxLength}) => null,
                                          decoration: InputDecoration(
                                            hintText: S.of(context).notesPlaceholder,
                                            hintStyle: AppTextStyles.regular12(context).copyWith(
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
                                          "$_charCount/120",
                                          style: AppTextStyles.regular11(context).copyWith(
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
                                  opacity: (_uploadedFileName == null || _isFileError) ? 0.5 : 1.0,
                                  child: CustomButton(
                                    onPressed: (_uploadedFileName == null || _isFileError) ? () {} : _onSubmit,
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
                                    border: Border(bottom: BorderSide(color: AppColors.gray1)),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.all(10.w),
                                        decoration: BoxDecoration(
                                          color: AppColors.accent.withOpacity(0.08),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.insert_drive_file_outlined,
                                          color: AppColors.accent,
                                          size: 20,
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              S.of(context).downloadLabel,
                                              style: AppTextStyles.medium12(context).copyWith(
                                                color: const Color(0xFF1E293B),
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              S.of(context).fileSizePDF,
                                              style: AppTextStyles.regular11(context).copyWith(
                                                color: const Color(0xFF94A3B8),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          AppSnackBar.show(
                                            context,
                                            "جاري تحميل الملف...",
                                            type: AppSnackBarType.success,
                                          );
                                        },
                                        icon: const Icon(Icons.download_rounded, color: Color(0xFF94A3B8)),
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
                                          color: AppColors.accent.withOpacity(0.08),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.insert_drive_file_outlined,
                                          color: AppColors.accent,
                                          size: 20,
                                        ),
                                      ),
                                      SizedBox(width: 12.w),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              S.of(context).downloadLabel,
                                              style: AppTextStyles.medium12(context).copyWith(
                                                color: const Color(0xFF1E293B),
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              S.of(context).fileSizePDF,
                                              style: AppTextStyles.regular11(context).copyWith(
                                                color: const Color(0xFF94A3B8),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () {
                                          AppSnackBar.show(
                                            context,
                                            "جاري تحميل الملف...",
                                            type: AppSnackBarType.success,
                                          );
                                        },
                                        icon: const Icon(Icons.download_rounded, color: Color(0xFF94A3B8)),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 16.h),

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
                                    border: Border.all(color: AppColors.offWhite, width: 1.w),
                                  ),
                                  child: Text(
                                    _notesController.text.isNotEmpty
                                        ? _notesController.text
                                        : S.of(context).manualSubmissionNotes,
                                    style: AppTextStyles.regular12(context).copyWith(
                                      color: AppColors.darkBlack.withOpacity(0.8),
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                        SizedBox(height: 16.h),

                        // Performance Evaluation Card
                        Container(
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
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Text(
                                      S.of(context).performanceEvaluationTitle,
                                      style: AppTextStyles.medium12(context).copyWith(
                                        color: AppColors.darkBlack.withOpacity(0.5),
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  if (!_isSubmitted) ...[
                                    Container(
                                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                                      decoration: BoxDecoration(
                                        color: AppColors.secondary.withOpacity(0.08),
                                        borderRadius: BorderRadius.circular(8.r),
                                      ),
                                      child: Text(
                                        S.of(context).notEvaluatedYet,
                                        style: AppTextStyles.regular12(context).copyWith(
                                          color: AppColors.secondary,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              SizedBox(height: 16.h),

                              // Show choices
                              Column(
                                children: [
                                  _buildEvaluationTile(
                                    S.of(context).ratingExcellent,
                                    3,
                                    _isSubmitted && _getTaskRatingLabel(widget.task.id) == S.of(context).ratingExcellent,
                                  ),
                                  SizedBox(height: 8.h),
                                  _buildEvaluationTile(
                                    S.of(context).ratingGood,
                                    2,
                                    _isSubmitted && _getTaskRatingLabel(widget.task.id) == S.of(context).ratingGood,
                                  ),
                                  SizedBox(height: 8.h),
                                  _buildEvaluationTile(
                                    S.of(context).ratingNeedsImprovement,
                                    1,
                                    _isSubmitted && _getTaskRatingLabel(widget.task.id) == S.of(context).ratingNeedsImprovement,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Success Popup Overlay
            if (_showSuccessOverlay)
              Container(
                color: Colors.black.withOpacity(0.4),
                child: Center(
                  child: Container(
                    width: 320.w,
                    padding: EdgeInsets.all(24.w),
                    decoration: BoxDecoration(
                      color: AppColors.white,
                      borderRadius: BorderRadius.circular(32.r),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          AppAssets.sparkoBrand,
                          width: 200.w,
                          height: 166.h,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          S.of(context).submittedSuccessfully,
                          style: AppTextStyles.semiBold20(context).copyWith(
                            color: AppColors.darkBlack,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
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
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(borderRadius),
      ));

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

