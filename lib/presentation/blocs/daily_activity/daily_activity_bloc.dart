import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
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
    final key = "${event.categoryName}-${event.emojiText}";
    if (_selectedEmojis.contains(key)) {
      _selectedEmojis.remove(key);
    } else {
      _selectedEmojis.add(key);
    }

    if (state is DailyActivityLoaded) {
      final currentState = state as DailyActivityLoaded;

      emit(currentState.copyWith(
        selectedEmojis: Set.from(_selectedEmojis),
        expandedStates: currentState.expandedStates,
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
      if (user == null) throw Exception("User did not login!");

      final dailyActivityRef = FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .collection('daily_activity');

      final currentDateString = '${DateTime.now().year}-${DateTime.now().month}-${DateTime.now().day}';

      final selectedEmojiDetails = selectedEmojis.map((emojiKey) {
        final parts = emojiKey.split('-');
        if (parts.length < 2) throw Exception("Invalid emoji key format");

        final categoryName = parts[0];
        final emojiText = emojiKey.substring(categoryName.length + 1);

        final category = categories.firstWhere((c) => c.categoryName == categoryName);
        final emoji = category.emojis.firstWhere((e) => e.text == emojiText);

        return {
          'emoji_text': emoji.text,
          'emoji_icon': emoji.icon,
          'category_name': category.categoryName,
          'date': currentDateString,
        };
      }).toList();

      await dailyActivityRef.doc(currentDateString).set({
        'emojis': selectedEmojiDetails,
        'date': currentDateString,
      }, SetOptions(merge: true));
    } catch (e) {
      print("Firebase saqlashda xatolik: $e");
      rethrow;
    }
  }
}

