import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class IsFirstLaunch {
  static Future<void> setFirstTime(bool value) async {
    final pref = await SharedPreferences.getInstance();
    await pref.setBool('isFirstTime', value);
  }

  static Future<bool> getFirstTime() async {
    final pref = await SharedPreferences.getInstance();
    return pref.getBool('isFirstTime') ?? true; // default true
  }
}
