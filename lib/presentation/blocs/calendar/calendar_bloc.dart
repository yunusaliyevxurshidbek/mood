import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../../data/models/insight_models/average_daily_mood_model.dart';
import 'calendar_event.dart';
import 'calendar_state.dart';

class CalendarBloc extends Bloc<MoodDataEvent, MoodDataState> {
  CalendarBloc() : super(MoodDataInitial()) {
    on<LoadCurrentMonthMoodData>(_onLoadCurrentMonthMoodData);
    on<LoadCurrentYearMoodData>(_onLoadCurrentYearMoodData);
  }

  Future<void> _onLoadCurrentMonthMoodData(
    LoadCurrentMonthMoodData event,
    Emitter<MoodDataState> emit,
  ) async {
    await _processMoodData(
      emit,
      isYearly: false,
      fromDate: DateTime(event.date.year, event.date.month, 1),
      toDate: DateTime(event.date.year, event.date.month + 1, 0),
    );
  }

  Future<void> _onLoadCurrentYearMoodData(
    LoadCurrentYearMoodData event,
    Emitter<MoodDataState> emit,
  ) async {
    await _processMoodData(emit, isYearly: true, year: event.year);
  }

  Future<void> _processMoodData(Emitter<MoodDataState> emit,
      {required bool isYearly,
      DateTime? fromDate,
      DateTime? toDate,
      int? year}) async {
    emit(MoodDataLoading());

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception("User not logged in");

      final now = DateTime.now();
      late DateTime startDate, endDate;

      if (isYearly) {
        final y = year ?? now.year;

        startDate = DateTime(y, 1, 1);
        endDate = DateTime(y + 1, 1, 0);
      } else {
        startDate = fromDate ?? DateTime(now.year, now.month, 1);
        endDate = toDate ?? DateTime(now.year, now.month + 1, 0);
      }

      final dateFormat = DateFormat('yyyy-MM-dd');
      final startKey = dateFormat.format(startDate);
      final endKey = dateFormat.format(endDate);

      final snapshot = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('daily_activity')
          .where(FieldPath.documentId, isGreaterThanOrEqualTo: startKey)
          .where(FieldPath.documentId, isLessThanOrEqualTo: endKey)
          .get();

      final moods = snapshot.docs
          .where((doc) => doc.data().containsKey('mood'))
          .map((doc) => AverageDailyMoodModel(
                date: doc.id,
                mood: doc.data()['mood'] ?? 'None',
              ))
          .toList();

      final allDays = _generateDays(startDate, endDate);
      final moodMap = {for (var m in moods) m.date: m};

      final result = allDays.map((day) {
        final dateKey = dateFormat.format(day);
        return moodMap[dateKey] ??
            AverageDailyMoodModel(date: dateKey, mood: "None");
      }).toList();

      result.forEach((mood) => print('${mood.date}: ${mood.mood}'));

      emit(MoodDataLoaded(result));
    } catch (e) {
      emit(MoodDataError(e.toString()));
    }
  }

  List<DateTime> _generateDays(DateTime startDate, DateTime endDate) {
    final days = <DateTime>[];
    DateTime current = startDate;
    while (current.isBefore(endDate) || current.isAtSameMomentAs(endDate)) {
      days.add(current);
      current = current.add(const Duration(days: 1));
    }
    return days;
  }
}
