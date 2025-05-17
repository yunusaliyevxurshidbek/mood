import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

abstract class ForgotPasswordState extends Equatable {
  const ForgotPasswordState();

  @override
  List<Object> get props => [];
}

class ForgotPasswordInitial extends ForgotPasswordState {}

class ForgotPasswordLoading extends ForgotPasswordState {}

class ForgotPasswordError extends ForgotPasswordState {
  final String message;
  const ForgotPasswordError(this.message);

  @override
  List<Object> get props => [message];
}

class OtpSentSuccess extends ForgotPasswordState {
  final String email;
  const OtpSentSuccess(this.email);

  @override
  List<Object> get props => [email];
}

class OtpVerifiedSuccess extends ForgotPasswordState {
  final String email;
  const OtpVerifiedSuccess(this.email);

  @override
  List<Object> get props => [email];
}

class PasswordResetSuccess extends ForgotPasswordState {}
