import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

abstract class AverageDailyEvent extends Equatable {
  const AverageDailyEvent();

  @override
  List<Object?> get props => [];
}

class LoadCurrentWeekMoodData extends AverageDailyEvent {}
