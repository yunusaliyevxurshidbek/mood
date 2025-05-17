import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mood_tracker/data/models/insight_models/activity_count.dart';
import 'package:mood_tracker/presentation/blocs/activity_count/activity_count_event.dart';
import 'package:mood_tracker/presentation/blocs/activity_count/activity_count_state.dart';

class ActivityCountBloc extends Bloc<ActivityCountEvent, ActivityCountState> {
  ActivityCountBloc() : super(ActivityCountInitial()) {
    on<LoadActivities>(_onLoadActivities);
  }

  Future<void> _onLoadActivities(
    LoadActivities event,
    Emitter<ActivityCountState> emit,
  ) async {
    emit(ActivityCountLoading());
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        emit(const ActivityCountError("User not logged in!"));
        return;
      }

      final collection = FirebaseFirestore.instance
          .collection("users")
          .doc(user.uid)
          .collection("daily_activity");

      final querySnapshot = await collection.get();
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
            } catch (e) {}
          }
        }
      }

      allActivities.sort((a, b) => a.date.compareTo(b.date));
      emit(ActivityCountLoaded(allActivities));
    } catch (e) {
      emit(ActivityCountError("Error: ${e.toString()}"));
    }
  }
}
