import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mood_tracker/presentation/blocs/sign_in/signin_event.dart';
import 'package:mood_tracker/presentation/blocs/sign_in/signin_state.dart';
import '../../../domain/repositories/auth_repository.dart';

class SignInBloc extends Bloc<SignInEvent, SignInState> {
  final AuthRepository authRepository;

  SignInBloc({required this.authRepository}) : super(SignInInitial()) {
    on<SignInRequested>(_onSignInRequested);
    on<GoogleSignUpRequested>(_onGoogleSignUp);
    on<FacebookSignUpRequested>(_onFacebookSignUp);
  }
  Future<void> _onSignInRequested(
      SignInRequested event, Emitter<SignInState> emit) async {
    emit(SignInLoading());
    try {
      bool isSignedIn =
          await authRepository.signInUser(event.email, event.password);
      if (isSignedIn) {
        emit(SignInSuccess());
      } else {
        emit(SignInFailure(errorMessage: "Email or password is wrong!"));
      }
    } catch (e) {
      emit(SignInFailure(errorMessage: e.toString()));
    }
  }

  Future<bool> checkUserExists(String uid) async {
    final userDoc =
        await FirebaseFirestore.instance.collection('users').doc(uid).get();
    return userDoc.exists;
  }

  //! Google:
  Future<void> _onGoogleSignUp(
      GoogleSignUpRequested event, Emitter<SignInState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      await authRepository.signInWithGoogle();
      emit(const SignInSuccess(successMessage: "Google login successful!"));
    } catch (error) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      ));
    }
  }

  //! Facebook:
  Future<void> _onFacebookSignUp(
      FacebookSignUpRequested event, Emitter<SignInState> emit) async {
    if (!state.termsAccepted) {
      emit(state.copyWith(errorMessage: 'Please accept terms and conditions!'));
      return;
    }

    emit(state.copyWith(isLoading: true, errorMessage: null));

    try {
      await authRepository.signUp(
        email: state.email,
        password: state.password,
      );
      emit(SignInSuccess(successMessage: "Facebook login successful!"));
    } catch (error) {
      emit(state.copyWith(
        isLoading: false,
        errorMessage: error.toString(),
      ));
    }
  }
}
