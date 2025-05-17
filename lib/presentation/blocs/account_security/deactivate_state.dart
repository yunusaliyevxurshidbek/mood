import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

abstract class AccountState extends Equatable {
  const AccountState();

  @override
  List<Object?> get props => [];
}

class AccountInitial extends AccountState {}

class AccountLoading extends AccountState {}

class AccountSuccess extends AccountState {}

class AccountFailure extends AccountState {
  final String message;
  const AccountFailure(this.message);

  @override
  List<Object?> get props => [message];
}
