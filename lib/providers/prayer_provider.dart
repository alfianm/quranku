import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/services/notification_service.dart';
import '../data/models/prayer_schedule.dart';
import '../data/services/prayer_service.dart';
import '../data/services/location_service.dart';

final prayerServiceProvider = Provider<PrayerService>((ref) {
  return PrayerService();
});

final locationServiceProvider = Provider<LocationService>((ref) {
  return LocationService();
});

class LocationState {
  final String provinsi;
  final String kabkota;
  final bool isDetecting;
  final String? error;

  const LocationState({
    required this.provinsi,
    required this.kabkota,
    this.isDetecting = false,
    this.error,
  });

  LocationState copyWith({
    String? provinsi,
    String? kabkota,
    bool? isDetecting,
    String? error,
  }) {
    return LocationState(
      provinsi: provinsi ?? this.provinsi,
      kabkota: kabkota ?? this.kabkota,
      isDetecting: isDetecting ?? this.isDetecting,
      error: error,
    );
  }
}

class LocationNotifier extends Notifier<LocationState> {
  @override
  LocationState build() {
    // Default to Jakarta, then auto-detect
    Future.microtask(() => detectFromGPS());
    return const LocationState(provinsi: 'DKI Jakarta', kabkota: 'Kota Jakarta', isDetecting: true);
  }

  Future<void> detectFromGPS() async {
    state = state.copyWith(isDetecting: true, error: null);

    try {
      final locService = ref.read(locationServiceProvider);
      final result = await locService.detectLocation();

      if (result != null) {
        state = LocationState(
          provinsi: result['provinsi']!,
          kabkota: result['kabkota']!,
          isDetecting: false,
        );
        // Invalidate the schedule so it re-fetches with the new location
        ref.invalidate(monthlyPrayerScheduleProvider);
      } else {
        // GPS failed or no match, keep default
        state = state.copyWith(isDetecting: false, error: 'Gagal mendeteksi lokasi. Menggunakan Jakarta.');
      }
    } catch (e) {
      state = state.copyWith(isDetecting: false, error: 'Error: $e');
    }
  }

  void updateLocation(String provinsi, String kabkota) {
    state = LocationState(provinsi: provinsi, kabkota: kabkota);
    ref.invalidate(monthlyPrayerScheduleProvider);
  }
}

final locationProvider = NotifierProvider<LocationNotifier, LocationState>(() {
  return LocationNotifier();
});

// Provider that fetches the schedule for the current month and location
final monthlyPrayerScheduleProvider = FutureProvider<PrayerSchedule>((ref) async {
  final location = ref.watch(locationProvider);
  final service = ref.watch(prayerServiceProvider);
  final now = DateTime.now();

  final schedule = await service.getMonthlySchedule(
    provinsi: location.provinsi,
    kabkota: location.kabkota,
    bulan: now.month,
    tahun: now.year,
  );

  // Jadwalkan notifikasi untuk jadwal hari ini
  try {
    await NotificationService.schedulePrayerNotifications(schedule, now);
  } catch (_) {}

  return schedule;
});

// A provider to quickly get today's prayer schedule
final todayPrayerProvider = Provider<DailyPrayer?>((ref) {
  final scheduleAsync = ref.watch(monthlyPrayerScheduleProvider);
  final now = DateTime.now();
  
  final schedule = scheduleAsync.value;
  if (schedule != null) {
    try {
      return schedule.jadwal.firstWhere((day) => day.tanggal == now.day);
    } catch (_) {
      return null;
    }
  }
  return null;
});
