import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/generated/l10n.dart';
import 'tasks_screen.dart';
import '../widgets/success_overlay_popup.dart';
import '../widgets/task_attachments_card.dart';
import '../widgets/task_evaluation_card.dart';
import '../widgets/task_header_card.dart';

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
  const TaskDetailsScreen({super.key, required this.task});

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
    if (task.id == "2" ||
        task.title.contains("تصميم واجهة Mock") ||
        task.title.contains("Design mock interface")) {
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
        statusText: task.isCompleted
            ? S.of(context).taskStatusCompleted
            : S.of(context).taskStatusInProgress,
        statusColor: task.isCompleted ? AppColors.accent : AppColors.warning,
        statusBgColor: task.isCompleted
            ? const Color(0xFF34DEA7).withOpacity(0.08)
            : AppColors.warning.withOpacity(0.08),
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
      statusText: task.isCompleted
          ? S.of(context).taskStatusCompleted
          : S.of(context).taskStatusInProgress,
      statusColor: task.isCompleted ? AppColors.accent : AppColors.warning,
      statusBgColor: task.isCompleted
          ? const Color(0xFF34DEA7).withOpacity(0.08)
          : AppColors.warning.withOpacity(0.08),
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
                style: AppTextStyles.regular12(
                  context,
                ).copyWith(color: AppColors.gray4),
              ),
              SizedBox(height: 20.h),

              // Case 1: Unsupported File (Error Simulation)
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
                  S.of(context).simulatedCase1Subtitle,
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

              // Case 2: Supported File (Centered Success)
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
                  style: AppTextStyles.regular11(
                    context,
                  ).copyWith(color: AppColors.accent),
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
                  style: AppTextStyles.regular11(
                    context,
                  ).copyWith(color: AppColors.accent),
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
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                      vertical: 20.h,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Task Title & Category Card
                        TaskHeaderCard(
                          task: widget.task,
                          deadline: details.deadline,
                          statusColor: statusColor,
                          statusBg: statusBg,
                          statusText: statusText,
                        ),
                        SizedBox(height: 16.h),

                        // Attachments Card (Merged Task Submission details)
                        TaskAttachmentsCard(
                          isSubmitted: _isSubmitted,
                          uploadedFileName: _uploadedFileName,
                          isFileError: _isFileError,
                          notesController: _notesController,
                          charCount: _charCount,
                          onUploadTap: _showFilePickerDialog,
                          onClearUpload: _clearUploadedFile,
                          onSubmit: _onSubmit,
                        ),
                        SizedBox(height: 16.h),

                        // Performance Evaluation Card
                        TaskEvaluationCard(
                          isSubmitted: _isSubmitted,
                          taskId: widget.task.id,
                        ),
                        SizedBox(height: 24.h),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Success Popup Overlay
            SuccessOverlayPopup(show: _showSuccessOverlay),
          ],
        ),
      ),
    );
  }
}
