part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AppInitial extends AuthState {
  final int currentPage;
  AppInitial({this.currentPage = 0});
}

final class AppInitialed extends AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class AuthError extends AuthState {
  final String error;
  AuthError({required this.error});
}

final class AuthLogOut extends AuthState {}

final class AuthLogIn extends AuthState {
  final User currentUser;

  AuthLogIn({required this.currentUser});
}
