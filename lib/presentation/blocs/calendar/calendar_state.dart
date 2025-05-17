import 'package:flutter/material.dart';
import '../../../data/models/insight_models/average_daily_mood_model.dart';

abstract class MoodDataState {}

class MoodDataInitial extends MoodDataState {}

class MoodDataLoading extends MoodDataState {}

class MoodDataLoaded extends MoodDataState {
  final List<AverageDailyMoodModel> moods;
  MoodDataLoaded(this.moods);
}

class MoodDataError extends MoodDataState {
  final String message;
  MoodDataError(this.message);
}
