import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/constants/app_strings.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/entities/training_application_enums.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/cooperative_training_cubit.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/cooperative_training_state.dart';
import 'package:sparko/features/select_training_flow/presentation/models/training_program_selection.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/cooperative_training_duration_selector.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/cooperative_training_input_field.dart';
import 'package:sparko/features/select_training_flow/presentation/widgets/cooperative_training_upload_tile.dart';
import 'package:sparko/generated/l10n.dart';

class CooperativeTrainingScreen extends StatefulWidget {
  const CooperativeTrainingScreen({super.key, this.selection});

  final TrainingProgramSelection? selection;

  @override
  State<CooperativeTrainingScreen> createState() =>
      _CooperativeTrainingScreenState();
}

class _CooperativeTrainingScreenState extends State<CooperativeTrainingScreen> {
  late final CooperativeTrainingCubit _cubit;

  @override
  void initState() {
    super.initState();
    _cubit = CooperativeTrainingCubit(
      uploadDocumentUseCase: sl<UploadTrainingDocumentUseCase>(),
      validateDurationUseCase: sl<ValidateTrainingDurationUseCase>(),
      getAvailableProgramsUseCase: sl<GetAvailableProgramsUseCase>(),
    );
  }

  @override
  void dispose() {
    _cubit.close();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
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
                  textAlign: TextAlign.start,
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
                          textAlign: TextAlign.start,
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

  Future<void> _pickDocument(TrainingDocumentType documentType) async {
    await _cubit.pickDocument(documentType: documentType);
  }

  TrainingProgramType get _programType {
    return widget.selection?.programType ?? TrainingProgramType.cooperative;
  }

  Future<void> _continue() async {
    final validation = await _cubit.validateDuration(programType: _programType);
    if (!mounted || validation == null) return;

    if (validation.requiresAlternative) {
      final accepted = await _showDurationAlternativeDialog(validation);
      if (!mounted || accepted != true) return;
      final duration = _alternativeDuration(validation);
      final args = await _cubit.loadPrograms(
        programType: _programType,
        durationOverride: duration,
      );
      if (!mounted || args == null) return;
      Navigator.of(
        context,
      ).pushNamed(AppRoutes.fieldTrainingOpportunities, arguments: args);
      return;
    }

    final args = await _cubit.loadPrograms(programType: _programType);
    if (!mounted || args == null) return;
    Navigator.of(
      context,
    ).pushNamed(AppRoutes.fieldTrainingOpportunities, arguments: args);
  }

  Future<bool?> _showDurationAlternativeDialog(
    DurationValidationResult validation,
  ) {
    final duration = _alternativeDuration(validation);
    final label = _durationLabel(duration);
    return showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('مدة بديلة متاحة'),
          content: Text(
            'المدة المحددة غير متاحة حالياً. هل تريد المتابعة بمدة $label؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('إلغاء'),
            ),
            TextButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('موافقة'),
            ),
          ],
        );
      },
    );
  }

  String _durationLabel(ProgramDuration duration) {
    return AppStrings.cooperativeTrainingDurationOptions[ProgramDuration.values
        .indexOf(duration)];
  }

  ProgramDuration _alternativeDuration(DurationValidationResult validation) {
    return validation.suggestedDuration ??
        (validation.availableDurations.isNotEmpty
            ? validation.availableDurations.first
            : _cubit.state.selectedDuration);
  }

  @override
  Widget build(BuildContext context) {
    final String? title = widget.selection?.title;
    final String appBarTitle = title != null && title.isNotEmpty
        ? 'تفاصيل $title'
        : 'تفاصيل ${AppStrings.cooperativeTrainingTitle}';

    return BlocProvider<CooperativeTrainingCubit>.value(
      value: _cubit,
      child: BlocListener<CooperativeTrainingCubit, CooperativeTrainingState>(
        listener: (context, state) {
          if (state.status == CooperativeTrainingStatus.error &&
              state.message != null) {
            _showMessage(state.message!);
          }
        },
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
                            textAlign: TextAlign.start,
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

                          Text(
                            AppStrings.cooperativeTrainingDocumentsLabel,
                            textAlign: TextAlign.start,
                            style: AppTextStyles.semiBold13(
                              context,
                            ).copyWith(color: AppColors.darkBlack),
                          ),

                          SizedBox(height: AppSpacing.xs.sp),

                          CooperativeTrainingUploadTile(
                            title: AppStrings.cooperativeTrainingDocumentOne,
                            subtitle: state.uploadingDocumentType ==
                                    TrainingDocumentType.nationalId
                                ? 'جار الرفع...'
                                : state.failedDocumentType ==
                                        TrainingDocumentType.nationalId
                                    ? 'تعذر رفع الملف، يرجى المحاولة مرة أخرى.'
                                    : state.documents.containsKey(
                                            TrainingDocumentType.nationalId)
                                        ? 'تم الرفع بنجاح'
                                        : S.of(context).clickToUploadOrDrag,
                            isLoading: state.uploadingDocumentType ==
                                TrainingDocumentType.nationalId,
                            isSuccess: state.documents.containsKey(
                              TrainingDocumentType.nationalId,
                            ),
                            isError: state.failedDocumentType ==
                                TrainingDocumentType.nationalId,
                            onTap: () =>
                                _pickDocument(TrainingDocumentType.nationalId),
                            icon: 'assets/icons/export.svg',
                          ),

                          SizedBox(height: 12.sp),

                          CooperativeTrainingUploadTile(
                            title: AppStrings.cooperativeTrainingDocumentTwo,
                            subtitle: state.uploadingDocumentType ==
                                    TrainingDocumentType.recommendationLetter
                                ? 'جار الرفع...'
                                : state.failedDocumentType ==
                                        TrainingDocumentType.recommendationLetter
                                    ? 'تعذر رفع الملف، يرجى المحاولة مرة أخرى.'
                                    : state.documents.containsKey(
                                            TrainingDocumentType
                                                .recommendationLetter)
                                        ? 'تم الرفع بنجاح'
                                        : S.of(context).clickToUploadOrDrag,
                            isLoading: state.uploadingDocumentType ==
                                TrainingDocumentType.recommendationLetter,
                            isSuccess: state.documents.containsKey(
                              TrainingDocumentType.recommendationLetter,
                            ),
                            isError: state.failedDocumentType ==
                                TrainingDocumentType.recommendationLetter,
                            onTap: () => _pickDocument(
                              TrainingDocumentType.recommendationLetter,
                            ),
                            icon: 'assets/icons/export.svg',
                          ),

                          SizedBox(height: 12.sp),

                          CooperativeTrainingUploadTile(
                            title: AppStrings.cooperativeTrainingDocumentThree,
                            subtitle: state.uploadingDocumentType ==
                                    TrainingDocumentType.cv
                                ? 'جار الرفع...'
                                : state.failedDocumentType ==
                                        TrainingDocumentType.cv
                                    ? 'تعذر رفع الملف، يرجى المحاولة مرة أخرى.'
                                    : state.documents.containsKey(
                                            TrainingDocumentType.cv)
                                        ? 'تم الرفع بنجاح'
                                        : S.of(context).clickToUploadOrDrag,
                            isLoading: state.uploadingDocumentType ==
                                TrainingDocumentType.cv,
                            isSuccess: state.documents.containsKey(
                              TrainingDocumentType.cv,
                            ),
                            isError: state.failedDocumentType ==
                                TrainingDocumentType.cv,
                            onTap: () => _pickDocument(TrainingDocumentType.cv),
                            icon: 'assets/icons/export.svg',
                          ),

                          SizedBox(height: 185.sp),

                          CustomButton(
                            height: 48.sp,
                            backgroundColor: AppColors.primary,
                            onPressed:
                                state.status ==
                                        CooperativeTrainingStatus
                                            .uploadingDocument ||
                                    state.status ==
                                        CooperativeTrainingStatus
                                            .validatingDuration ||
                                    state.status ==
                                        CooperativeTrainingStatus
                                            .loadingPrograms
                                ? () {}
                                : _continue,
                            text:
                                state.status ==
                                    CooperativeTrainingStatus.uploadingDocument
                                ? 'جاري رفع الملف...'
                                : state.status ==
                                          CooperativeTrainingStatus
                                              .validatingDuration ||
                                      state.status ==
                                          CooperativeTrainingStatus
                                              .loadingPrograms
                                ? AppStrings.loading
                                : AppStrings.buttonSaveAndContinue,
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
