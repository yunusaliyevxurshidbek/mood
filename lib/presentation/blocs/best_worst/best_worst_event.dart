abstract class MoodFilterEvent {}

class LoadMoodActivities extends MoodFilterEvent {
  final String mood;
  LoadMoodActivities(this.mood);
}