import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/timezone.dart' as tz;
import 'package:timezone/data/latest_all.dart' as tz;

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

Future<void> initNotifications() async {
  const AndroidInitializationSettings initializationSettingsAndroid =
      AndroidInitializationSettings('@mipmap/ic_launcher');

  const InitializationSettings initializationSettings = InitializationSettings(
    android: initializationSettingsAndroid,
  );

  await flutterLocalNotificationsPlugin.initialize(initializationSettings);

  tz.initializeTimeZones();
}

Future<void> scheduleDreamReminder({
  required String title,
  required String id,
  required String frequency, // 'daily' or 'weekly'
}) async {
  final int notificationId = id.hashCode;

  final tz.TZDateTime scheduledDate = _nextScheduledTime(frequency);

  await flutterLocalNotificationsPlugin.zonedSchedule(
    notificationId,
    'Dream Reminder 🌟',
    'It’s time to check on: $title',
    scheduledDate,
    const NotificationDetails(
      android: AndroidNotificationDetails(
        'dream_channel',
        'Dream Reminders',
        channelDescription: 'Reminders for your dreams',
        importance: Importance.max,
        priority: Priority.high,
      ),
    ),
    uiLocalNotificationDateInterpretation:
        UILocalNotificationDateInterpretation.absoluteTime,
    matchDateTimeComponents: frequency == 'daily'
        ? DateTimeComponents.time
        : DateTimeComponents.dayOfWeekAndTime,
    androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
  );
}

tz.TZDateTime _nextScheduledTime(String frequency) {
  final now = tz.TZDateTime.now(tz.local);
  final next = now.add(const Duration(seconds: 10)); // for testing

  if (frequency == 'weekly') {
    return now.weekday == DateTime.sunday
        ? next.add(const Duration(days: 7))
        : next;
  }

  return next;
}