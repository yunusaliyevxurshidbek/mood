import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

import '../../../data/models/daily_activity_category_model.dart';

abstract class DailyActivityState extends Equatable {
  const DailyActivityState();

  @override
  List<Object?> get props => [];
}

class DailyActivityInitial extends DailyActivityState {}

class DailyActivityLoading extends DailyActivityState {}

class DailyActivityLoaded extends DailyActivityState {
  final List<EmojiCategoryModel> categories;
  final Map<String, bool> expandedStates;
  final Set<String> selectedEmojis;
  final DateTime? selectedDate;
  final bool isSaving;
  final bool? saveSuccess;
  final String? saveError;

  const DailyActivityLoaded({
    required this.categories,
    required this.expandedStates,
    required this.selectedEmojis,
    this.selectedDate,
    this.isSaving = false,
    this.saveSuccess,
    this.saveError,
  });

  DailyActivityLoaded copyWith({
    List<EmojiCategoryModel>? categories,
    Map<String, bool>? expandedStates,
    Set<String>? selectedEmojis,
    DateTime? selectedDate,
    bool? isSaving,
    bool? saveSuccess,
    String? saveError,
  }) {
    return DailyActivityLoaded(
      categories: categories ?? this.categories,
      expandedStates: expandedStates != null
          ? Map.from(expandedStates)
          : this.expandedStates,
      selectedEmojis: selectedEmojis != null
          ? Set.from(selectedEmojis)
          : this.selectedEmojis,
      selectedDate: selectedDate ?? this.selectedDate,
      isSaving: isSaving ?? this.isSaving,
      saveSuccess: saveSuccess ?? this.saveSuccess,
      saveError: saveError ?? this.saveError,
    );
  }

  @override
  List<Object?> get props => [
        categories,
        expandedStates,
        selectedEmojis,
        selectedDate,
        isSaving,
        saveSuccess,
        saveError,
      ];
}

class DailyActivityError extends DailyActivityState {
  final String error;
  const DailyActivityError({required this.error});
  @override
  List<Object?> get props => [error];
}
