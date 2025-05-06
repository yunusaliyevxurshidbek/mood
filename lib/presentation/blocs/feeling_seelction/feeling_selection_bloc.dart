import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'feeling_selection_event.dart';
import 'feeling_selection_state.dart';

class FeelingSelectionBloc extends Bloc<FeelingSelectionEvent, FeelingSelectionState> {
  FeelingSelectionBloc() : super(const FeelingSelectionState()) {
    on<MoodSelected>((event, emit) {
      emit(state.copyWith(selectedMood: event.moodText));
      LogService.i(state.selectedMood);
    });

    on<SaveMoodToFirestore>((event, emit) async {
      try {
        final user = FirebaseAuth.instance.currentUser;
        if (user == null) throw Exception("User not logged in!");

        final currentDate = DateTime.now();
        final currentDateString = DateFormat('yyyy-MM-dd').format(currentDate);

        final dailyActivityRef = FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .collection('daily_activity');

        await dailyActivityRef.doc(currentDateString).set({
          'mood': event.moodText,
          'date': currentDateString,
        }, SetOptions(merge: true));

        LogService.i("Mood saved successfully: ${event.moodText}");
      } catch (e) {
        LogService.e("Error saving mood to Firestore: $e");
        rethrow;
      }
    });

  }
}
