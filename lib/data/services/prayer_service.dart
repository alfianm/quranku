import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/prayer_schedule.dart';

class PrayerService {
  static const String baseUrl = 'https://equran.id/api/v2';

  Future<PrayerSchedule> getMonthlySchedule({
    required String provinsi,
    required String kabkota,
    required int bulan,
    required int tahun,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/shalat'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'provinsi': provinsi,
        'kabkota': kabkota,
        'bulan': bulan,
        'tahun': tahun,
      }),
    );

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      if (jsonData['code'] == 200 && jsonData['data'] != null) {
        return PrayerSchedule.fromJson(jsonData['data']);
      } else {
        throw Exception(jsonData['message'] ?? 'Gagal mengambil jadwal shalat');
      }
    } else {
      throw Exception('Gagal menghubungi server (Status: ${response.statusCode})');
    }
  }
}
