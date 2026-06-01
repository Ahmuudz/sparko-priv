import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:sparko/core/widgets/custom_app_bar.dart';
import 'package:sparko/core/widgets/custom_button.dart';
import 'package:sparko/core/widgets/custom_note_container.dart';
import 'package:sparko/core/widgets/numbered_selection_card.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/sort_preferences_cubit.dart';
import 'package:sparko/features/select_training_flow/presentation/cubit/sort_preferences_state.dart';

class SortPreferencesScreen extends StatelessWidget {
  const SortPreferencesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<SortPreferencesCubit>(
      create: (_) => SortPreferencesCubit(),
      child: Scaffold(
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
                  child:
                      BlocBuilder<SortPreferencesCubit, SortPreferencesState>(
                        builder:
                            (BuildContext context, SortPreferencesState state) {
                              return ReorderableListView.builder(
                                buildDefaultDragHandles: false,
                                padding: EdgeInsets.zero,
                                onReorder: context
                                    .read<SortPreferencesCubit>()
                                    .reorder,
                                itemCount: state.items.length,
                                itemBuilder: (BuildContext context, int index) {
                                  final SortPreferenceItem item =
                                      state.items[index];
                                  return Padding(
                                    key: ValueKey<String>(item.title),
                                    padding: EdgeInsets.only(bottom: 12.h),
                                    child: ReorderableDragStartListener(
                                      index: index,
                                      child: NumberedSelectionCard(
                                        title: item.title,
                                        subtitle: item.subtitle,
                                        index: index + 1,
                                        onTap: () {},
                                      ),
                                    ),
                                  );
                                },
                              );
                            },
                      ),
                ),
                SizedBox(height: 6.h),
                const CustomNoteContainer(
                  text:
                      'رتّب رغباتك حسب اولويته، ويعتمد القبول النهائي على قرار الجهة المستقبلة.',
                ),
                const Spacer(),
                Padding(
                  padding: EdgeInsets.only(bottom: 16.h),
                  child: CustomButton(
                    text: 'إرسال الرغبات',
                    onPressed: () {},
                    backgroundColor: const Color(0xFFFF5A00),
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
