import 'package:flutter/material.dart';

abstract class StreakCountState {}

class StreakCountInitial extends StreakCountState {}

class StreakCountLoading extends StreakCountState {}

class StreakCountLoaded extends StreakCountState {
  final String lifetime;
  final int longestStreak;
  final int currentStreak;

  StreakCountLoaded(this.lifetime, this.longestStreak, this.currentStreak);
}

class StreakCountError extends StreakCountState {}
