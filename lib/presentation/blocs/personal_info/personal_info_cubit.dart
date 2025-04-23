import 'package:bloc/bloc.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mood_tracker/presentation/blocs/personal_info/personal_info_state.dart';

import '../../../data/models/user__personal_info_model.dart';


class PersonalInfoCubit extends Cubit<PersonalInfoState> {
  PersonalInfoCubit() : super(UserInitial());

  Future<void> fetchUserData() async {
    emit(UserLoading());

    try {
      await Future.delayed(const Duration(seconds: 3));
      final uid = FirebaseAuth.instance.currentUser!.uid;
      final doc =
      await FirebaseFirestore.instance.collection('users').doc(uid).get();

      if (doc.exists) {
        final user = PersonalInfoModel.fromMap(doc.data()!);
        emit(UserLoaded(user));
      } else {
        emit(UserError('User document not found'));
      }
    } catch (e) {
      emit(UserError(e.toString()));
    }
  }
}
