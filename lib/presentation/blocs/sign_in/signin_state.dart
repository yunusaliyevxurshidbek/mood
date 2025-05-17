import 'package:flutter/material.dart';

class SignInState {
  final String email;
  final String password;
  final bool isLoading;
  final bool termsAccepted;
  final String? errorMessage;
  final String? successMessage;

  const SignInState({
    this.email = '',
    this.password = '',
    this.isLoading = false,
    this.termsAccepted = false,
    this.errorMessage,
    this.successMessage,
  });

  SignInState copyWith({
    String? email,
    String? password,
    bool? isLoading,
    bool? termsAccepted,
    String? errorMessage,
    String? successMessage,
  }) {
    return SignInState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      termsAccepted: termsAccepted ?? this.termsAccepted,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,
    );
  }

  @override
  List<Object?> get props => [
        email,
        password,
        isLoading,
        termsAccepted,
        errorMessage,
        successMessage,
      ];
}

class SignInInitial extends SignInState {
  const SignInInitial();
}

class SignInLoading extends SignInState {
  const SignInLoading() : super(isLoading: true);
}

class SignInSuccess extends SignInState {
  const SignInSuccess({String? successMessage})
      : super(successMessage: successMessage ?? "Sign in successful!");
}

class SignInFailure extends SignInState {
  final String errorMessage;

  const SignInFailure({required this.errorMessage})
      : super(errorMessage: errorMessage);

  @override
  List<Object> get props => [errorMessage];
}
