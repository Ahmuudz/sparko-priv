import 'package:flutter_bloc/flutter_bloc.dart';

import 'sort_preferences_state.dart';

class SortPreferencesCubit extends Cubit<SortPreferencesState> {
  SortPreferencesCubit()
    : super(
        const SortPreferencesState(
          items: <SortPreferenceItem>[
            SortPreferenceItem(
              title: 'أرامكو السعودية',
              subtitle: 'تقنية المعلومات',
            ),
            SortPreferenceItem(
              title: 'شركة الاتصالات السعودية',
              subtitle: 'هندسة البرمجيات',
            ),
            SortPreferenceItem(
              title: 'وزارة الاتصالات وتقنية المعلومات',
              subtitle: 'التحول الرقمي',
            ),
          ],
        ),
      );

  void reorder(int oldIndex, int newIndex) {
    final List<SortPreferenceItem> updatedItems = List<SortPreferenceItem>.from(
      state.items,
    );

    if (newIndex > oldIndex) {
      newIndex -= 1;
    }

    final SortPreferenceItem item = updatedItems.removeAt(oldIndex);
    updatedItems.insert(newIndex, item);

    emit(state.copyWith(items: updatedItems));
  }
}
