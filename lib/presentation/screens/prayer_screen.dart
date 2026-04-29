import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';
import 'dart:async';
import '../../providers/providers.dart';
import '../../data/models/prayer_schedule.dart';

const _teal = Color(0xFF144B50);
const _tealLight = Color(0xFF266468);
const _bg = Color(0xFFF5F5F8);
const _border = Color(0xFFDDE3EA);
const _dark = Color(0xFF1E293B);
const _muted = Color(0xFF94A3B8);

class PrayerScreen extends ConsumerStatefulWidget {
  const PrayerScreen({super.key});
  @override
  ConsumerState<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends ConsumerState<PrayerScreen> {
  int _selectedDate = DateTime.now().day;
  Timer? _timer;
  String _countdown = '00:00:00';
  String _nextPrayerName = '';
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateCountdown());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _updateCountdown() {
    final todaySchedule = ref.read(todayPrayerProvider);
    if (todaySchedule == null) return;

    final now = DateTime.now();
    
    // Parse times
    DateTime parseTime(String t) {
      final parts = t.split(':');
      return DateTime(now.year, now.month, now.day, int.parse(parts[0]), int.parse(parts[1]));
    }

    final times = {
      'Subuh': parseTime(todaySchedule.subuh),
      'Dzuhur': parseTime(todaySchedule.dzuhur),
      'Ashar': parseTime(todaySchedule.ashar),
      'Maghrib': parseTime(todaySchedule.maghrib),
      'Isya': parseTime(todaySchedule.isya),
    };

    DateTime? nextTime;
    String nextName = '';
    DateTime? prevTime;

    for (final entry in times.entries) {
      if (entry.value.isAfter(now)) {
        nextTime = entry.value;
        nextName = entry.key;
        break;
      }
      prevTime = entry.value;
    }

    // If all prayers today are done, next is Subuh tomorrow (mock logic for now)
    if (nextTime == null) {
      nextTime = times['Subuh']!.add(const Duration(days: 1));
      nextName = 'Subuh';
      prevTime = times['Isya'];
    }

    prevTime ??= times['Isya']!.subtract(const Duration(days: 1));

    final diff = nextTime.difference(now);
    final totalDuration = nextTime.difference(prevTime).inSeconds;
    final elapsed = now.difference(prevTime).inSeconds;

    setState(() {
      _countdown = '${diff.inHours.toString().padLeft(2, '0')}:${(diff.inMinutes % 60).toString().padLeft(2, '0')}:${(diff.inSeconds % 60).toString().padLeft(2, '0')}';
      _nextPrayerName = nextName;
      _progress = (elapsed / totalDuration).clamp(0.0, 1.0);
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheduleAsync = ref.watch(monthlyPrayerScheduleProvider);
    final location = ref.watch(locationProvider);

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg, elevation: 0, scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text('Jadwal Shalat', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w800, color: _dark)),
        actions: [
          IconButton(
            icon: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
              child: location.isDetecting 
                ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2, color: _teal))
                : const Icon(Icons.my_location_rounded, color: _teal, size: 20)),
            onPressed: location.isDetecting ? null : () {
              ref.read(locationProvider.notifier).detectFromGPS();
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: scheduleAsync.when(
        data: (schedule) {
          // Find currently selected day
          final selectedDay = schedule.jadwal.firstWhere(
            (day) => day.tanggal == _selectedDate,
            orElse: () => schedule.jadwal.first,
          );

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // ─── Location & Date ───
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    const Icon(Icons.location_on_rounded, color: _teal, size: 18), const SizedBox(width: 6),
                    Expanded(
                      child: location.isDetecting
                        ? Row(children: [
                            const SizedBox(width: 14, height: 14, child: CircularProgressIndicator(strokeWidth: 2, color: _teal)),
                            const SizedBox(width: 8),
                            Text('Mendeteksi lokasi...', style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w600, color: _muted)),
                          ])
                        : Text('${location.kabkota}, ${location.provinsi}', style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700, color: _dark), maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
                  ]),
                  const SizedBox(height: 4),
                  Text('${schedule.bulanNama} ${schedule.tahun}', style: GoogleFonts.plusJakartaSans(fontSize: 13, color: _muted, fontWeight: FontWeight.w500)),
                ])),
                GestureDetector(
                  onTap: location.isDetecting ? null : () {
                    ref.read(locationProvider.notifier).detectFromGPS();
                  },
                  child: Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), decoration: BoxDecoration(color: _teal.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(12)),
                    child: Row(mainAxisSize: MainAxisSize.min, children: [
                      const Icon(Icons.gps_fixed_rounded, size: 14, color: _teal),
                      const SizedBox(width: 6),
                      Text('GPS', style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w700, color: _teal)),
                    ])),
                ),
              ]),
              const SizedBox(height: 24),

              // ─── Calendar Strip ───
              SizedBox(
                height: 80,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: schedule.jadwal.length,
                  // Auto scroll to current day roughly
                  controller: ScrollController(initialScrollOffset: (_selectedDate - 3) * 72.0 > 0 ? (_selectedDate - 3) * 72.0 : 0),
                  itemBuilder: (context, index) {
                    final day = schedule.jadwal[index];
                    final isActive = day.tanggal == _selectedDate;
                    // Format hari dari API (misal: "Senin" -> "Sen")
                    final shortHari = day.hari.length > 3 ? day.hari.substring(0, 3) : day.hari;

                    return GestureDetector(
                      onTap: () => setState(() => _selectedDate = day.tanggal),
                      child: Container(
                        width: 60, margin: const EdgeInsets.only(right: 12),
                        decoration: BoxDecoration(color: isActive ? _teal : Colors.white, borderRadius: BorderRadius.circular(20),
                          boxShadow: isActive ? [BoxShadow(color: _teal.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4))] : [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          Text(shortHari, style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w600, color: isActive ? Colors.white70 : _muted)),
                          const SizedBox(height: 4),
                          Text(day.tanggal.toString(), style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800, color: isActive ? Colors.white : _dark)),
                        ]),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 24),

              // ─── Next Prayer Card ───
              Container(
                width: double.infinity, padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [_tealLight, _teal], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: _teal.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 8))]),
                child: Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(_nextPrayerName.isEmpty ? 'Menghitung waktu...' : 'Menuju $_nextPrayerName', style: GoogleFonts.plusJakartaSans(fontSize: 14, color: Colors.white70, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Text(_countdown, style: GoogleFonts.plusJakartaSans(fontSize: 36, fontWeight: FontWeight.w800, color: Colors.white, height: 1.1)),
                  ])),
                  SizedBox(width: 80, height: 80, child: CustomPaint(
                    painter: _NextPrayerProgressPainter(progress: _progress),
                    child: const Center(child: Icon(Icons.access_time_rounded, color: Colors.white, size: 32)),
                  )),
                ]),
              ),
              const SizedBox(height: 24),

              // ─── Prayer Time List ───
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))]),
                child: Column(children: [
                  _prayerListItem('Imsak', selectedDay.imsak, Icons.brightness_3_outlined, _nextPrayerName == 'Imsak'),
                  _prayerListItem('Subuh', selectedDay.subuh, Icons.nights_stay_outlined, _nextPrayerName == 'Subuh'),
                  _prayerListItem('Terbit', selectedDay.terbit, Icons.wb_sunny_outlined, _nextPrayerName == 'Terbit'),
                  _prayerListItem('Dhuha', selectedDay.dhuha, Icons.wb_sunny_outlined, _nextPrayerName == 'Dhuha'),
                  _prayerListItem('Dzuhur', selectedDay.dzuhur, Icons.wb_sunny, _nextPrayerName == 'Dzuhur'),
                  _prayerListItem('Ashar', selectedDay.ashar, Icons.cloud_outlined, _nextPrayerName == 'Ashar'),
                  _prayerListItem('Maghrib', selectedDay.maghrib, Icons.wb_twilight, _nextPrayerName == 'Maghrib'),
                  _prayerListItem('Isya', selectedDay.isya, Icons.dark_mode_outlined, _nextPrayerName == 'Isya', isLast: true),
                ]),
              ),
            ]),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator(color: _teal)),
        error: (e, _) => Center(child: Text('Gagal memuat jadwal:\n$e', textAlign: TextAlign.center, style: GoogleFonts.plusJakartaSans(color: _muted))),
      ),
    );
  }

  Widget _prayerListItem(String name, String time, IconData icon, bool isActive, {bool isLast = false}) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(border: isLast ? null : const Border(bottom: BorderSide(color: _border))),
      child: Row(children: [
        Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: isActive ? _teal : const Color(0xFFEEF2F6), borderRadius: BorderRadius.circular(14),
          boxShadow: isActive ? [BoxShadow(color: _teal.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 2))] : []),
          child: Icon(icon, color: isActive ? Colors.white : _muted, size: 20)),
        const SizedBox(width: 16),
        Expanded(child: Text(name, style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: isActive ? FontWeight.w800 : FontWeight.w600, color: isActive ? _teal : _dark))),
        Text(time, style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w700, color: isActive ? _teal : _dark)),
        const SizedBox(width: 12),
        Icon(isActive ? Icons.notifications_active_rounded : Icons.notifications_none_rounded, color: isActive ? _teal : _muted, size: 20),
      ]),
    );
  }
}

class _NextPrayerProgressPainter extends CustomPainter {
  final double progress;
  _NextPrayerProgressPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2 - 4;
    canvas.drawArc(Rect.fromCircle(center: c, radius: r), -pi / 2, 2 * pi, false,
      Paint()..color = Colors.white.withValues(alpha: 0.2)..style = PaintingStyle.stroke..strokeWidth = 6..strokeCap = StrokeCap.round);
    canvas.drawArc(Rect.fromCircle(center: c, radius: r), -pi / 2, 2 * pi * progress, false,
      Paint()..color = Colors.white..style = PaintingStyle.stroke..strokeWidth = 6..strokeCap = StrokeCap.round);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
