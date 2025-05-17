import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

abstract class MoodStabiltyEvent extends Equatable {
  const MoodStabiltyEvent();

  @override
  List<Object?> get props => [];
}

class LoadCurrentMonthMoodData extends MoodStabiltyEvent {}
