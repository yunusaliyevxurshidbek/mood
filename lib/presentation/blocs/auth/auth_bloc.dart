import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/check_user_login.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepositoryLogin authRepository;
  late final StreamSubscription<User?> _authSubscription;

  AuthBloc(this.authRepository) : super(AuthInitial()) {
    on<AuthCheckRequested>((event, emit) async {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(UnAuthenticated());
      }
    });

    // Logout
    on<AuthLogoutRequested>((event, emit) async {
      await authRepository.signOut();
      emit(UnAuthenticated());
    });

    // Google Sign In
    on<GoogleSignInRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await authRepository.signInWithGoogle();
        final user = FirebaseAuth.instance.currentUser;
        if (user != null) {
          emit(Authenticated(user));
        } else {
          emit(AuthFailure('Google sign-in rejected!'));
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    // Facebook Sign In
    on<FacebookSignInRequested>((event, emit) async {
      emit(AuthLoading());
      try {
        await authRepository.signInWithFacebook();
        final user = FirebaseAuth.instance.currentUser;
        if (user != null) {
          emit(Authenticated(user));
        } else {
          emit(AuthFailure('Facebook sign-in rejected!'));
        }
      } catch (e) {
        emit(AuthFailure(e.toString()));
      }
    });

    // Auth stream listener
    _authSubscription = FirebaseAuth.instance.authStateChanges().listen((user) {
      if (user != null) {
        if (state is! Authenticated) {
          add(AuthCheckRequested());
        }
      } else {
        if (state is! UnAuthenticated) {
          add(AuthLogoutRequested());
        }
      }
    });
    Future.delayed(const Duration(milliseconds: 300), () {
      add(AuthCheckRequested());
    });
  }

  @override
  Future<void> close() {
    _authSubscription.cancel();
    return super.close();
  }
}



