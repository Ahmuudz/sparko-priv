import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/constants/app_assets.dart';
import 'package:sparko/core/di/injection_container.dart';
import 'package:sparko/core/routes/app_routes.dart';
import 'package:sparko/core/widgets/app_dialog_helper.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_note_container.dart';
import 'package:sparko/core/widgets/numbered_selection_card.dart';
import 'package:sparko/features/select_training_flow/data/models/training_application_models.dart';
import 'package:sparko/features/select_training_flow/domain/usecases/training_application_usecases.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/sort_preferences_cubit.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/sort_preferences_state.dart';

class SortPreferencesScreen extends StatelessWidget {
  const SortPreferencesScreen({super.key, required this.args});

  final SortPreferencesArgs args;

  void _showSubmissionSuccessDialog(BuildContext context) {
    AppDialogHelper.showCustom(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black.withValues(alpha: 0.25),
      icon: Image.asset(
        AppAssets.sparkoBrand,
        width: 200.w,
        height: 131.h,
        fit: BoxFit.cover,
      ),
      message: 'تم ارسال رغباتك بنجاح،\nسيتم إشعارك بنتيجة الترشيح قريباً.',
      actions: [
        CustomButton(
          text: 'العودة إلى الرئيسية',
          backgroundColor: const Color(0xFFFF5500),
          borderRadius: 12.r,
          height: 48.h,
          onPressed: () {
            Navigator.of(context, rootNavigator: true).pop();
            Navigator.of(
              context,
            ).pushNamedAndRemoveUntil(AppRoutes.dashboard, (route) => false);
          },
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SortPreferencesCubit>(
      create: (_) => SortPreferencesCubit(
        args: args,
        submitTrainingApplicationUseCase:
            sl<SubmitTrainingApplicationUseCase>(),
      ),
      child: BlocConsumer<SortPreferencesCubit, SortPreferencesState>(
        listener: (context, state) {
          if (state.status == SortPreferencesStatus.success) {
            _showSubmissionSuccessDialog(context);
          }
          if (state.status == SortPreferencesStatus.error &&
              state.message != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
        builder: (context, state) {
          return Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            body: SafeArea(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                child: Column(
                  children: [
                    const CustomAppBar(
                      showLogo: false,
                      showBackButton: true,
                      rightArrow: true,
                      title: 'ترتيب الرغبات',
                    ),
                    SizedBox(height: 20.h),
                    Expanded(
                      child: ReorderableListView.builder(
                        buildDefaultDragHandles: false,
                        padding: EdgeInsets.zero,
                        onReorder: context.read<SortPreferencesCubit>().reorder,
                        itemCount: state.items.length,
                        itemBuilder: (context, index) {
                          final item = state.items[index];
                          return Padding(
                            key: ValueKey<String>(item.id),
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: ReorderableDragStartListener(
                              index: index,
                              child: NumberedSelectionCard(
                                title: item.branchName.isNotEmpty
                                    ? item.branchName
                                    : item.name,
                                subtitle: item.name,
                                index: index + 1,
                                onTap: () {},
                              ),
                            ),
                          );
                        },
                        footer: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            SizedBox(height: 12.h),
                            const CustomNoteContainer(
                              text:
                                  'رتب رغباتك حسب الاولوية، ويعتمد القبول النهائي علي قرار الجهة المستضيفة.',
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 16.h, top: 12.h),
                      child: CustomButton(
                        text: state.status == SortPreferencesStatus.submitting
                            ? 'جاري الإرسال...'
                            : 'إرسال الرغبات',
                        onPressed:
                            state.status == SortPreferencesStatus.submitting
                            ? () {}
                            : context.read<SortPreferencesCubit>().submit,
                        backgroundColor: const Color(0xFFFF5A00),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
