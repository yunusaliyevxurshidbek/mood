import 'package:flutter/material.dart';
import '../../../data/models/user__personal_info_model.dart';

abstract class PersonalInfoState {}

class UserInitial extends PersonalInfoState {}

class UserLoading extends PersonalInfoState {}

class UserLoaded extends PersonalInfoState {
  final PersonalInfoModel user;

  UserLoaded({required this.user});
}

class UserError extends PersonalInfoState {
  final String message;

  UserError(this.message);
}
