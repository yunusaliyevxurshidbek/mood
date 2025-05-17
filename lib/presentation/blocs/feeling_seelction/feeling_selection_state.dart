import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

class FeelingSelectionState extends Equatable {
  final String selectedMood;

  const FeelingSelectionState({this.selectedMood = 'Okay'});

  FeelingSelectionState copyWith({String? selectedMood}) {
    return FeelingSelectionState(
      selectedMood: selectedMood ?? this.selectedMood,
    );
  }

  @override
  List<Object?> get props => [selectedMood];
}
