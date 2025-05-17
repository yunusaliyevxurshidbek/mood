import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/device_model.dart';

class DeviceRepository {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  DeviceRepository({
    required this.firestore,
    required this.auth,
  });

  Future<List<DeviceModel>> fetchDevices() async {
    final uid = auth.currentUser?.uid;
    if (uid == null) throw Exception('User not logged in');

    final devicesSnapshot = await firestore
        .collection('users')
        .doc(uid)
        .collection('devices')
        .get();

    return devicesSnapshot.docs
        .map((doc) => DeviceModel.fromJson(doc.data()))
        .toList();
  }
}
