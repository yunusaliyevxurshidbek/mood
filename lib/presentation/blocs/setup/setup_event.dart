import 'package:flutter/material.dart';

abstract class SetupEvent {}

class NameChanged extends SetupEvent {
  final String name;
  NameChanged(this.name);
}

class UpdateAge extends SetupEvent {
  final int age;
  UpdateAge(this.age);
}

class UpdateGender extends SetupEvent {
  final String gender;
  UpdateGender(this.gender);
}

class UpdateEmojiTheme extends SetupEvent {
  final String emojiThemeId;
  UpdateEmojiTheme(this.emojiThemeId);
}

class UpdateColorPalette extends SetupEvent {
  final String colorPaletteId;
  UpdateColorPalette(this.colorPaletteId);
}

class UpdateRecordType extends SetupEvent {
  final String typeId;
  UpdateRecordType(this.typeId);
}

class UpdateReminderHour extends SetupEvent {
  final int hour;
  UpdateReminderHour(this.hour);
}

class UpdateReminderMinute extends SetupEvent {
  final int minute;
  UpdateReminderMinute(this.minute);
}

class UpdateSocialId extends SetupEvent {
  final String id;
  UpdateSocialId(this.id);
}

class ValidateStep extends SetupEvent {}

class NextStep extends SetupEvent {}

class PreviousStep extends SetupEvent {}

class NavigateToPersonalizingPage extends SetupEvent {}
