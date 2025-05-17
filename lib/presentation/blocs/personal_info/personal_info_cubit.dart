import 'package:flutter/material.dart';
import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mood_tracker/presentation/blocs/personal_info/personal_info_state.dart';

import '../../../data/models/user__personal_info_model.dart';

class PersonalInfoCubit extends Cubit<PersonalInfoState> {
  PersonalInfoCubit() : super(UserInitial());

  void updateGender(String newGender) {
    if (state is UserLoaded) {
      final currentState = state as UserLoaded;
      final updatedUser = currentState.user.copyWith(gender: newGender);
      emit(UserLoaded(user: updatedUser));
    }
  }

  void updateBirthDate(String birthDate) {
    if (state is UserLoaded) {
      final currentState = state as UserLoaded;
      final updatedUser = currentState.user.copyWith(birthDate: birthDate);
      emit(UserLoaded(user: updatedUser));
    }
  }

  Future<void> fetchUserData() async {
    emit(UserLoading());

    try {
      await Future.delayed(const Duration(milliseconds: 90));
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final doc =
          await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (doc.exists) {
        final user = PersonalInfoModel.fromMap(doc.data()!);
        emit(UserLoaded(user: user));
      } else {
        emit(UserError('User document not found'));
      }
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}
