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
    Future.delayed(const Duration(milliseconds: 300), () {
      add(AuthCheckRequested());
    });

    on<AuthCheckRequested>((event, emit) async {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        emit(Authenticated(user));
      } else {
        emit(UnAuthenticated());
      }
    });

    on<AuthLogoutRequested>((event, emit) async {
      await authRepository.signOut();
      emit(UnAuthenticated());
    });

    _authSubscription = authRepository.authStateChanges.listen((user) {
      if (user != null) {
        add(AuthCheckRequested());
      } else {
        add(AuthLogoutRequested());
      }
    });
  }

  @override
  Future<void> close() {
    _authSubscription.cancel();
    return super.close();
  }
}
