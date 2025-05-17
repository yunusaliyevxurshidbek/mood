import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

abstract class ActivityCountEvent extends Equatable {
  const ActivityCountEvent();

  @override
  List<Object?> get props => [];
}

class LoadActivities extends ActivityCountEvent {}
