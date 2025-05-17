import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

abstract class AccountEvent extends Equatable {
  const AccountEvent();

  @override
  List<Object?> get props => [];
}

class DeactivateAccountRequested extends AccountEvent {}

class DeleteAccountRequested extends AccountEvent {}
