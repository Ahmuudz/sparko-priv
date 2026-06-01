import 'package:equatable/equatable.dart';

class SortPreferencesState extends Equatable {
  const SortPreferencesState({required this.items});

  final List<SortPreferenceItem> items;

  SortPreferencesState copyWith({List<SortPreferenceItem>? items}) {
    return SortPreferencesState(items: items ?? this.items);
  }

  @override
  List<Object?> get props => <Object?>[items];
}

class SortPreferenceItem extends Equatable {
  const SortPreferenceItem({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  List<Object?> get props => <Object?>[title, subtitle];
}
