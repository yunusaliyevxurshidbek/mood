part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class AuthCheck extends AuthEvent {}

final class GoogleSignIn extends AuthEvent {}

final class FacebookSignIn extends AuthEvent {}

final class EmailSignIn extends AuthEvent {}

final class SplashChange extends AuthEvent {
  final int currentPage;

  SplashChange({required this.currentPage});
}

final class AppInitialized extends AuthEvent {}
