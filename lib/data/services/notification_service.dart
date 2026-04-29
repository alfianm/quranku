import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import '../models/prayer_schedule.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _notificationsPlugin = FlutterLocalNotificationsPlugin();

  static Future<void> init() async {
    // Initialize timezone
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Asia/Jakarta')); // Default to WIB. We can make this dynamic later if needed.

    // Android Initialization Settings
    const AndroidInitializationSettings androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

    // iOS Initialization Settings
    const DarwinInitializationSettings iosSettings = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );

    const InitializationSettings initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _notificationsPlugin.initialize(settings: initSettings);
  }

  static Future<void> schedulePrayerNotifications(PrayerSchedule schedule, DateTime currentDate) async {
    // Batalkan semua notifikasi adzan sebelumnya agar tidak ganda
    await _notificationsPlugin.cancelAll();

    DailyPrayer? todayPrayer;
    try {
      todayPrayer = schedule.jadwal.firstWhere((day) => day.tanggal == currentDate.day);
    } catch (_) {}

    if (todayPrayer == null) return;

    final prayers = {
      'Subuh': todayPrayer.subuh,
      'Dzuhur': todayPrayer.dzuhur,
      'Ashar': todayPrayer.ashar,
      'Maghrib': todayPrayer.maghrib,
      'Isya': todayPrayer.isya,
    };

    int id = 0;
    for (final entry in prayers.entries) {
      final name = entry.key;
      final timeString = entry.value;

      try {
        final parts = timeString.split(':');
        final hour = int.parse(parts[0]);
        final minute = int.parse(parts[1]);

        var scheduledDate = tz.TZDateTime(
          tz.local,
          currentDate.year,
          currentDate.month,
          currentDate.day,
          hour,
          minute,
        );

        // Jika waktu sudah lewat untuk hari ini, jangan dijadwalkan (atau dijadwalkan untuk besok)
        if (scheduledDate.isBefore(tz.TZDateTime.now(tz.local))) {
          continue; 
        }

        await _scheduleAdzan(id, name, scheduledDate);
        id++;
      } catch (e) {
        // Abaikan jika format waktu salah atau kosong
        continue;
      }
    }
  }

  static Future<void> _scheduleAdzan(int id, String prayerName, tz.TZDateTime scheduledDate) async {
    const androidDetails = AndroidNotificationDetails(
      'adzan_channel_id',
      'Notifikasi Adzan',
      channelDescription: 'Pengingat Waktu Shalat',
      importance: Importance.max,
      priority: Priority.high,
      playSound: true,
      // NOTE: File adzan.mp3 harus diletakkan di android/app/src/main/res/raw/adzan.mp3
      sound: RawResourceAndroidNotificationSound('adzan'), 
    );

    const iosDetails = DarwinNotificationDetails(
      presentSound: true,
      // NOTE: File adzan.caf harus diletakkan di XCode project (Runner)
      sound: 'adzan.caf',
    );

    const notificationDetails = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _notificationsPlugin.zonedSchedule(
      id: id,
      title: 'Waktunya Shalat $prayerName',
      body: 'Mari laksanakan shalat $prayerName, sudah masuk waktu.',
      scheduledDate: scheduledDate,
      notificationDetails: notificationDetails,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      matchDateTimeComponents: DateTimeComponents.time, // Agar berulang tiap hari di jam yang sama
    );
  }
}
