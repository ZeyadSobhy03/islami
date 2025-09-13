
import 'dart:developer';

import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:timezone/timezone.dart' as tz;

class NotificationServices {
  final FlutterLocalNotificationsPlugin notificationPlugin =
      FlutterLocalNotificationsPlugin();

  bool _isInitialized = false;

  bool get isInitialized => _isInitialized;

  // initialNotification
  Future<void> initialNotification() async {
    if (_isInitialized) return;

    final status = await Permission.notification.status;
    if (!status.isGranted) {
      await Permission.notification.request();
    }

    const androidSetting = AndroidInitializationSettings('@mipmap/ic_launcher');

    const initializationSetting = InitializationSettings(
      android: androidSetting,
    );

    await notificationPlugin.initialize(initializationSetting);

    _isInitialized = true;
  }

  // notificationDetails
  NotificationDetails notificationDetails() {
    return const NotificationDetails(
      android: AndroidNotificationDetails(
        'channelId',
        'channelName',
        channelDescription: 'channelDescription',
        importance: Importance.max,
        priority: Priority.high,
      ),
    );
  }

  // showNotification
  Future<void> showNotification({
    int id = 0,
    String? title,
    String? body,
  }) async {
    await notificationPlugin.show(id, title, body, notificationDetails());
  }




 // schedulePrayerNotification
  Future<void> schedulePrayerNotification({
    required String prayerName,
    required DateTime prayerTime,
    int minutesBefore = 10,
  }) async {

    final schedule = tz.TZDateTime.from(
      prayerTime,
      tz.local,
    ).subtract(Duration(minutes: minutesBefore));
    log("⏰ تم جدولة $prayerName الساعة: ${schedule.toLocal()}");

    if (schedule.isBefore(DateTime.now())) return;

    await notificationPlugin.zonedSchedule(
      prayerName.hashCode,
      'موعد الأذان $prayerName',
      'متبقي $minutesBefore دقائق على أذان $prayerName',
      schedule,
      notificationDetails(),
      androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time,
    );
  }
}
