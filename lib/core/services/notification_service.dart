import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:mood_tracker/core/services/log_service.dart';
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  final FlutterLocalNotificationsPlugin _notificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    tz.initializeTimeZones();

    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
            requestAlertPermission: true,
            requestBadgePermission: true,
            requestSoundPermission: true);

    const InitializationSettings initializationSettings =
        InitializationSettings(
            android: initializationSettingsAndroid,
            iOS: initializationSettingsIOS);

    await _notificationsPlugin.initialize(
      initializationSettings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );
  }

  void _onNotificationTap(NotificationResponse response) {
    LogService.i("Notification clicked: ${response.payload}");
  }

  Future<void> showInstantNotification({String? fileName}) async {
    final AndroidNotificationDetails androidPlatformChannelSpecifies =
        AndroidNotificationDetails(
      'instant_channel',
      'Instant Notifications',
      channelDescription: 'Channel for instant notifications',
      importance: Importance.max,
      priority: Priority.high,
      ongoing: true,
      sound: RawResourceAndroidNotificationSound(fileName),
    );

    final NotificationDetails platformChannelSpecifies =
        NotificationDetails(android: androidPlatformChannelSpecifies);

    await _notificationsPlugin.show(
      0,
      "Title of Notification",
      "Description of Notification",
      platformChannelSpecifies,
      payload: "instant",
    );
  }

  Future<void> scheduleNotification(
      DateTime scheduledDateTime, String? fileName) async {
    await _notificationsPlugin.cancelAll();

    final sound = fileName ?? 'notification_sound';

    final AndroidNotificationDetails androidPlatformChannelSpecifies =
        AndroidNotificationDetails(
      'reminder_channel_id',
      'Reminder Notifications',
      channelDescription: 'Channel for reminder notifications',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      sound: RawResourceAndroidNotificationSound(sound),
      enableVibration: true,
      ongoing: true,
      autoCancel: true,
      visibility: NotificationVisibility.public,
    );

    final DarwinNotificationDetails iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
      sound: '$sound.aiff',
    );

    final NotificationDetails platformDetails = NotificationDetails(
      android: androidPlatformChannelSpecifies,
      iOS: iosDetails,
    );

    await _notificationsPlugin.zonedSchedule(
      1,
      "Title of Notification",
      "Description of Notification",
      tz.TZDateTime.from(scheduledDateTime, tz.local),
      platformDetails,
      payload: "scheduled",
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }

  Future<void> cancelAllNotifications() async {
    await _notificationsPlugin.cancelAll();
  }
}
