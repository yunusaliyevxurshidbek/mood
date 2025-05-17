import 'package:flutter/material.dart';

abstract class SignInEvent {
  const SignInEvent();

  @override
  List<Object> get props => [];
}

class SignInRequested extends SignInEvent {
  final String email;
  final String password;

  const SignInRequested({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

class GoogleSignUpRequested extends SignInEvent {
  const GoogleSignUpRequested();
}

class FacebookSignUpRequested extends SignInEvent {
  const FacebookSignUpRequested();
}
