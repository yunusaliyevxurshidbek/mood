import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mood_tracker/presentation/blocs/streaks_count/streak_count_event.dart';
import 'package:mood_tracker/presentation/blocs/streaks_count/streak_count_state.dart';

class StreakCountBloc extends Bloc<StreakCountEvent, StreakCountState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  StreakCountBloc() : super(StreakCountInitial()) {
    on<LoadLifeTimeDaysEvent>(_onLoadLifeTimeDaysEvent);
  }

  Future<void> _onLoadLifeTimeDaysEvent(
      LoadLifeTimeDaysEvent event, Emitter<StreakCountState> emit) async {
    emit(StreakCountLoading());

    try {
      final user = _auth.currentUser;

      if (user == null) {
        emit(StreakCountError());
        return;
      }

      final userDoc = await _firestore.collection("users").doc(user.uid).get();

      if (!userDoc.exists || !userDoc.data()!.containsKey("createdAt")) {
        emit(StreakCountError());
        return;
      }
      final createdAtString = userDoc["createdAt"] as String;
      final createdAt = DateTime.parse(createdAtString);
      final now = DateTime.now();
      final lifetimeDays = now.difference(createdAt).inDays + 1;

      final dailyCol = _firestore
          .collection("users")
          .doc(user.uid)
          .collection("daily_activity");
      final snapshot = await dailyCol.get();

      final positiveDocs = snapshot.docs.where((doc) {
        final mood = doc.data()["mood"] as String?;
        return mood == "Good" || mood == "Great";
      }).toList();

      positiveDocs.sort((a, b) => a.id.compareTo(b.id));

      int maxStreak = 0;
      int tempStreak = 0;
      DateTime? prevDate;
      for (var doc in positiveDocs) {
        final date = DateTime.parse(doc.id);
        if (prevDate != null && date.difference(prevDate).inDays == 1) {
          tempStreak += 1;
        } else {
          tempStreak = 1;
        }
        if (tempStreak > maxStreak) {
          maxStreak = tempStreak;
        }
        prevDate = date;
      }

      final positiveDates =
          positiveDocs.map((d) => DateTime.parse(d.id)).toSet();

      int currentStreak = 0;
      DateTime checkDate = DateTime(now.year, now.month, now.day);
      while (positiveDates.contains(checkDate)) {
        currentStreak += 1;
        checkDate = checkDate.subtract(const Duration(days: 1));
      }

      emit(
        StreakCountLoaded(
          lifetimeDays.toString(),
          maxStreak,
          currentStreak,
        ),
      );
    } catch (e) {
      emit(StreakCountError());
    }
  }
}
