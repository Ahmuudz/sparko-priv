import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/cooperative_training_cubit.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/cooperative_training_state.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/cooperative_training_duration_selector.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/cooperative_training_input_field.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/cooperative_training_upload_tile.dart';

class CooperativeTrainingScreen extends StatefulWidget {
  const CooperativeTrainingScreen({super.key, this.title});

  final String? title;

  @override
  State<CooperativeTrainingScreen> createState() =>
      _CooperativeTrainingScreenState();
}

class _CooperativeTrainingScreenState extends State<CooperativeTrainingScreen> {
  late final CooperativeTrainingCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = CooperativeTrainingCubit();
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  String _selectedStartDateLabel(CooperativeTrainingState state) {
    final DateTime? selectedDate = state.selectedStartDate;

    if (selectedDate == null) {
      return AppStrings.cooperativeTrainingStartDateHint;
    }

    final String day = selectedDate.day.toString().padLeft(2, '0');
    final String month = selectedDate.month.toString().padLeft(2, '0');

    return '$day/$month/${selectedDate.year}';
  }

  void _showPlaceholderMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  Future<void> _pickStartDate() async {
    final DateTime now = DateTime.now();
    final CooperativeTrainingState currentState = _cubit.state;

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: currentState.selectedStartDate ?? now,
      firstDate: DateTime(now.year - 1),
      lastDate: DateTime(now.year + 5),
    );

    if (pickedDate == null) return;

    _cubit.selectStartDate(pickedDate);
  }

  Future<void> _pickSpecialization() async {
    final String? selectedValue = await _openChoiceSheet(
      title: AppStrings.cooperativeTrainingSpecializationLabel,
      options: CooperativeTrainingCubit.specializationOptions,
      selectedValue: _cubit.state.selectedSpecialization,
    );

    if (selectedValue == null) return;

    _cubit.selectSpecialization(selectedValue);
  }

  Future<void> _pickScope() async {
    final String? selectedValue = await _openChoiceSheet(
      title: AppStrings.cooperativeTrainingScopeLabel,
      options: CooperativeTrainingCubit.scopeOptions,
      selectedValue: _cubit.state.selectedScope,
    );

    if (selectedValue == null) return;

    _cubit.selectScope(selectedValue);
  }

  Future<String?> _openChoiceSheet({
    required String title,
    required List<String> options,
    String? selectedValue,
  }) {
    return showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.xxl.sp),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.right,
                  style: AppTextStyles.semiBold18(
                    context,
                  ).copyWith(color: AppColors.darkBlack),
                ),
                SizedBox(height: AppSpacing.lg.sp),
                ...options.map(
                  (option) => Padding(
                    padding: EdgeInsets.only(bottom: AppSpacing.sm.sp),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(16.r),
                      onTap: () => Navigator.of(context).pop(option),
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg.sp,
                          vertical: AppSpacing.md.sp,
                        ),
                        decoration: BoxDecoration(
                          color: option == selectedValue
                              ? AppColors.primary.withOpacity(0.08)
                              : AppColors.white,
                          borderRadius: BorderRadius.circular(16.r),
                          border: Border.all(
                            color: option == selectedValue
                                ? AppColors.primary
                                : AppColors.gray3,
                          ),
                        ),
                        child: Text(
                          option,
                          textAlign: TextAlign.right,
                          style: AppTextStyles.medium14(
                            context,
                          ).copyWith(color: AppColors.darkBlack),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _pickDocument(int index) async {
    await _cubit.pickDocument(index: index);
  }

  @override
  Widget build(BuildContext context) {
    final String appBarTitle = widget.title != null && widget.title!.isNotEmpty
        ? 'تفاصيل ${widget.title}'
        : 'تفاصيل ${AppStrings.cooperativeTrainingTitle}';

    return BlocProvider<CooperativeTrainingCubit>.value(
      value: _cubit,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: AppColors.gray1,
          body: SafeArea(
            child:
                BlocBuilder<CooperativeTrainingCubit, CooperativeTrainingState>(
                  builder: (context, state) {
                    return SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg.sp,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          SizedBox(height: 8.sp),

                          CustomAppBar(
                            showBackButton: true,
                            rightArrow: false,
                            showLogo: false,
                            title: appBarTitle,
                          ),

                          SizedBox(height: 28.sp),

                          CooperativeTrainingInputField(
                            label: AppStrings
                                .cooperativeTrainingSpecializationLabel,
                            hint: AppStrings
                                .cooperativeTrainingSpecializationHint,
                            value: state.selectedSpecialization,
                            onTap: _pickSpecialization,
                            icon: Icons.arrow_drop_down_sharp,
                          ),

                          SizedBox(height: 16.sp),

                          CooperativeTrainingInputField(
                            label: AppStrings.cooperativeTrainingScopeLabel,
                            hint: AppStrings.cooperativeTrainingScopeHint,
                            value: state.selectedScope,
                            onTap: _pickScope,
                            icon: Icons.arrow_drop_down_sharp,
                          ),

                          SizedBox(height: 16.sp),

                          Text(
                            AppStrings.cooperativeTrainingDurationLabel,
                            textAlign: TextAlign.right,
                            style: AppTextStyles.semiBold13(
                              context,
                            ).copyWith(color: AppColors.darkBlack),
                          ),

                          SizedBox(height: AppSpacing.xs.sp),

                          CooperativeTrainingDurationSelector(
                            options:
                                AppStrings.cooperativeTrainingDurationOptions,
                            selectedIndex: state.selectedDurationIndex,
                            onChanged: _cubit.selectDuration,
                          ),

                          SizedBox(height: 16.sp),

                          CooperativeTrainingInputField(
                            label: AppStrings.cooperativeTrainingStartDateLabel,
                            hint: AppStrings.cooperativeTrainingStartDateHint,
                            value: state.selectedStartDate == null
                                ? null
                                : _selectedStartDateLabel(state),
                            icon: Icons.calendar_month_outlined,
                            onTap: _pickStartDate,
                          ),

                          SizedBox(height: 16.sp),

                          Text(
                            AppStrings.cooperativeTrainingDocumentsLabel,
                            textAlign: TextAlign.right,
                            style: AppTextStyles.semiBold13(
                              context,
                            ).copyWith(color: AppColors.darkBlack),
                          ),

                          SizedBox(height: AppSpacing.xs.sp),

                          CooperativeTrainingUploadTile(
                            title: AppStrings.cooperativeTrainingDocumentOne,
                            subtitle:
                                state.documentOneName ?? 'اضغط للرفع أو السحب',
                            onTap: () => _pickDocument(1),
                            icon: 'assets/icons/export.svg',
                          ),

                          SizedBox(height: 12.sp),

                          CooperativeTrainingUploadTile(
                            title: AppStrings.cooperativeTrainingDocumentTwo,
                            subtitle:
                                state.documentTwoName ?? 'اضغط للرفع أو السحب',
                            onTap: () => _pickDocument(2),
                            icon: 'assets/icons/export.svg',
                          ),

                          SizedBox(height: 12.sp),

                          CooperativeTrainingUploadTile(
                            title: AppStrings.cooperativeTrainingDocumentThree,
                            subtitle:
                                state.documentThreeName ??
                                'اضغط للرفع أو السحب',
                            onTap: () => _pickDocument(3),
                            icon: 'assets/icons/export.svg',
                          ),

                          SizedBox(height: 100.sp),

                          CustomButton(
                            height: 48.sp,
                            backgroundColor: AppColors.primary,
                            onPressed: () {
                              _showPlaceholderMessage('تم حفظ البيانات');
                              Navigator.of(context).pushNamed('/field-training-opportunities');
                            },
                            text: AppStrings.buttonSaveAndContinue,
                            textStyle: AppTextStyles.semiBold16(
                              context,
                            ).copyWith(color: AppColors.white),
                          ),
                        ],
                      ),
                    );
                  },
                ),
          ),
        ),
      ),
    );
  }
}
