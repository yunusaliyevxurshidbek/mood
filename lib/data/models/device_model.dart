import 'package:flutter/material.dart';

class DeviceModel {
  final String deviceId;
  final String deviceModel;
  final String platform;
  final String loginTime;

  DeviceModel({
    required this.deviceId,
    required this.deviceModel,
    required this.platform,
    required this.loginTime,
  });

  factory DeviceModel.fromJson(Map<String, dynamic> json) {
    return DeviceModel(
      deviceId: json['deviceId'] ?? '',
      deviceModel: json['deviceModel'] ?? '',
      platform: json['platform'] ?? '',
      loginTime: json['loginTime'] ?? '',
    );
  }
}
