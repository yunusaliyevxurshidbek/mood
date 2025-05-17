import 'package:flutter/material.dart';
import '../../../data/models/insight_models/mood_count_data_model.dart';

abstract class MoodCountBlocState {}

class MoodCountInitial extends MoodCountBlocState {}

class MoodCountLoading extends MoodCountBlocState {}

class MoodCountLoaded extends MoodCountBlocState {
  final List<MoodCountData> moodList;

  MoodCountLoaded(this.moodList);
}

class MoodCountError extends MoodCountBlocState {
  final String message;

  MoodCountError(this.message);
}
