import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/app_snackbar.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/tasks/data/models/timeline_models.dart';
import 'package:sparko/features/tasks/presentation/cubit/task_details_cubit.dart';
import 'package:sparko/features/tasks/presentation/cubit/task_details_state.dart';
import 'package:sparko/generated/l10n.dart';
import 'tasks_screen.dart';
import '../widgets/success_overlay_popup.dart';
import '../widgets/task_attachments_card.dart';
import '../widgets/task_evaluation_card.dart';
import '../widgets/task_header_card.dart';

class TaskDetailsScreen extends StatefulWidget {
  const TaskDetailsScreen({super.key, required this.task});

  final TaskItem task;

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  final TextEditingController _notesController = TextEditingController();

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  void _syncNotes(String notes) {
    if (_notesController.text == notes) {
      return;
    }
    _notesController.text = notes;
    _notesController.selection = TextSelection.collapsed(offset: notes.length);
  }

  String _format24To12Hour(String time24, BuildContext context) {
    try {
      final parts = time24.split(':');
      if (parts.length >= 2) {
        final hour = int.parse(parts[0]);
        final minute = int.parse(parts[1]);
        final isRtl = Directionality.of(context) == TextDirection.rtl;
        final isAm = hour < 12;
        final hour12 = hour == 0 ? 12 : (hour > 12 ? hour - 12 : hour);
        final minuteStr = minute.toString().padLeft(2, '0');
        final hourStr = hour12.toString().padLeft(2, '0');
        return isAm
            ? (isRtl ? '$hourStr:$minuteStr ص' : '$hourStr:$minuteStr AM')
            : (isRtl ? '$hourStr:$minuteStr م' : '$hourStr:$minuteStr PM');
      }
    } catch (_) {}
    return time24;
  }

  TaskItem _displayTask(TaskDetailsResponse? details) {
    if (details == null) {
      return widget.task;
    }
    return TaskItem(
      id: details.taskId.isNotEmpty ? details.taskId : widget.task.id,
      title: details.title.isNotEmpty ? details.title : widget.task.title,
      time: widget.task.time,
      category: widget.task.category,
      isCompleted: details.isSubmitted,
    );
  }

  String _deadline(TaskDetailsResponse? details, BuildContext context) {
    final deliveryTime = details?.deliveryTime ?? '';
    if (deliveryTime.isNotEmpty) {
      return _format24To12Hour(deliveryTime, context);
    }
    return widget.task.time;
  }

  Color _statusColor(String status) {
    switch (status.toLowerCase()) {
      case 'completed':
        return AppColors.accent;
      case 'late':
        return AppColors.error;
      default:
        return AppColors.warning;
    }
  }

  Color _statusBackground(String status) {
    return _statusColor(status).withOpacity(0.08);
  }

  String _statusText(String status, BuildContext context) {
    switch (status.toLowerCase()) {
      case 'completed':
        return S.of(context).taskStatusCompleted;
      case 'late':
        return S.of(context).statusLate;
      default:
        return S.of(context).taskStatusInProgress;
    }
  }

  String? _selectedFilesLabel(TaskDetailsState state) {
    if (state.selectedFiles.isEmpty) {
      return null;
    }
    if (state.selectedFiles.length == 1) {
      return state.selectedFiles.first.name;
    }
    return state.selectedFiles.map((file) => file.name).join(', ');
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskDetailsCubit, TaskDetailsState>(
      listenWhen: (previous, current) =>
          previous.status != current.status ||
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
          AppSnackBar.show(
            context,
            state.errorMessage!,
            type: AppSnackBarType.error,
          );
        }
        if (state.status == TaskDetailsStatus.submitted) {
          Future.delayed(const Duration(seconds: 1), () {
            if (context.mounted) {
              Navigator.of(context).pop();
            }
          });
        }
      },
      child: BlocBuilder<TaskDetailsCubit, TaskDetailsState>(
        builder: (context, state) {
          _syncNotes(state.notes);
          final details = state.details;
          final displayTask = _displayTask(details);
          final status =
              details?.status ??
              (widget.task.isCompleted ? 'Completed' : 'Pending');
          final isSubmitted = details?.isSubmitted ?? widget.task.isCompleted;
          final isLoading =
              state.status == TaskDetailsStatus.loading ||
              state.status == TaskDetailsStatus.initial;
          final isSubmitting = state.status == TaskDetailsStatus.submitting;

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
                        child: isLoading
                            ? const Center(child: CircularProgressIndicator())
                            : state.status == TaskDetailsStatus.error
                            ? _TaskDetailsErrorView(
                                message:
                                    state.errorMessage ??
                                    'تعذر تحميل تفاصيل المهمة.',
                                onRetry: () =>
                                    context.read<TaskDetailsCubit>().load(),
                              )
                            : SingleChildScrollView(
                                physics: const BouncingScrollPhysics(),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 20.h,
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: [
                                    TaskHeaderCard(
                                      task: displayTask,
                                      deadline: _deadline(details, context),
                                      statusColor: _statusColor(status),
                                      statusBg: _statusBackground(status),
                                      statusText: _statusText(status, context),
                                    ),
                                    SizedBox(height: 16.h),
                                    TaskAttachmentsCard(
                                      isSubmitted: isSubmitted,
                                      uploadedFileName: _selectedFilesLabel(
                                        state,
                                      ),
                                      isFileError: false,
                                      notesController: _notesController,
                                      charCount: state.notes.length,
                                      onUploadTap: () => context
                                          .read<TaskDetailsCubit>()
                                          .pickFiles(),
                                      onClearUpload: () => context
                                          .read<TaskDetailsCubit>()
                                          .clearSelectedFiles(),
                                      onSubmit: () => context
                                          .read<TaskDetailsCubit>()
                                          .submit(),
                                      onNotesChanged: (notes) => context
                                          .read<TaskDetailsCubit>()
                                          .updateNotes(notes),
                                      attachments:
                                          details?.attachments ??
                                          const <TaskAttachment>[],
                                      isSubmitting: isSubmitting,
                                    ),
                                    SizedBox(height: 16.h),
                                    TaskEvaluationCard(
                                      isSubmitted: isSubmitted,
                                      taskId: displayTask.id,
                                      evaluation: details?.taskEvaluation,
                                    ),
                                    SizedBox(height: 24.h),
                                  ],
                                ),
                              ),
                      ),
                    ],
                  ),
                  SuccessOverlayPopup(
                    show: state.status == TaskDetailsStatus.submitted,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _TaskDetailsErrorView extends StatelessWidget {
  const _TaskDetailsErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.medium14(
                context,
              ).copyWith(color: AppColors.gray4),
            ),
            SizedBox(height: 12.h),
            CustomButton(
              onPressed: onRetry,
              text: 'إعادة المحاولة',
              height: 40.h,
              borderRadius: 10.r,
              backgroundColor: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
