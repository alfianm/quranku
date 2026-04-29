import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import '../../providers/providers.dart';
import '../../providers/calendar_provider.dart';

class CalendarScreen extends ConsumerStatefulWidget {
  const CalendarScreen({super.key});

  @override
  ConsumerState<CalendarScreen> createState() => _CalendarScreenState();
}

class _CalendarScreenState extends ConsumerState<CalendarScreen> {
  static const _teal = Color(0xFF144B50);
  static const _bg = Color(0xFFF5F5F8);
  
  static const Map<String, String> _hijriMonthsId = {
    'Muharram': 'Muharram',
    'Safar': 'Safar',
    'Rabi\' al-awwal': 'Rabiul Awal',
    'Rabi\' al-thani': 'Rabiul Akhir',
    'Jumada al-awwal': 'Jumadil Awal',
    'Jumada al-thani': 'Jumadil Akhir',
    'Rajab': 'Rajab',
    'Sha\'ban': 'Sya\'ban',
    'Ramadan': 'Ramadhan',
    'Shawwal': 'Syawal',
    'Dhu al-Qi\'dah': 'Dzulqa\'dah',
    'Dhu al-Hijjah': 'Dzulhijjah',
  };

  late DateTime _currentDate;
  
  @override
  void initState() {
    super.initState();
    _currentDate = DateTime(DateTime.now().year, DateTime.now().month, 1);
  }

  void _previousMonth() {
    setState(() {
      _currentDate = DateTime(_currentDate.year, _currentDate.month - 1, 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _currentDate = DateTime(_currentDate.year, _currentDate.month + 1, 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    final calendarAsync = ref.watch(calendarMonthProvider(_currentDate));

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.arrow_back_ios_rounded, color: _teal, size: 18),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Kalender Hijriah', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
      ),
      body: calendarAsync.when(
        data: (days) {
          final firstDayWeekday = days.first.gregorianDate.weekday;
          final offset = firstDayWeekday - 1; 

          final List<Map<String, dynamic>> events = [];
          for (var day in days) {
            final hMonthId = _hijriMonthsId[day.hijriMonth] ?? day.hijriMonth;
            for (var holiday in day.holidays) {
              events.add({'date': day.gregorianDate, 'hijri': '${day.hijriDay} $hMonthId', 'name': holiday, 'type': 'holiday'});
            }
            final hDay = int.tryParse(day.hijriDay) ?? 0;
            if (hDay >= 13 && hDay <= 15) {
              events.add({'date': day.gregorianDate, 'hijri': '${day.hijriDay} $hMonthId', 'name': 'Puasa Ayyamul Bidh', 'type': 'sunnah'});
            }
          }
          
          final firstMonthId = _hijriMonthsId[days.first.hijriMonth] ?? days.first.hijriMonth;
          final lastMonthId = _hijriMonthsId[days.last.hijriMonth] ?? days.last.hijriMonth;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ─── Month Navigation ───
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      IconButton(icon: const Icon(Icons.chevron_left_rounded, color: _teal), onPressed: _previousMonth),
                      Column(
                        children: [
                          Text(DateFormat('MMMM yyyy', 'id_ID').format(_currentDate), style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w800, color: _teal)),
                          Text(firstMonthId == lastMonthId ? '$firstMonthId ${days.first.hijriYear}' : '$firstMonthId - $lastMonthId ${days.first.hijriYear}', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                      IconButton(icon: const Icon(Icons.chevron_right_rounded, color: _teal), onPressed: _nextMonth),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // ─── Calendar Grid ───
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha:0.03), blurRadius: 10, offset: const Offset(0, 4))]),
                  child: Column(
                    children: [
                      // Weekday Headers (Sen, Sel, Rab, etc)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: ['Sen', 'Sel', 'Rab', 'Kam', 'Jum', 'Sab', 'Min'].map((day) => 
                          Expanded(child: Center(child: Text(day, style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w700, color: day == 'Min' || day == 'Jum' ? _teal : Colors.grey))))
                        ).toList(),
                      ),
                      const SizedBox(height: 12),
                      // Grid
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: days.length + offset,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 7, mainAxisSpacing: 8, crossAxisSpacing: 8, childAspectRatio: 0.8),
                        itemBuilder: (context, index) {
                          if (index < offset) return const SizedBox();
                          final day = days[index - offset];
                          final isToday = day.gregorianDate.day == DateTime.now().day && day.gregorianDate.month == DateTime.now().month && day.gregorianDate.year == DateTime.now().year;
                          final hDay = int.tryParse(day.hijriDay) ?? 0;
                          final isAyyamulBidh = hDay >= 13 && hDay <= 15;
                          final hasHoliday = day.holidays.isNotEmpty;
                          final isSunnahFast = day.gregorianDate.weekday == 1 || day.gregorianDate.weekday == 4;

                          return InkWell(
                            onTap: () {
                              final hMonthId = _hijriMonthsId[day.hijriMonth] ?? day.hijriMonth;
                              final dateStr = DateFormat('dd MMMM yyyy', 'id_ID').format(day.gregorianDate);
                              
                              List<String> dayEvents = [];
                              if (hasHoliday) dayEvents.addAll(day.holidays.map((e) => e.toString()));
                              if (isAyyamulBidh) dayEvents.add('Puasa Ayyamul Bidh');
                              if (isSunnahFast) dayEvents.add('Puasa Sunnah ${day.gregorianDate.weekday == 1 ? 'Senin' : 'Kamis'}');
                              
                              showDialog(
                                context: context,
                                builder: (_) => AlertDialog(
                                  backgroundColor: Colors.white,
                                  title: Text(dateStr, style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, fontSize: 16)),
                                  content: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text('${day.hijriDay} $hMonthId ${day.hijriYear}', style: GoogleFonts.plusJakartaSans(color: _teal, fontWeight: FontWeight.w600)),
                                      const SizedBox(height: 16),
                                      if (dayEvents.isEmpty)
                                        Text('Tidak ada jadwal penting hari ini.', style: GoogleFonts.plusJakartaSans(color: Colors.grey, fontSize: 14))
                                      else
                                        ...dayEvents.map((e) => Padding(
                                          padding: const EdgeInsets.only(bottom: 8),
                                          child: Row(
                                            children: [
                                              const Icon(Icons.circle, size: 8, color: _teal),
                                              const SizedBox(width: 8),
                                              Expanded(child: Text(e, style: GoogleFonts.plusJakartaSans(fontSize: 14))),
                                            ],
                                          ),
                                        )),
                                    ],
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: Text('Tutup', style: GoogleFonts.plusJakartaSans(color: _teal, fontWeight: FontWeight.w600)),
                                    )
                                  ],
                                ),
                              );
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: isToday ? _teal : (isAyyamulBidh || hasHoliday ? _teal.withValues(alpha:0.05) : Colors.transparent),
                                borderRadius: BorderRadius.circular(12),
                                border: isToday ? null : Border.all(color: const Color(0xFFEEF2F6)),
                              ),
                              child: Stack(
                                children: [
                                  Center(
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Text(day.gregorianDay, style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700, color: isToday ? Colors.white : const Color(0xFF1E293B))),
                                        const SizedBox(height: 2),
                                        Text(day.hijriDay, style: GoogleFonts.plusJakartaSans(fontSize: 10, fontWeight: FontWeight.w600, color: isToday ? Colors.white70 : _teal)),
                                      ],
                                    ),
                                  ),
                                  // Indicator dots
                                  Positioned(
                                    bottom: 4,
                                    left: 0, right: 0,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        if (hasHoliday) Container(margin: const EdgeInsets.symmetric(horizontal: 1), width: 4, height: 4, decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle)),
                                        if (isAyyamulBidh) Container(margin: const EdgeInsets.symmetric(horizontal: 1), width: 4, height: 4, decoration: const BoxDecoration(color: Color(0xFFD3A052), shape: BoxShape.circle)),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // ─── Events & Fasts List ───
                Text('Jadwal Penting & Puasa', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800, color: const Color(0xFF1E293B))),
                const SizedBox(height: 12),
                if (events.isEmpty)
                  Text('Tidak ada hari besar di bulan ini.', style: GoogleFonts.plusJakartaSans(color: Colors.grey))
                else
                  ...events.map((event) => Container(
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFEEF2F6))),
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(color: event['type'] == 'holiday' ? Colors.red.withValues(alpha:0.1) : const Color(0xFFD3A052).withValues(alpha:0.1), borderRadius: BorderRadius.circular(12)),
                          child: Icon(event['type'] == 'holiday' ? Icons.event_available_rounded : Icons.wb_sunny_outlined, color: event['type'] == 'holiday' ? Colors.red : const Color(0xFFD3A052), size: 20),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(event['name'], style: GoogleFonts.plusJakartaSans(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
                              const SizedBox(height: 2),
                              Text('${DateFormat('dd MMMM yyyy', 'id_ID').format(event['date'])} • ${event['hijri']}', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: Colors.grey)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )),
                const SizedBox(height: 10),
                // Monday Thursday Info
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(color: _teal.withOpacity(0.05), borderRadius: BorderRadius.circular(16), border: Border.all(color: _teal.withOpacity(0.1))),
                  child: Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, color: _teal, size: 20),
                      const SizedBox(width: 14),
                      Expanded(child: Text('Puasa Sunnah Senin & Kamis berlaku setiap minggu di hari Senin dan Kamis.', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: _teal))),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator(color: _teal)),
        error: (err, _) => Center(child: Text('Error: $err', style: GoogleFonts.plusJakartaSans(color: Colors.red))),
      ),
    );
  }
}
