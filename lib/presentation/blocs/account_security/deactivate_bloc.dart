import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'deactivate_event.dart';
import 'deactivate_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  AccountBloc() : super(AccountInitial()) {
    on<DeactivateAccountRequested>(_onDeactivateAccountRequested);
    on<DeleteAccountRequested>(_onDeleteAccountRequested);
  }

  Future<void> _onDeactivateAccountRequested(
    DeactivateAccountRequested event,
    Emitter<AccountState> emit,
  ) async {
    emit(AccountLoading());
    try {
      final uid = FirebaseAuth.instance.currentUser?.uid;
      if (uid == null) {
        throw Exception("User not logged in");
      }

      await FirebaseFirestore.instance.collection('users').doc(uid).update({
        'isActive': false,
        'deactivatedAt': FieldValue.serverTimestamp(),
      });

      await FirebaseAuth.instance.signOut();

      emit(AccountSuccess());
    } catch (e) {
      emit(AccountFailure(e.toString()));
    }
  }

  Future<void> _onDeleteAccountRequested(
    DeleteAccountRequested event,
    Emitter<AccountState> emit,
  ) async {
    emit(AccountLoading());
    try {
      final user = _auth.currentUser;
      if (user != null) {
        await _firestore.collection("users").doc(user.uid).delete();

        await user.delete();

        emit(AccountSuccess());
      } else {
        emit(const AccountFailure("User not found!"));
      }
    } catch (e) {
      emit(AccountFailure(e.toString()));
    }
  }
}
