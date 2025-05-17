import 'package:flutter/material.dart';
import '../../../data/models/insight_models/mood_chart_data_model.dart';

abstract class MoodChartBlocState {}

class MoodChartInitial extends MoodChartBlocState {}

class MoodChartLoading extends MoodChartBlocState {}

class MoodChartLoaded extends MoodChartBlocState {
  final List<MoodChartData> moodList;

  MoodChartLoaded(this.moodList);
}

class MoodChartError extends MoodChartBlocState {
  final String message;

  MoodChartError(this.message);
}
