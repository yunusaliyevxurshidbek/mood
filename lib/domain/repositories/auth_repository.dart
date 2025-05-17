import 'package:flutter/material.dart';

abstract class AuthRepository {
  Future<void> signUp({
    required String email,
    required String password,
  });

  Future<void> signInWithGoogle();
  Future<void> signInWithFacebook();
  Future<bool> signInUser(String email, String password);
}
