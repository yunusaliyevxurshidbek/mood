import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_event.dart';
import 'package:mood_tracker/presentation/blocs/setup/setup_state.dart';

class SetupBloc extends Bloc<SetupEvent, SetupState> {
  final PageController pageController = PageController();

  SetupBloc() : super(const SetupState()) {
    on<NameChanged>(_onNameChanged);

    on<UpdateAge>((event, emit) {
      emit(state.copyWith(age: event.age));
    });
    on<UpdateGender>((event, emit) {
      emit(state.copyWith(gender: event.gender));
    });

    on<UpdateEmojiTheme>((event, emit) {
      emit(state.copyWith(emojiThemeId: event.emojiThemeId));
    });

    on<UpdateColorPalette>((event, emit) {
      emit(state.copyWith(colorPaletteId: event.colorPaletteId));
    });

    on<UpdateRecordType>((event, emit) {
      final currentIds = List<String>.from(state.recordTypeIds);
      if (currentIds.contains(event.typeId)) {
        currentIds.remove(event.typeId); // tanlangan bo‘lsa - o‘chir
      } else {
        currentIds.add(event.typeId); // tanlanmagan bo‘lsa - qo‘sh
      }

      emit(state.copyWith(recordTypeIds: currentIds));
    });


    on<UpdateReminderHour>((event, emit) {
      emit(state.copyWith(reminderHour: event.hour));
    });

    on<UpdateReminderMinute>((event, emit) {
      emit(state.copyWith(reminderMinute: event.minute));
    });
    on<UpdateSocialId>((event, emit) {
      LogService.e(event.id);
      emit(state.copyWith(socialId: event.id));
    });






    on<ValidateStep>(_onValidateStep);
    on<NextStep>(_onNextStep);
    on<PreviousStep>((event, emit) {
      if (state.currentStep > 0) {
        emit(state.copyWith(currentStep: state.currentStep - 1));
      }
    });
    on<NavigateToPersonalizingPage>((event, emit) {
      emit(state.copyWith(currentStep: 8));
    });
  }

  Future<bool> isNicknameUnique(String name) async {
    var querySnapshot = await FirebaseFirestore.instance
        .collection('users')
        .where('name', isEqualTo: name)
        .get();
    return querySnapshot.docs.isEmpty;
  }

  void _onNameChanged(NameChanged event, Emitter<SetupState> emit) {
    emit(state.copyWith(name: event.name, errorMessage: null));
  }


  Future<void> _onValidateStep(ValidateStep event, Emitter<SetupState> emit) async {
    if (state.currentStep == 0) {
      if (state.name.isEmpty) {
        emit(state.copyWith(errorMessage: "Please,enter your Nickname!"));
        return;
      }

      bool isUnique = await isNicknameUnique(state.name);
      if (!isUnique) {
        emit(state.copyWith(errorMessage: "This nickname is taken! Choose another one!"));
        return;
      }
    }

    if (!_isCurrentStepValid(state.currentStep)) {
      emit(state.copyWith(errorMessage: "Please,fill all fields!!"));
    } else {
      emit(state.copyWith(errorMessage: null));
      add(NextStep());
    }
  }

  void _onNextStep(NextStep event, Emitter<SetupState> emit) {
    if (state.currentStep < 8) {
      pageController.nextPage(duration: const Duration(milliseconds: 300), curve: Curves.ease);
      emit(state.copyWith(currentStep: state.currentStep + 1));
    }
  }


  bool _isCurrentStepValid(int step) {
    switch (step) {
      case 0:
        return state.name.trim().isNotEmpty;
      case 1:
        return state.gender.trim().isNotEmpty;
      case 2:
        return state.age > 0;
      case 3:
        return state.emojiThemeId != null && state.emojiThemeId!.trim().isNotEmpty;
      case 4:
        return state.colorPaletteId != null && state.colorPaletteId!.trim().isNotEmpty;
      case 5:
        return state.recordTypeIds.isNotEmpty;

      case 6:
        return state.reminderHour != null && state.reminderHour! >= 0;
      case 7:
        return state.socialId != null && state.socialId!.trim().isNotEmpty;
      default:
        return true;
    }
  }

}
