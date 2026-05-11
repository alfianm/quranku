import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import '../../providers/providers.dart';
import 'surah_detail_screen.dart';
import 'qibla_screen.dart';
import 'tasbih_screen.dart';
import 'doa_screen.dart';
import 'asmaul_husna_screen.dart';
import 'zakat_calculator_screen.dart';
import 'khatam_screen.dart';
import 'calendar_screen.dart';
import 'hadith_arbain_screen.dart';
import 'bookmark_screen.dart';
import 'tuntunan_sholat_screen.dart';
import 'profile_screen.dart';
import 'dart:async';
import 'dart:math';

const _teal = Color(0xFF144B50);
const _tealLight = Color(0xFF266468);
const _bg = Color(0xFFF5F5F8);
const _cardBg = Color(0xFFEEF2F6);
const _border = Color(0xFFDDE3EA);
const _dark = Color(0xFF1E293B);
const _muted = Color(0xFF94A3B8);
const _gold = Color(0xFFD3A052);

class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});
  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen> {
  late Timer _clockTimer;
  DateTime _now = DateTime.now();
  String _timeH = '00';
  String _timeM = '00';
  String _timeS = '00';
  String _greeting = '';

  String _countdown = '00:00:00';
  String _nextPrayerName = '';
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _tick();
    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  void _tick() {
    final now = DateTime.now();
    setState(() {
      _now = now;
      _timeH = now.hour.toString().padLeft(2, '0');
      _timeM = now.minute.toString().padLeft(2, '0');
      _timeS = now.second.toString().padLeft(2, '0');
      if (now.hour < 4) { _greeting = 'Selamat Malam'; }
      else if (now.hour < 11) { _greeting = 'Selamat Pagi'; }
      else if (now.hour < 15) { _greeting = 'Selamat Siang'; }
      else if (now.hour < 18) { _greeting = 'Selamat Sore'; }
      else { _greeting = 'Selamat Malam'; }
    });
    
    // Update next prayer countdown
    _updatePrayerCountdown(now);
  }

  void _updatePrayerCountdown(DateTime now) {
    final todaySchedule = ref.read(todayPrayerProvider);
    if (todaySchedule == null) return;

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
  void dispose() { _clockTimer.cancel(); super.dispose(); }

  void _goToDetail(int n) {
    Navigator.push(context, PageRouteBuilder(
      pageBuilder: (_, __, ___) => SurahDetailScreen(nomorSurat: n),
      transitionsBuilder: (_, a, __, c) => SlideTransition(
        position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
        child: c,
      ),
      transitionDuration: const Duration(milliseconds: 300),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final lastRead = ref.watch(lastReadProvider);
    final location = ref.watch(locationProvider);
    final todayScheduleAsync = ref.watch(todayPrayerProvider);
    final monthScheduleAsync = ref.watch(monthlyPrayerScheduleProvider);

    return Scaffold(
      backgroundColor: _bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            // ─── Top Bar ───
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              _iconBtn(Icons.person_outline_rounded, onTap: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => ProfileScreen()));
              }),
              Column(children: [
                Text('QuranKu', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w800, color: _teal, letterSpacing: 0.5)),
                Text('بِسْمِ ٱللَّٰهِ', style: GoogleFonts.amiriQuran(fontSize: 12, color: _muted)),
              ]),
              _iconBtn(Icons.notifications_none_rounded, onTap: () {
                // TODO: Notifikasi
              }),
            ]),
            const SizedBox(height: 20),

            // ─── Greeting ───
            Container(
              width: double.infinity, padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [_tealLight, _teal], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: _teal.withValues(alpha: 0.25), blurRadius: 16, offset: const Offset(0, 6))],
              ),
              child: Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Assalamu\'alaikum 👋', style: GoogleFonts.plusJakartaSans(fontSize: 14, color: Colors.white70, fontWeight: FontWeight.w500)),
                  const SizedBox(height: 2),
                  Text(_greeting, style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                ])),
                Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(14)),
                  child: const Icon(Icons.mosque_rounded, color: Colors.white, size: 28)),
              ]),
            ),
            const SizedBox(height: 20),

            // ─── Location & Date ───
            _infoCard(child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Row(children: [
                    Container(width: 8, height: 8, decoration: BoxDecoration(color: location.isDetecting ? _muted : _teal, shape: BoxShape.circle, boxShadow: [BoxShadow(color: _teal.withValues(alpha: 0.4), blurRadius: 4)])),
                    const SizedBox(width: 8),
                    Expanded(
                      child: location.isDetecting
                        ? Text('Mendeteksi Lokasi...', style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600, color: _muted))
                        : Text('${location.kabkota}, ${location.provinsi}', style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600, color: _dark), overflow: TextOverflow.ellipsis),
                    ),
                  ]),
                ),
                const SizedBox(width: 8),
                monthScheduleAsync.when(
                  data: (data) => Text('${data.bulanNama} ${data.tahun}', style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w700, color: _teal)),
                  loading: () => const SizedBox(height: 14, width: 60, child: CircularProgressIndicator(strokeWidth: 2)),
                  error: (_, __) => Text('Gagal Muat', style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w700, color: _dark)),
                ),
              ]
            )),
            const SizedBox(height: 12),

            // ─── Clock + Countdown ───
            IntrinsicHeight(
              child: Row(children: [
                // Clock
                Expanded(child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))]),
                  child: Center(
                    child: SizedBox(width: 120, height: 120, child: CustomPaint(
                      painter: ClockPainter(color: _teal, time: _now),
                      child: Center(
                        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                          RichText(text: TextSpan(children: [
                            TextSpan(text: '$_timeH:', style: GoogleFonts.plusJakartaSans(fontSize: 32, fontWeight: FontWeight.w800, color: _dark, height: 1)),
                            TextSpan(text: _timeM, style: GoogleFonts.plusJakartaSans(fontSize: 32, fontWeight: FontWeight.w800, color: _teal, height: 1)),
                          ])),
                          const SizedBox(height: 4),
                          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                            Text(_timeS, style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700, color: _muted, letterSpacing: 1.5)),
                          ]),
                        ]),
                      ),
                    )),
                  ),
                )),
                const SizedBox(width: 12),
                // Countdown
                Expanded(child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))]),
                  child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                    SizedBox(width: 60, height: 60, child: CustomPaint(
                      painter: ArcProgressPainter(progress: _progress, color: _teal),
                      child: const Center(child: Icon(Icons.access_time_rounded, size: 24, color: _teal)),
                    )),
                    const SizedBox(height: 14),
                    Text('Menuju $_nextPrayerName', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: _muted, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 2),
                    Text(_countdown, style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800, color: _dark)),
                  ]),
                )),
              ]),
            ),
            const SizedBox(height: 20),

            // ─── Quick Features ───
            Column(children: [
              Row(children: [
                _featureBtn(Icons.menu_book_rounded, "Al-Qur'an", () => ref.read(bottomNavIndexProvider.notifier).setIndex(1)),
                const SizedBox(width: 12),
                _featureBtn(Icons.access_time_rounded, 'Jadwal', () => ref.read(bottomNavIndexProvider.notifier).setIndex(2)),
                const SizedBox(width: 12),
                _featureBtn(Icons.explore_outlined, 'Qiblat', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const QiblaScreen()));
                }),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                _featureBtn(Icons.touch_app_outlined, 'Tasbih', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const TasbihScreen()));
                }),
                const SizedBox(width: 12),
                _featureBtn(Icons.volunteer_activism_outlined, 'Doa', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const DoaScreen()));
                }),
                const SizedBox(width: 12),
                _featureBtn(Icons.auto_awesome_rounded, 'Asmaul', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const AsmaulHusnaScreen()));
                }),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                _featureBtn(Icons.calculate_outlined, 'Zakat', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const ZakatCalculatorScreen()));
                }),
                const SizedBox(width: 12),
                _featureBtn(Icons.bookmark_border_rounded, 'Bookmark', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const BookmarkScreen()));
                }),
                const SizedBox(width: 12),
                _featureBtn(Icons.flag_circle_rounded, 'Khatam', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const KhatamScreen()));
                }),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                _featureBtn(Icons.calendar_month_rounded, 'Kalender', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const CalendarScreen()));
                }),
                const SizedBox(width: 12),
                _featureBtn(Icons.menu_book_rounded, 'Hadits', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const HadithArbainScreen()));
                }),
                const SizedBox(width: 12),
                _featureBtn(Icons.accessibility_new_rounded, 'Sholat', () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => const TuntunanSholatScreen()));
                }),
              ]),
            ]),
            const SizedBox(height: 20),

            // ─── Prayer Times ───
            _sectionHeader('Waktu Shalat', 'Lihat Semua', onTap: () => ref.read(bottomNavIndexProvider.notifier).setIndex(2)),
            const SizedBox(height: 12),
            SizedBox(
              height: 92, 
              child: todayScheduleAsync != null ? ListView(
                scrollDirection: Axis.horizontal, 
                children: [
                  _prayerCard('Subuh', todayScheduleAsync.subuh, Icons.nights_stay_outlined, _nextPrayerName == 'Subuh'),
                  _prayerCard('Terbit', todayScheduleAsync.terbit, Icons.wb_sunny_outlined, _nextPrayerName == 'Terbit'),
                  _prayerCard('Dzuhur', todayScheduleAsync.dzuhur, Icons.wb_sunny, _nextPrayerName == 'Dzuhur'),
                  _prayerCard('Ashar', todayScheduleAsync.ashar, Icons.cloud_outlined, _nextPrayerName == 'Ashar'),
                  _prayerCard('Maghrib', todayScheduleAsync.maghrib, Icons.wb_twilight, _nextPrayerName == 'Maghrib'),
                  _prayerCard('Isya', todayScheduleAsync.isya, Icons.dark_mode_outlined, _nextPrayerName == 'Isya'),
                ]
              ) : const Center(child: CircularProgressIndicator(color: _teal)),
            ),
            const SizedBox(height: 24),

            // ─── Prayer Tracker ───
            Consumer(
              builder: (context, ref, child) {
                final tracker = ref.watch(prayerTrackerProvider);
                final completedCount = tracker.values.where((v) => v).length;
                final pct = completedCount / 5;

                return Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24),
                    boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))]),
                  child: Column(children: [
                    _sectionHeader('Tracker Shalat', 'Detail', onTap: () => ref.read(bottomNavIndexProvider.notifier).setIndex(2)),
                    const SizedBox(height: 6),
                    LinearPercentIndicator(lineHeight: 6, percent: pct, backgroundColor: _cardBg, progressColor: pct == 1.0 ? _gold : _teal, barRadius: const Radius.circular(3), padding: EdgeInsets.zero, animation: true),
                    const SizedBox(height: 4),
                    Align(alignment: Alignment.centerRight, child: Text('$completedCount dari 5 shalat', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: _muted))),
                    const SizedBox(height: 14),
                    Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                      _trackerItem(ref, 'Subuh', tracker['Subuh'] ?? false),
                      _trackerItem(ref, 'Dzuhur', tracker['Dzuhur'] ?? false),
                      _trackerItem(ref, 'Ashar', tracker['Ashar'] ?? false),
                      _trackerItem(ref, 'Maghrib', tracker['Maghrib'] ?? false),
                      _trackerItem(ref, 'Isya', tracker['Isya'] ?? false),
                    ]),
                  ]),
                );
              }
            ),
            const SizedBox(height: 24),

            // ─── Continue Reading ───
            GestureDetector(
              onTap: () {
                if (lastRead != null) { _goToDetail(lastRead.surahNumber); }
                else { ref.read(bottomNavIndexProvider.notifier).setIndex(1); }
              },
              child: Container(
                width: double.infinity, padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(colors: [_tealLight, _teal], begin: Alignment.topLeft, end: Alignment.bottomRight),
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [BoxShadow(color: _teal.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 8))],
                ),
                child: Row(children: [
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Row(children: [
                      Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(8)),
                        child: Text(lastRead != null ? '📖 Lanjutkan' : '📖 Mulai', style: GoogleFonts.plusJakartaSans(fontSize: 11, color: Colors.white70, fontWeight: FontWeight.w600))),
                    ]),
                    const SizedBox(height: 8),
                    Text(lastRead != null ? lastRead.surahNameLatin : 'Buka Al-Qur\'an',
                      style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w700, color: Colors.white)),
                    if (lastRead != null) ...[
                      const SizedBox(height: 4),
                      Text('Surah ${lastRead.surahNumber} • Ayat ${lastRead.ayahNumber}', style: GoogleFonts.plusJakartaSans(fontSize: 13, color: Colors.white60)),
                    ],
                  ])),
                  Container(padding: const EdgeInsets.all(14), decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(16)),
                    child: const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 24)),
                ]),
              ),
            ),
            const SizedBox(height: 24),

            // ─── Goal Card ───
            _buildGoalCard(),
          ]),
        ),
      ),
    );
  }

  // ─── Helpers ───

  Widget _iconBtn(IconData icon, {VoidCallback? onTap}) => GestureDetector(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.all(10), 
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]), 
      child: Icon(icon, color: _teal, size: 20)
    ),
  );

  Widget _infoCard({required Widget child}) => Container(width: double.infinity, padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))]), child: child);

  Widget _sectionHeader(String title, String action, {VoidCallback? onTap}) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Text(title, style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w700, color: _dark)),
      GestureDetector(onTap: onTap, child: Text(action, style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600, color: _teal))),
    ],
  );

  Widget _featureBtn(IconData icon, String label, VoidCallback onTap) => Expanded(
    child: GestureDetector(
      onTap: onTap,
      child: Container(padding: const EdgeInsets.symmetric(vertical: 14), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
        child: Column(children: [
          Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: _teal.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)), child: Icon(icon, color: _teal, size: 22)),
          const SizedBox(height: 8),
          Text(label, style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w600, color: _dark), textAlign: TextAlign.center),
        ]),
      ),
    ),
  );

  Widget _prayerCard(String name, String time, IconData icon, bool active) => Container(
    width: 88, margin: const EdgeInsets.only(right: 10), padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
    decoration: BoxDecoration(color: active ? _teal : Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: active ? [BoxShadow(color: _teal.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4))] : [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 8)]),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, color: active ? Colors.white : _muted, size: 22), const SizedBox(height: 6),
      Text(name, style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w600, color: active ? Colors.white : _dark)),
      Text(time, style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w700, color: active ? const Color(0xFFFCD34D) : _teal)),
    ]),
  );

  Widget _trackerItem(WidgetRef ref, String name, bool done) => GestureDetector(
    onTap: () {
      ref.read(prayerTrackerProvider.notifier).togglePrayer(name);
    },
    child: Column(children: [
      Container(width: 44, height: 44, decoration: BoxDecoration(shape: BoxShape.circle, color: done ? _teal : Colors.white, border: Border.all(color: done ? _teal : _border, width: 2), boxShadow: done ? [BoxShadow(color: _teal.withValues(alpha: 0.3), blurRadius: 8)] : []),
        child: done ? const Icon(Icons.check_rounded, color: Colors.white, size: 20) : null),
      const SizedBox(height: 6), Text(name, style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w600, color: done ? _teal : _muted)),
    ]),
  );

  Widget _buildGoalCard() {
    final goals = ref.watch(dailyGoalProvider);
    final completed = goals.where((g) => g.isCompleted).length;
    final total = goals.length;
    final pct = total == 0 ? 0.0 : completed / total;

    return Container(
      padding: const EdgeInsets.all(24), 
      decoration: BoxDecoration(
        color: Colors.white, 
        borderRadius: BorderRadius.circular(24), 
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4))]
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text("Target Hari Ini", style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800, color: _dark)),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), 
            decoration: BoxDecoration(color: pct == 1.0 ? _gold : _teal, borderRadius: BorderRadius.circular(12)), 
            child: Text("${(pct * 100).toInt()}%", style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w700, color: Colors.white))
          ),
        ]),
        const SizedBox(height: 8), 
        Text(pct == 1.0 ? 'Alhamdulillah, target selesai!' : 'Selesaikan checklist ibadah hari ini', style: GoogleFonts.plusJakartaSans(fontSize: 14, color: _muted, fontWeight: FontWeight.w500)),
        const SizedBox(height: 20), 
        Text("$completed dari $total Tugas", style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700, color: _dark)),
        const SizedBox(height: 12), 
        LinearPercentIndicator(lineHeight: 14, percent: pct, backgroundColor: _cardBg, progressColor: pct == 1.0 ? _gold : _teal, barRadius: const Radius.circular(7), padding: EdgeInsets.zero, animation: true),
        const SizedBox(height: 24), 
        SizedBox(
          width: double.infinity, 
          child: ElevatedButton(
            onPressed: () => _showChecklistBottomSheet(context), 
            style: ElevatedButton.styleFrom(
              backgroundColor: pct == 1.0 ? _gold : _teal, 
              foregroundColor: Colors.white, 
              elevation: 0, 
              padding: const EdgeInsets.symmetric(vertical: 16), 
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))
            ), 
            child: Text('Lihat Checklist', style: GoogleFonts.plusJakartaSans(fontSize: 15, fontWeight: FontWeight.w700))
          )
        ),
      ]),
    );
  }

  void _showChecklistBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.75,
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          ),
          child: Column(
            children: [
              const SizedBox(height: 12),
              Container(width: 48, height: 6, decoration: BoxDecoration(color: const Color(0xFFE2E8F0), borderRadius: BorderRadius.circular(3))),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Target Hari Ini', style: GoogleFonts.plusJakartaSans(fontSize: 22, fontWeight: FontWeight.w800, color: _dark)),
                        const SizedBox(height: 4),
                        Text('Jadilah versi terbaik dirimu', style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w500, color: _muted)),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(color: _teal.withValues(alpha: 0.1), shape: BoxShape.circle),
                      child: const Icon(Icons.stars_rounded, color: _teal, size: 28),
                    )
                  ],
                ),
              ),
              const SizedBox(height: 16),
              const Divider(color: _border),
              Expanded(
                child: Consumer(
                  builder: (context, ref, child) {
                    final goals = ref.watch(dailyGoalProvider);
                    return ListView.builder(
                      padding: const EdgeInsets.fromLTRB(20, 10, 20, 40),
                      itemCount: goals.length,
                      itemBuilder: (context, index) {
                        final goal = goals[index];
                        IconData icon;
                        switch (goal.iconType) {
                          case 'quran': icon = Icons.menu_book_rounded; break;
                          case 'sunnah': icon = Icons.nights_stay_rounded; break;
                          case 'dzikir': icon = Icons.touch_app_rounded; break;
                          case 'infaq': icon = Icons.volunteer_activism_rounded; break;
                          default: icon = Icons.star_rounded;
                        }

                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          decoration: BoxDecoration(
                            color: goal.isCompleted ? _teal.withValues(alpha: 0.05) : Colors.white,
                            border: Border.all(color: goal.isCompleted ? _teal.withValues(alpha: 0.3) : _border),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: ListTile(
                            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                            leading: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: goal.isCompleted ? _teal : _cardBg,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(icon, color: goal.isCompleted ? Colors.white : _muted, size: 24),
                            ),
                            title: Text(
                              goal.title,
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: goal.isCompleted ? _teal : _dark,
                                decoration: goal.isCompleted ? TextDecoration.lineThrough : null,
                              ),
                            ),
                            subtitle: Text(
                              goal.subtitle,
                              style: GoogleFonts.plusJakartaSans(fontSize: 13, color: _muted),
                            ),
                            trailing: GestureDetector(
                              onTap: () {
                                ref.read(dailyGoalProvider.notifier).toggleGoal(goal.id);
                              },
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: goal.isCompleted ? _teal : Colors.transparent,
                                  border: Border.all(
                                    color: goal.isCompleted ? _teal : _muted.withValues(alpha: 0.5),
                                    width: 2,
                                  ),
                                ),
                                child: goal.isCompleted ? const Icon(Icons.check_rounded, color: Colors.white, size: 20) : null,
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ─── Custom Painters ───

class ClockPainter extends CustomPainter {
  final Color color;
  final DateTime time;
  ClockPainter({required this.color, required this.time});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // Draw outer dotted circle
    final dotPaint = Paint()..color = color.withValues(alpha: 0.2)..style = PaintingStyle.stroke..strokeWidth = 2;
    const dashCount = 60;
    for (int i = 0; i < dashCount; i++) {
      final angle = (2 * pi / dashCount) * i;
      if (i % 2 == 0) {
        canvas.drawLine(
          Offset(center.dx + (radius - 2) * cos(angle), center.dy + (radius - 2) * sin(angle)), 
          Offset(center.dx + (radius - 2) * cos((2 * pi / dashCount) * (i + 1)), center.dy + (radius - 2) * sin((2 * pi / dashCount) * (i + 1))), 
          dotPaint
        );
      }
    }

    // Draw analog hands
    final secAngle = (time.second * 6) * pi / 180;
    final minAngle = (time.minute * 6 + time.second * 0.1) * pi / 180;
    final hourAngle = ((time.hour % 12) * 30 + time.minute * 0.5) * pi / 180;

    final secOffset = Offset(center.dx + (radius * 0.8) * cos(secAngle - pi / 2), center.dy + (radius * 0.8) * sin(secAngle - pi / 2));
    final minOffset = Offset(center.dx + (radius * 0.75) * cos(minAngle - pi / 2), center.dy + (radius * 0.75) * sin(minAngle - pi / 2));
    final hourOffset = Offset(center.dx + (radius * 0.5) * cos(hourAngle - pi / 2), center.dy + (radius * 0.5) * sin(hourAngle - pi / 2));

    final hourPaint = Paint()..color = color.withValues(alpha: 0.1)..style = PaintingStyle.stroke..strokeWidth = 10..strokeCap = StrokeCap.round;
    canvas.drawLine(center, hourOffset, hourPaint);

    final minPaint = Paint()..color = color.withValues(alpha: 0.1)..style = PaintingStyle.stroke..strokeWidth = 6..strokeCap = StrokeCap.round;
    canvas.drawLine(center, minOffset, minPaint);

    final secPaint = Paint()..color = const Color(0xFFD3A052).withValues(alpha: 0.3)..style = PaintingStyle.stroke..strokeWidth = 2..strokeCap = StrokeCap.round;
    canvas.drawLine(center, secOffset, secPaint);

    final dotCenter = Paint()..color = color.withValues(alpha: 0.3)..style = PaintingStyle.fill;
    canvas.drawCircle(center, 6, dotCenter);
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

class ArcProgressPainter extends CustomPainter {
  final double progress;
  final Color color;
  ArcProgressPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2 - 4;
    canvas.drawArc(Rect.fromCircle(center: c, radius: r), -pi / 2, 2 * pi, false, Paint()..color = color.withValues(alpha: 0.1)..style = PaintingStyle.stroke..strokeWidth = 4..strokeCap = StrokeCap.round);
    canvas.drawArc(Rect.fromCircle(center: c, radius: r), -pi / 2, 2 * pi * progress, false, Paint()..color = color..style = PaintingStyle.stroke..strokeWidth = 4..strokeCap = StrokeCap.round);
  }
  @override bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
