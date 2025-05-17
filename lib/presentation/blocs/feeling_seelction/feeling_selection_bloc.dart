import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import '../../../data/repositories/date_repository.dart';
import 'feeling_selection_event.dart';
import 'feeling_selection_state.dart';

class FeelingSelectionBloc
    extends Bloc<FeelingSelectionEvent, FeelingSelectionState> {
  final DateRepository dateRepository;

  FeelingSelectionBloc({required this.dateRepository})
      : super(const FeelingSelectionState()) {
    on<SaveMoodToFirestore>(_onSaveMoodToFirestore);
    on<MoodSelected>((event, emit) {
      emit(state.copyWith(selectedMood: event.moodText));
      LogService.i(state.selectedMood);
    });
  }

  Future<void> _onSaveMoodToFirestore(
    SaveMoodToFirestore event,
    Emitter<FeelingSelectionState> emit,
  ) async {
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception("User not logged in!");

      final dateString =
          DateFormat('yyyy-MM-dd').format(dateRepository.selectedDate);

      await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('daily_activity')
          .doc(dateString)
          .set({
        'mood': event.moodText,
        'date': dateString,
      }, SetOptions(merge: true));

      LogService.i("Mood saved for date: $dateString");
    } catch (e) {
      LogService.e("Error saving mood: $e");
      rethrow;
    }
  }
}
