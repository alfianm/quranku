import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;

class HijriDay {
  final DateTime gregorianDate;
  final String gregorianDay;
  final String hijriDay;
  final String hijriMonth;
  final String hijriYear;
  final List<String> holidays;

  HijriDay({
    required this.gregorianDate,
    required this.gregorianDay,
    required this.hijriDay,
    required this.hijriMonth,
    required this.hijriYear,
    required this.holidays,
  });

  factory HijriDay.fromJson(Map<String, dynamic> json) {
    return HijriDay(
      gregorianDate: DateTime.parse(json['gregorian']['date'].toString().split('-').reversed.join('-')), // API returns DD-MM-YYYY
      gregorianDay: json['gregorian']['day'],
      hijriDay: json['hijri']['day'],
      hijriMonth: json['hijri']['month']['en'],
      hijriYear: json['hijri']['year'],
      holidays: (json['hijri']['holidays'] as List).map((e) => e.toString()).toList(),
    );
  }
}

final calendarMonthProvider = FutureProvider.family<List<HijriDay>, DateTime>((ref, date) async {
  final month = date.month;
  final year = date.year;
  
  final response = await http.get(Uri.parse('https://api.aladhan.com/v1/gToHCalendar/$month/$year'));
  
  if (response.statusCode == 200) {
    final data = json.decode(response.body)['data'] as List;
    // The API might return parsing errors for some dates if format is weird, we parse safely
    return data.map((item) {
      final gDateStr = item['gregorian']['date'] as String; // "24-04-2026"
      final parts = gDateStr.split('-');
      final parsedDate = DateTime(int.parse(parts[2]), int.parse(parts[1]), int.parse(parts[0]));
      
      return HijriDay(
        gregorianDate: parsedDate,
        gregorianDay: item['gregorian']['day'],
        hijriDay: item['hijri']['day'],
        hijriMonth: item['hijri']['month']['en'],
        hijriYear: item['hijri']['year'],
        holidays: (item['hijri']['holidays'] as List).map((e) => e.toString()).toList(),
      );
    }).toList();
  } else {
    throw Exception('Gagal memuat kalender Hijriah');
  }
});
