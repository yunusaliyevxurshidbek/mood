import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/data/models/insight_models/average_daily_mood_model.dart';
import 'package:mood_tracker/presentation/blocs/mood_stability/mood_stability_event.dart';
import 'package:mood_tracker/presentation/blocs/mood_stability/mood_stability_state.dart';

class MoodStabilityBloc extends Bloc<MoodStabiltyEvent, MoodStabilityState> {
  MoodStabilityBloc() : super(MoodStabilityInitial()) {
    on<LoadCurrentMonthMoodData>(_onLoadCurrentMonthMoodData);
  }

  Future<void> _onLoadCurrentMonthMoodData(
    LoadCurrentMonthMoodData event,
    Emitter<MoodStabilityState> emit,
  ) async {
    emit(MoodStabilityLoading());

    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final collection = FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .collection("daily_activity");

      final now = DateTime.now();

      final startDate = DateTime(now.year, now.month, 1);
      final endDate = DateTime(now.year, now.month + 1, 1)
          .subtract(const Duration(days: 1));

      final startKey = DateFormat("yyyy-MM-dd").format(startDate);
      final endKey = DateFormat("yyyy-MM-dd").format(endDate);

      final snapshot = await collection
          .where(FieldPath.documentId, isGreaterThanOrEqualTo: startKey)
          .where(FieldPath.documentId, isLessThanOrEqualTo: endKey)
          .get();

      final moods = snapshot.docs
          .where((doc) => doc.data().containsKey("mood"))
          .map((doc) => AverageDailyMoodModel.fromMap(doc.data(), doc.id))
          .toList();

      List<DateTime> monthdays = [];
      for (int i = 0; i < endDate.day; i++) {
        monthdays.add(startDate.add(Duration(days: i)));
      }

      final moodMap = {for (var m in moods) m.date: m};

      List<AverageDailyMoodModel> monthlyMoods = monthdays.map((day) {
        final dateKey = DateFormat("yyyy-MM-dd").format(day);
        return moodMap[dateKey] ??
            AverageDailyMoodModel(
              date: dateKey,
              mood: "None",
            );
      }).toList();
      emit(MoodStabilityLoaded(monthlyMoods));
    } catch (e) {
      emit(MoodStabilityError(e.toString()));
    }
  }
}
