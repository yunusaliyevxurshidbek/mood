import 'package:flutter/material.dart';

class SetupState {
  final int currentStep;
  final String? errorMessage;
  final String name;
  final int age;
  final String? emojiThemeId;
  final String? colorPaletteId;
  final List<String> recordTypeIds;
  final int? reminderHour;
  final int? reminderMinute;
  final String? socialId;
  final String gender;

  const SetupState({
    this.currentStep = 0,
    this.errorMessage,
    this.name = '',
    this.gender = "Male",
    this.age = 25,
    this.emojiThemeId = "",
    this.colorPaletteId = "",
    this.recordTypeIds = const [],
    this.reminderHour = 0,
    this.reminderMinute = 0,
    this.socialId = "",
  });

  SetupState copyWith({
    int? currentStep,
    String? errorMessage,
    String? name,
    int? age,
    String? gender,
    String? emojiThemeId,
    String? colorPaletteId,
    List<String>? recordTypeIds,
    int? reminderHour,
    int? reminderMinute,
    String? socialId,
  }) {
    return SetupState(
      currentStep: currentStep ?? this.currentStep,
      errorMessage: errorMessage,
      name: name ?? this.name,
      age: age ?? this.age,
      gender: gender ?? this.gender,
      emojiThemeId: emojiThemeId ?? this.emojiThemeId,
      colorPaletteId: colorPaletteId ?? this.colorPaletteId,
      recordTypeIds: recordTypeIds ?? this.recordTypeIds,
      reminderHour: reminderHour ?? this.reminderHour,
      reminderMinute: reminderHour ?? this.reminderMinute,
      socialId: socialId ?? socialId,
    );
  }
}
