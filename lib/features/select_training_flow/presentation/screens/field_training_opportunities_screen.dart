import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_spacing.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/theme/app_colors.dart';
import 'package:sparko/core/theme/app_text_style.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/field_training_opportunities_cubit.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/field_training_opportunities_state.dart';

import '../widgets/field_training_opportunity_alert.dart';
import '../widgets/field_training_opportunity_card.dart';
import '../widgets/field_training_opportunity_search.dart';

class FieldTrainingOpportunitiesScreen extends StatefulWidget {
  const FieldTrainingOpportunitiesScreen({super.key, required this.args});

  final TrainingOpportunitiesArgs args;

  @override
  State<FieldTrainingOpportunitiesScreen> createState() =>
      _FieldTrainingOpportunitiesScreenState();
}

class _FieldTrainingOpportunitiesScreenState
    extends State<FieldTrainingOpportunitiesScreen> {
  late final FieldTrainingOpportunitiesCubit _cubit;
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _cubit = FieldTrainingOpportunitiesCubit(
      args: widget.args,
      getAvailableProgramsUseCase: sl<GetAvailableProgramsUseCase>(),
    );
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _cubit.close();
    _searchController.dispose();
    super.dispose();
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<FieldTrainingOpportunitiesCubit>.value(
      value: _cubit,
      child: BlocListener<FieldTrainingOpportunitiesCubit, FieldTrainingOpportunitiesState>(
        listener: (context, state) {
          if (state.message != null) {
            _showMessage(state.message!);
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.gray1,
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.xxl.sp),
                  child: const CustomAppBar(
                    showBackButton: true,
                    showLogo: false,
                    title: 'اختر فرص التدريب الميداني',
                    centerTitle: true,
                  ),
                ),
                Expanded(
                  child:
                      BlocBuilder<
                        FieldTrainingOpportunitiesCubit,
                        FieldTrainingOpportunitiesState
                      >(
                        builder: (context, state) {
                          return Column(
                            children: [
                              Expanded(
                                child: SingleChildScrollView(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: AppSpacing.xxl.sp,
                                  ),
                                  child: Center(
                                    child: SizedBox(
                                      width: 398.sp,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.stretch,
                                        children: [
                                          SizedBox(height: 16.sp),
                                          FieldTrainingOpportunitySearch(
                                            controller: _searchController,
                                            onChanged: _cubit.search,
                                          ),
                                          SizedBox(height: 16.sp),
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.end,
                                            children: [
                                              Text(
                                                'تم اختيار :',
                                                style:
                                                    AppTextStyles.medium16(
                                                      context,
                                                    ).copyWith(
                                                      color:
                                                          AppColors.darkBlack,
                                                    ),
                                              ),
                                              SizedBox(width: 4.sp),
                                              Text(
                                                '${state.programs.length < FieldTrainingOpportunitiesCubit.maxSelectedPrograms ? state.programs.length : FieldTrainingOpportunitiesCubit.maxSelectedPrograms} / ${state.selectedProgramIds.length}',
                                                style: AppTextStyles.semiBold16(
                                                  context,
                                                ).copyWith(
                                                  color: AppColors.primary,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ],
                                          ),
                                          SizedBox(height: 12.sp),
                                          if (state.status ==
                                              FieldTrainingOpportunitiesStatus
                                                  .loading)
                                            const Center(
                                              child:
                                                  CircularProgressIndicator(),
                                            )
                                          else if (state.programs.isEmpty)
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                vertical: 32.sp,
                                              ),
                                              child: Text(
                                                'لا توجد برامج متاحة حالياً.',
                                                textAlign: TextAlign.center,
                                                style: AppTextStyles.medium14(
                                                  context,
                                                ),
                                              ),
                                            )
                                          else
                                            Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.stretch,
                                              children: [
                                                for (final program
                                                    in state.programs) ...[
                                                  FieldTrainingOpportunityCard(
                                                    opportunity:
                                                        FieldTrainingOpportunity.fromProgram(
                                                          program,
                                                        ),
                                                    isSelected: state
                                                        .selectedProgramIds
                                                        .contains(program.id),
                                                    onTap: () => _cubit
                                                        .toggleSelection(
                                                          program.id,
                                                        ),
                                                  ),
                                                  SizedBox(height: 12.sp),
                                                ],
                                              ],
                                            ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: AppSpacing.xxl.sp,
                                  vertical: 16.sp,
                                ),
                                child: SizedBox(
                                  width: 398.sp,
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.stretch,
                                    children: [
                                      const FieldTrainingOpportunityAlert(),
                                      SizedBox(height: 16.sp),
                                      CustomButton(
                                        height: 48.sp,
                                        backgroundColor: AppColors.primary,
                                        borderRadius: 12.sp,
                                        onPressed:
                                            state.selectedProgramIds.isEmpty
                                            ? () {
                                                _showMessage(
                                                  'يرجى اختيار برنامج واحد على الأقل.',
                                                );
                                              }
                                            : () {
                                                Navigator.of(context).pushNamed(
                                                  AppRoutes.sortPreferences,
                                                  arguments:
                                                      SortPreferencesArgs(
                                                        draft: state.draft,
                                                        selectedPrograms: state
                                                            .selectedPrograms,
                                                      ),
                                                );
                                              },
                                        text: 'حفظ و متابعة',
                                        textStyle: AppTextStyles.semiBold16(
                                          context,
                                        ).copyWith(
                                          color: AppColors.white,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
