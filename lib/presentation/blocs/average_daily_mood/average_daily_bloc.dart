import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/data/models/insight_models/average_daily_mood_model.dart';
import 'package:mood_tracker/presentation/blocs/average_daily_mood/average_daily_event.dart';
import 'package:mood_tracker/presentation/blocs/average_daily_mood/average_daily_state.dart';

class AverageDailyBloc extends Bloc<AverageDailyEvent, AverageDailyState> {
  AverageDailyBloc() : super(AverageDailyInitial()) {
    on<LoadCurrentWeekMoodData>(_onLoadCurrentWeekMoodData);
  }

  Future<void> _onLoadCurrentWeekMoodData(
    LoadCurrentWeekMoodData event,
    Emitter<AverageDailyState> emit,
  ) async {
    emit(AverageDailyLoading());

    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final collection = FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .collection("daily_activity");

      final now = DateTime.now();
      final weekDay = now.weekday;

      final startDate = now.subtract(Duration(days: weekDay - 1));
      final endDate = now.add(Duration(days: 7 - weekDay));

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

      List<DateTime> weekDays = [];
      DateTime currentDay = startDate;
      for (int i = 0; i < 7; i++) {
        weekDays.add(currentDay);
        currentDay = currentDay.add(const Duration(days: 1));
      }

      final moodMap = {for (var mood in moods) mood.date: mood};

      List<AverageDailyMoodModel> weeklyMoods = [];
      for (DateTime day in weekDays) {
        String dateKey = DateFormat("yyyy-MM-dd").format(day);
        if (moodMap.containsKey(dateKey)) {
          weeklyMoods.add(moodMap[dateKey]!);
        } else {
          weeklyMoods.add(AverageDailyMoodModel(
            date: dateKey,
            mood: 'None',
          ));
        }
      }

      LogService.i(
          "Weekly moods: ${weeklyMoods.map((e) => e.toJson()).toList()}");
      emit(AverageDailyLoaded(weeklyMoods));
    } catch (e) {
      emit(AverageDailyError(e.toString()));
    }
  }
}
