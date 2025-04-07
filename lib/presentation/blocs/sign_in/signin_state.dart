
class SignInState  {
  final String email;
  final String password;
  final bool isLoading;
  final bool termsAccepted;
  final String? errorMessage;

  const SignInState({
    this.email = '',
    this.password = '',
    this.isLoading = false,
    this.termsAccepted = false,
    this.errorMessage,
  });

  SignInState copyWith({
    String? email,
    String? password,
    bool? isLoading,
    bool? termsAccepted,
    String? errorMessage,
  }) {
    return SignInState(
      email: email ?? this.email,
      password: password ?? this.password,
      isLoading: isLoading ?? this.isLoading,
      termsAccepted: termsAccepted ?? this.termsAccepted,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    email,
    password,
    isLoading,
    termsAccepted,
    errorMessage,
  ];
}

class SignInInitial extends SignInState {
  const SignInInitial();
}

class SignInLoading extends SignInState {
  const SignInLoading() : super(isLoading: true);
}

class SignInSuccess extends SignInState {
  const SignInSuccess();
}

class SignInFailure extends SignInState {
  final String errorMessage;

  const SignInFailure({required this.errorMessage}) : super(errorMessage: errorMessage);

  @override
  List<Object> get props => [errorMessage];
}