class MockServices {
  // Mock Prayer Times
  static Future<Map<String, String>> getTodayPrayerTimes() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return {
      'Fajr': '04:30',
      'Dhuhr': '11:55',
      'Asr': '15:10',
      'Maghrib': '17:54',
      'Isha': '19:08',
    };
  }

  // Mock Daily Goal
  static Future<Map<String, dynamic>> getDailyGoal() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return {
      'title': 'Complete the daily activity checklist',
      'completed': 8,
      'total': 24,
    };
  }
}
