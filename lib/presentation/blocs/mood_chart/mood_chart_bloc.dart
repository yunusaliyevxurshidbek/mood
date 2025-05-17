import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/data/models/insight_models/mood_chart_data_model.dart';
import 'package:mood_tracker/presentation/blocs/mood_chart/mood_chart_event.dart';
import 'package:mood_tracker/presentation/blocs/mood_chart/mood_chart_state.dart';

class MoodChartBloc extends Bloc<MoodChartEvent, MoodChartBlocState> {
  MoodChartBloc() : super(MoodChartInitial()) {
    on<LoadMoodData>(_onLoadMoodData);
  }

  Future<void> _onLoadMoodData(
    LoadMoodData event,
    Emitter<MoodChartBlocState> emit,
  ) async {
    emit(MoodChartLoading());

    try {
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final collection = FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .collection("daily_activity");

      DateTime startDate;
      DateTime endDate;

      switch (event.selectedTabIndex) {
        case 0: // weekly:
          final weekDay = event.selectedDate.weekday;
          startDate = event.selectedDate.subtract(Duration(days: weekDay - 1));
          endDate = event.selectedDate.add(Duration(days: 7 - weekDay));
          break;
        case 1: // monthly:
          startDate =
              DateTime(event.selectedDate.year, event.selectedDate.month, 1);
          endDate = DateTime(
              event.selectedDate.year, event.selectedDate.month + 1, 0);
          break;
        case 2: // yearly:
          startDate = DateTime(event.selectedDate.year, 1, 1);
          endDate = DateTime(event.selectedDate.year, 12, 31);
          break;
        case 3: // lifetime:
          startDate = DateTime(2000); //!:
          endDate = DateTime.now();
          break;
        default:
          startDate = event.selectedDate;
          endDate = event.selectedDate;
      }

      final startKey = DateFormat("yyyy-MM-dd").format(startDate);
      final endKey = DateFormat("yyyy-MM-dd").format(endDate);

      final snapshot = await collection
          .where(FieldPath.documentId, isGreaterThanOrEqualTo: startKey)
          .where(FieldPath.documentId, isLessThanOrEqualTo: endKey)
          .get();

      final moods = snapshot.docs
          .where((doc) => doc.data().containsKey("mood"))
          .map((doc) => MoodChartData.fromMap(doc.data(), doc.id))
          .toList();

      LogService.i('Mood list: ${moods.map((e) => e.toJson()).toList()}');

      emit(MoodChartLoaded(moods));
    } catch (e) {
      emit(MoodChartError(e.toString()));
    }
  }
}
