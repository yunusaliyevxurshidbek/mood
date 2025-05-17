import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import 'log_service.dart';

Future<double> calculateSharedPreferencesSizeInMB() async {
  try {
    final prefs = await SharedPreferences.getInstance();
    double totalBytes = 0;

    for (String key in prefs.getKeys()) {
      final value = prefs.get(key);

      if (value != null) {
        totalBytes += utf8.encode(key).length;

        if (value is String) {
          totalBytes += utf8.encode(value).length;
        } else if (value is int) {
          totalBytes += 8;
        } else if (value is double) {
          totalBytes += 8;
        } else if (value is bool) {
          totalBytes += 1; // bool 1 byte
        } else if (value is List<String>) {
          totalBytes += utf8.encode(json.encode(value)).length;
        }
      }
    }

    return totalBytes / (1024 * 1024);
  } catch (e) {
    LogService.e('Error calculating prefs size: $e');
    return 0.0;
  }
}

Future<void> clearSharedPreferences() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.clear();
}
