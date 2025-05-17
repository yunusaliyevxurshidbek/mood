import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

abstract class FeelingSelectionEvent extends Equatable {
  const FeelingSelectionEvent();

  @override
  List<Object?> get props => [];
}

class MoodSelected extends FeelingSelectionEvent {
  final String moodText;

  const MoodSelected(this.moodText);

  @override
  List<Object?> get props => [moodText];
}

class SaveMoodToFirestore extends FeelingSelectionEvent {
  final DateTime dateTime;
  final String moodText;

  const SaveMoodToFirestore(this.dateTime, this.moodText);

  @override
  List<Object?> get props => [dateTime, moodText];
}
