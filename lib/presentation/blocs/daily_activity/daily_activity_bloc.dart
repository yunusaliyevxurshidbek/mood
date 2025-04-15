import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/data/repositories/daily_activity_emojis.dart';
import '../../../data/models/daily_activity_category_model.dart';
import 'daily_activity_event.dart';
import 'daily_activity_state.dart';


class DailyActivityBloc extends Bloc<DailyActivityEvent, DailyActivityState> {
  DailyActivityBloc() : super(DailyActivityInitial()) {
    on<LoadCategories>(_onLoadCategories);
    on<ToggleCategoryExpansion>(_onToggleCategoryExpansion);
    on<ToggleEmojiSelection>(_onToggleEmojiSelection);
    on<SaveSelectedEmojis>(_onSaveSelectedEmojis);

  }

  final Map<String, bool> _expandedStates = {};
  final Set<String> _selectedEmojis = {};

  Future<void> _onLoadCategories(
      LoadCategories event,
      Emitter<DailyActivityState> emit,
      ) async {
    emit(DailyActivityLoading());
    try {
      final categories = await getAllEmojis();
      emit(DailyActivityLoaded(
        categories: categories,
        expandedStates: _expandedStates,
        selectedEmojis: _selectedEmojis,
      ));
    } catch (e) {
      emit(DailyActivityError(error: e.toString()));
    }
  }

  void _onToggleCategoryExpansion(
      ToggleCategoryExpansion event,
      Emitter<DailyActivityState> emit,
      ) {
    if (state is DailyActivityLoaded) {
      final currentState = state as DailyActivityLoaded;
      final currentMap = Map<String, bool>.from(currentState.expandedStates);

      final currentValue = currentMap[event.categoryName] ?? true;
      currentMap[event.categoryName] = !currentValue;

      emit(currentState.copyWith(expandedStates: currentMap));
    }
  }



  void _onToggleEmojiSelection(
      ToggleEmojiSelection event,
      Emitter<DailyActivityState> emit,
      ) {
    if (state is DailyActivityLoaded) {
      final currentState = state as DailyActivityLoaded;
      final newSelectedEmojis = Set<String>.from(currentState.selectedEmojis);

      final key = "${event.categoryName}-${event.emojiText}";
      if (newSelectedEmojis.contains(key)) {
        newSelectedEmojis.remove(key);
      } else {
        newSelectedEmojis.add(key);
      }

      emit(currentState.copyWith(
        selectedEmojis: newSelectedEmojis,
      ));
    }
  }


  Future<void> _onSaveSelectedEmojis(
      SaveSelectedEmojis event,
      Emitter<DailyActivityState> emit,
      ) async {
    if (state is DailyActivityLoaded) {
      final currentState = state as DailyActivityLoaded;
      emit(currentState.copyWith(isSaving: true));

      try {
        await _saveToFirebase(
            currentState.selectedEmojis,
            currentState.categories
        );
        emit(currentState.copyWith(
          isSaving: false,
          saveSuccess: true,
        ));
      } catch (e) {
        emit(currentState.copyWith(
          isSaving: false,
          saveError: e.toString(),
        ));
      }
    }
  }

  Future<void> _saveToFirebase(
      Set<String> selectedEmojis,
      List<EmojiCategoryModel> categories
      ) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) throw Exception("User not logged in!");

      final dailyActivityRef = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('daily_activity');

      final currentDateString = DateFormat('yyyy-MM-dd').format(DateTime.now());

      final selectedEmojiDetails = <Map<String, dynamic>>[];

      for (final emojiKey in selectedEmojis) {
        try {
          final parts = emojiKey.split('-');
          if (parts.length < 2) {
            LogService.w("Invalid emoji key format: $emojiKey");
            continue;
          }

          final categoryName = parts[0];
          final emojiText = emojiKey.substring(categoryName.length + 1);

          final category = categories.firstWhere(
                  (c) => c.categoryName.toLowerCase() == categoryName.toLowerCase(),
              orElse: () => throw Exception("Category not found: $categoryName")
          );

          final emoji = category.emojis.firstWhere(
                  (e) => e.text.toLowerCase() == emojiText.toLowerCase(),
              orElse: () => throw Exception("Emoji not found: $emojiText in $categoryName")
          );

          selectedEmojiDetails.add({
            'emoji_text': emoji.text,
            'emoji_icon': emoji.icon,
            'category_name': category.categoryName,
            'date': currentDateString,
          });
        } catch (e) {
          LogService.w("Error processing emoji $emojiKey: $e");
          rethrow;
        }
      }

      if (selectedEmojiDetails.isEmpty) {
        throw Exception("No valid emojis to save");
      }

      await dailyActivityRef.doc(currentDateString).set({
        'emojis': selectedEmojiDetails,
        'date': currentDateString,
      }, SetOptions(merge: true));

      LogService.w("Successfully saved ${selectedEmojiDetails.length} emojis");
    } catch (e) {
      LogService.w("Firebase save error: $e");
      rethrow;
    }
  }
}

