import '../../../data/models/insight_models/activity_count.dart';

abstract class MoodFilterState {}

class MoodFilterInitial extends MoodFilterState {}

class MoodFilterLoading extends MoodFilterState {}

class MoodFilterLoaded extends MoodFilterState {
  final List<ActivityCountModel> goodActivities;
  final List<ActivityCountModel> badActivities;

  MoodFilterLoaded({
    required this.goodActivities,
    required this.badActivities,
  });
}

class MoodFilterError extends MoodFilterState {
  final String message;
  MoodFilterError(this.message);
}
