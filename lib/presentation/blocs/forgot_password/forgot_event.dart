import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';

abstract class ForgotPasswordEvent extends Equatable {
  const ForgotPasswordEvent();

  @override
  List<Object> get props => [];
}

class SendOtpEvent extends ForgotPasswordEvent {
  final String email;
  const SendOtpEvent(this.email);

  @override
  List<Object> get props => [email];
}

class VerifyOtpEvent extends ForgotPasswordEvent {
  final String email;
  final String otp;
  const VerifyOtpEvent(this.email, this.otp);

  @override
  List<Object> get props => [email, otp];
}

class ResetPasswordEvent extends ForgotPasswordEvent {
  final String email;
  final String otp;
  final String newPassword;
  final String confirmPassword;
  const ResetPasswordEvent({
    required this.email,
    required this.otp,
    required this.newPassword,
    required this.confirmPassword,
  });

  @override
  List<Object> get props => [email, otp, newPassword, confirmPassword];
}
