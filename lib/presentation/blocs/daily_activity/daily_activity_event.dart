import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

abstract class DailyActivityEvent extends Equatable {
  const DailyActivityEvent();

  @override
  List<Object> get props => [];
}

class LoadCategories extends DailyActivityEvent {}

class ToggleCategoryExpansion extends DailyActivityEvent {
  final String categoryName;

  const ToggleCategoryExpansion(this.categoryName);

  @override
  List<Object> get props => [categoryName];
}

class ToggleEmojiSelection extends DailyActivityEvent {
  final String categoryName;
  final String emojiText;

  const ToggleEmojiSelection(this.categoryName, this.emojiText);

  @override
  List<Object> get props => [categoryName, emojiText];
}

class SaveSelectedEmojis extends DailyActivityEvent {
  const SaveSelectedEmojis();

  @override
  List<Object> get props => [];
}

class DateSelected extends DailyActivityEvent {
  final DateTime date;
  const DateSelected(this.date);

  @override
  List<Object> get props => [date];
}
