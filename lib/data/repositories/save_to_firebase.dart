import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../presentation/blocs/setup/setup_bloc.dart';

void saveToFirebase(BuildContext context) async {
  final setupBloc = context.read<SetupBloc>();
  final state = setupBloc.state;
  final userId = FirebaseAuth.instance.currentUser?.uid;

  if (userId == null) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text("User not logged in!")));
    return;
  }

  await FirebaseFirestore.instance.collection('users').doc(userId).update(
    {
      'name': state.name,
      "gender": state.gender,
      'age': state.age,
      'emojiThemeId': state.emojiThemeId,
      'colorPaletteId': state.colorPaletteId,
      'recordTypeId': state.recordTypeIds,
      'reminderHour': state.reminderHour,
      'reminderMinute': state.reminderMinute,
      'socialId': state.socialId,
      'personalizing': null,
    },
  );

  ScaffoldMessenger.of(context)
      .showSnackBar(SnackBar(content: Text("Data saved!")));
}
