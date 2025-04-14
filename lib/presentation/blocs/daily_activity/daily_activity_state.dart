import 'package:equatable/equatable.dart';

import '../../../data/models/daily_activity_category_model.dart';

abstract class DailyActivityState extends Equatable {
  const DailyActivityState();

  @override
  List<Object> get props => [];
}

class DailyActivityInitial extends DailyActivityState {}

class DailyActivityLoading extends DailyActivityState {}

class DailyActivityLoaded extends DailyActivityState {
  final List<EmojiCategoryModel> categories;
  final Map<String, bool> expandedStates;
  final Set<String> selectedEmojis;

  final bool isSaving;
  final bool? saveSuccess;
  final String? saveError;

  const DailyActivityLoaded({
    required this.categories,
    required this.expandedStates,
    required this.selectedEmojis,

    this.isSaving = false,
    this.saveSuccess,
    this.saveError,
  });

  DailyActivityLoaded copyWith({
    List<EmojiCategoryModel>? categories,
    Map<String, bool>? expandedStates,
    Set<String>? selectedEmojis,
    bool? isSaving,
    bool? saveSuccess,
    String? saveError,
  }) {
    return DailyActivityLoaded(
      categories: categories ?? this.categories,
      expandedStates: Map<String, bool>.from(expandedStates ?? this.expandedStates),
      selectedEmojis: Set<String>.from(selectedEmojis ?? this.selectedEmojis),
      isSaving: isSaving ?? this.isSaving,
      saveSuccess: saveSuccess ?? this.saveSuccess,
      saveError: saveError ?? this.saveError,
    );
  }



  @override
  List<Object> get props => [
    categories,
    expandedStates.entries.toList(),
    selectedEmojis.toList(),
    isSaving,
    saveSuccess ?? false,
    saveError ?? '',
  ];


}

class DailyActivityError extends DailyActivityState {
  final String error;

  const DailyActivityError({required this.error});

  @override
  List<Object> get props => [error];
}