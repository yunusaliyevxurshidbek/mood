import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:mood_tracker/data/models/insight_models/average_daily_mood_model.dart';

abstract class AverageDailyState extends Equatable {
  const AverageDailyState();

  @override
  List<Object?> get props => [];
}

class AverageDailyInitial extends AverageDailyState {}

class AverageDailyLoading extends AverageDailyState {}

class AverageDailyLoaded extends AverageDailyState {
  final List<AverageDailyMoodModel> moodList;

  const AverageDailyLoaded(this.moodList);

  @override
  List<Object?> get props => [moodList];
}

class AverageDailyError extends AverageDailyState {
  final String message;

  const AverageDailyError(this.message);

  @override
  List<Object?> get props => [message];
}
