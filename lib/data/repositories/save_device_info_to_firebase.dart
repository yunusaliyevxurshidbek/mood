import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/services/get_device_info.dart';

Future<void> saveDeviceInfoToFirestore() async {
  try {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      throw Exception('User not logged in!');
    }

    final deviceDetails = await getDeviceDetails();

    await FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('devices')
        .doc(deviceDetails['deviceId'])
        .set(deviceDetails, SetOptions(merge: true));
  } catch (e) {
    print('Error in saving DeviceInfo: $e');
    throw Exception("Couldn't save DeviceInfo: $e");
  }
}
