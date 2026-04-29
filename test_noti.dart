import 'package:flutter_local_notifications/flutter_local_notifications.dart';
void main() {
  FlutterLocalNotificationsPlugin p = FlutterLocalNotificationsPlugin();
  p.zonedSchedule(
    id: 0,
    title: 'a',
    body: 'b',
    scheduledDate: null,
    notificationDetails: null,
    androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
  );
}
