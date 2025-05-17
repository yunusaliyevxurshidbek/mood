import 'package:flutter/material.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mood_tracker/presentation/blocs/best_worst/best_worst_event.dart';
import 'package:mood_tracker/presentation/blocs/best_worst/best_worst_state.dart';
import '../../../data/models/insight_models/activity_count.dart';

class FilteredActivityCountBloc
    extends Bloc<FilteredActivityCountEvent, FilteredActivityCountState> {
  FilteredActivityCountBloc() : super(FilteredActivityCountInitial()) {
    on<LoadFilteredActivities>(_onLoadFilteredActivities);
  }

  Future<void> _onLoadFilteredActivities(
    LoadFilteredActivities event,
    Emitter<FilteredActivityCountState> emit,
  ) async {
    emit(FilteredActivityCountLoading());
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        emit(FilteredActivityCountError("User not logged in!"));
        return;
      }

      final collection = FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .collection("daily_activity");

      final querySnapshot = await collection.get();
      final badEmojis = <ActivityCountModel>[];
      final goodEmojis = <ActivityCountModel>[];

      for (final dateDoc in querySnapshot.docs) {
        final data = dateDoc.data();
        final mood = data['mood'] as String?;

        if (mood != 'Bad' && mood != 'Good') continue;

        if (data.containsKey('emojis') && data['emojis'] is List) {
          final emojisList = data['emojis'] as List<dynamic>;

          for (final emojiData in emojisList) {
            try {
              final activity = ActivityCountModel.fromMap(
                emojiData as Map<String, dynamic>,
              );

              if (mood == 'Bad') {
                badEmojis.add(activity);
              } else {
                goodEmojis.add(activity);
              }
            } catch (e) {
              // Invalid emoji format, skip
            }
          }
        }
      }

      badEmojis.sort((a, b) => a.date.compareTo(b.date));
      goodEmojis.sort((a, b) => a.date.compareTo(b.date));

      emit(FilteredActivityCountLoaded(badEmojis, goodEmojis));
    } catch (e) {
      emit(FilteredActivityCountError("Error: ${e.toString()}"));
    }
  }
}
