import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mood_tracker/core/services/log_service.dart';

Future<void> _deleteGuestDataManually(String uid) async {
  final firestore = FirebaseFirestore.instance;
  final userDoc = firestore.collection('users').doc(uid);

  final subcollections = [
    'daily_activity',
    'devices',
  ];
  for (final colName in subcollections) {
    final colRef = userDoc.collection(colName);
    final snapshots = await colRef.get();
    for (final doc in snapshots.docs) {
      await doc.reference.delete();
    }
  }

  await userDoc.delete();
}

Future<void> logoutOnStartup() async {
  final auth = FirebaseAuth.instance;
  final user = auth.currentUser;
  if (user == null) return;

  final snapshot =
      await FirebaseFirestore.instance.collection('users').doc(user.uid).get();

  if (snapshot.exists && snapshot.data()?['signUpMethod'] == 'guest') {
    await _deleteGuestDataManually(user.uid);
    LogService.e('Guest user data  deleted!');
  }

  await auth.signOut();
}
