import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:mood_tracker/data/models/insight_models/activity_count.dart';

abstract class ActivityCountState extends Equatable {
  const ActivityCountState();

  @override
  List<Object?> get props => [];
}

class ActivityCountInitial extends ActivityCountState {}

class ActivityCountLoading extends ActivityCountState {}

class ActivityCountLoaded extends ActivityCountState {
  final List<ActivityCountModel> activities;

  const ActivityCountLoaded(this.activities);

  @override
  List<Object?> get props => [activities];
}

class ActivityCountError extends ActivityCountState {
  final String message;

  const ActivityCountError(this.message);

  @override
  List<Object?> get props => [message];
}
