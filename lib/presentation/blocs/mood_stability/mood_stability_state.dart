import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:mood_tracker/data/models/insight_models/average_daily_mood_model.dart';

abstract class MoodStabilityState extends Equatable {
  const MoodStabilityState();

  @override
  List<Object?> get props => [];
}

class MoodStabilityInitial extends MoodStabilityState {}

class MoodStabilityLoading extends MoodStabilityState {}

class MoodStabilityLoaded extends MoodStabilityState {
  final List<AverageDailyMoodModel> monthlyMoods;

  const MoodStabilityLoaded(this.monthlyMoods);

  @override
  List<Object?> get props => [monthlyMoods];
}

class MoodStabilityError extends MoodStabilityState {
  final String message;

  const MoodStabilityError(this.message);

  @override
  List<Object?> get props => [message];
}
