import 'package:flutter/material.dart';
import '../../../data/models/insight_models/activity_count.dart';

abstract class FilteredActivityCountState {}

class FilteredActivityCountInitial extends FilteredActivityCountState {}

class FilteredActivityCountLoading extends FilteredActivityCountState {}

class FilteredActivityCountLoaded extends FilteredActivityCountState {
  final List<ActivityCountModel> badEmojis;
  final List<ActivityCountModel> goodEmojis;

  FilteredActivityCountLoaded(this.badEmojis, this.goodEmojis);
}

class FilteredActivityCountError extends FilteredActivityCountState {
  final String message;
  FilteredActivityCountError(this.message);
}
