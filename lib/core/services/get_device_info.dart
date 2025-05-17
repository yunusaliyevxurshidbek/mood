import 'package:flutter/material.dart';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

Future<Map<String, dynamic>> getDeviceDetails() async {
  final DeviceInfoPlugin deviceInfoPlugin = DeviceInfoPlugin();

  if (Platform.isAndroid) {
    final androidInfo = await deviceInfoPlugin.androidInfo;
    return {
      'deviceId': androidInfo.id,
      'deviceModel': androidInfo.model,
      'platform': 'Android',
      'loginTime': DateTime.now().toIso8601String(),
    };
  } else if (Platform.isIOS) {
    final iosInfo = await deviceInfoPlugin.iosInfo;
    return {
      'deviceId': iosInfo.identifierForVendor,
      'deviceModel': iosInfo.utsname.machine,
      'platform': 'iOS',
      'loginTime': DateTime.now().toIso8601String(),
    };
  }
  return {};
}
