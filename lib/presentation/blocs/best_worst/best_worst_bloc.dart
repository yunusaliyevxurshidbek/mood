import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/presentation/blocs/best_worst/best_worst_event.dart';
import 'package:mood_tracker/presentation/blocs/best_worst/best_worst_state.dart';
import '../../../data/models/insight_models/activity_count.dart';

class MoodFilterBloc extends Bloc<MoodFilterEvent, MoodFilterState> {
  MoodFilterBloc() : super(MoodFilterLoaded(goodActivities: [], badActivities: [])) {
    on<LoadMoodActivities>(_onLoadMoodActivities);
  }

  Future<void> _onLoadMoodActivities(
      LoadMoodActivities event,
      Emitter<MoodFilterState> emit,
      ) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        emit(MoodFilterError("User not legged in!"));
        return;
      }

      final querySnapshot = await FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .collection("daily_activity")
          .where('mood', isEqualTo: event.mood)
          .get();

      final allActivities = <ActivityCountModel>[];

      for (final dateDoc in querySnapshot.docs) {
        final data = dateDoc.data();
        if (data.containsKey('emojis') && data['emojis'] is List) {
          final emojisList = data['emojis'] as List<dynamic>;
          for (final emojiData in emojisList) {
            try {
              final activity = ActivityCountModel.fromMap(
                emojiData as Map<String, dynamic>,
              );
              allActivities.add(activity);
            } catch (e) {
              print("Error: $e");
            }
          }
        }
      }

      allActivities.sort((a, b) => a.date.compareTo(b.date));

      final currentState = state;
      if (currentState is MoodFilterLoaded) {
        if (event.mood == "Good") {
          LogService.i("Emitting new MoodFilterLoaded with ${allActivities.length} goodActivities");

          emit(MoodFilterLoaded(
            goodActivities: allActivities,
            badActivities: currentState.badActivities,
          ));
        } else if (event.mood == "Bad") {
          LogService.i(" Emitting new MoodFilterLoaded with ${allActivities.length} badActivities");

          emit(MoodFilterLoaded(
            goodActivities: currentState.goodActivities,
            badActivities: allActivities,
          ));
        }
      } else {
        if (event.mood == "Good") {
          emit(MoodFilterLoaded(
            goodActivities: allActivities,
            badActivities: [],
          ));
        } else {
          emit(MoodFilterLoaded(
            goodActivities: [],
            badActivities: allActivities,
          ));
        }
      }
    } catch (e) {
      emit(MoodFilterError("Error: ${e.toString()}"));
    }
  }
}
