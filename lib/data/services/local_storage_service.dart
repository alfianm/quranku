import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/last_read.dart';
import '../models/daily_goal.dart';
import '../models/khatam_target.dart';

/// Service for persisting last read position & bookmarks
class LocalStorageService {
  static const String _lastReadKey = 'last_read';
  static const String _bookmarksKey = 'bookmarks';
  static const String _dailyGoalKey = 'daily_goals';
  static const String _dailyGoalDateKey = 'daily_goals_date';
  static const String _prayerTrackerKey = 'prayer_tracker';
  static const String _khatamTargetKey = 'khatam_target';

  final SharedPreferences _prefs;

  LocalStorageService(this._prefs);

  // ─── Khatam Target ───

  Future<void> saveKhatamTarget(KhatamTarget target) async {
    final json = jsonEncode(target.toJson());
    await _prefs.setString(_khatamTargetKey, json);
  }

  KhatamTarget? getKhatamTarget() {
    final jsonString = _prefs.getString(_khatamTargetKey);
    if (jsonString == null) return null;
    try {
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      return KhatamTarget.fromJson(map);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearKhatamTarget() async {
    await _prefs.remove(_khatamTargetKey);
  }

  // ─── Last Read ───

  Future<void> saveLastRead(LastRead lastRead) async {
    final json = jsonEncode(lastRead.toJson());
    await _prefs.setString(_lastReadKey, json);
  }

  LastRead? getLastRead() {
    final jsonString = _prefs.getString(_lastReadKey);
    if (jsonString == null) return null;
    try {
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      return LastRead.fromJson(map);
    } catch (_) {
      return null;
    }
  }

  Future<void> clearLastRead() async {
    await _prefs.remove(_lastReadKey);
  }

  // ─── Bookmarks ───

  Future<void> addBookmark(LastRead bookmark) async {
    final bookmarks = getBookmarks();
    // Remove existing bookmark for same surah+ayah
    bookmarks.removeWhere((b) =>
        b.surahNumber == bookmark.surahNumber &&
        b.ayahNumber == bookmark.ayahNumber);
    bookmarks.insert(0, bookmark);
    await _saveBookmarks(bookmarks);
  }

  Future<void> removeBookmark(int surahNumber, int ayahNumber) async {
    final bookmarks = getBookmarks();
    bookmarks.removeWhere((b) =>
        b.surahNumber == surahNumber && b.ayahNumber == ayahNumber);
    await _saveBookmarks(bookmarks);
  }

  bool isBookmarked(int surahNumber, int ayahNumber) {
    return getBookmarks().any((b) =>
        b.surahNumber == surahNumber && b.ayahNumber == ayahNumber);
  }

  List<LastRead> getBookmarks() {
    final jsonString = _prefs.getString(_bookmarksKey);
    if (jsonString == null) return [];
    try {
      final list = jsonDecode(jsonString) as List<dynamic>;
      return list
          .map((item) => LastRead.fromJson(item as Map<String, dynamic>))
          .toList();
    } catch (_) {
      return [];
    }
  }

  Future<void> _saveBookmarks(List<LastRead> bookmarks) async {
    final json = jsonEncode(bookmarks.map((b) => b.toJson()).toList());
    await _prefs.setString(_bookmarksKey, json);
  }

  // ─── Daily Goals ───

  List<DailyGoal>? getDailyGoals() {
    final storedDate = _prefs.getString(_dailyGoalDateKey);
    final today = DateTime.now().toIso8601String().split('T')[0];

    // If the stored date is different from today, return null to force reset
    if (storedDate != today) {
      return null;
    }

    final jsonString = _prefs.getString(_dailyGoalKey);
    if (jsonString == null) return null;
    try {
      final list = jsonDecode(jsonString) as List<dynamic>;
      return list.map((item) => DailyGoal.fromJson(item as Map<String, dynamic>)).toList();
    } catch (_) {
      return null;
    }
  }

  Future<void> saveDailyGoals(List<DailyGoal> goals) async {
    final today = DateTime.now().toIso8601String().split('T')[0];
    final json = jsonEncode(goals.map((g) => g.toJson()).toList());
    
    await _prefs.setString(_dailyGoalDateKey, today);
    await _prefs.setString(_dailyGoalKey, json);
  }

  // ─── Prayer Tracker ───

  Map<String, bool> getPrayerTracker() {
    final storedDate = _prefs.getString(_dailyGoalDateKey);
    final today = DateTime.now().toIso8601String().split('T')[0];

    // Reset if date is different
    if (storedDate != today) {
      return {'Subuh': false, 'Dzuhur': false, 'Ashar': false, 'Maghrib': false, 'Isya': false};
    }

    final jsonString = _prefs.getString(_prayerTrackerKey);
    if (jsonString == null) {
      return {'Subuh': false, 'Dzuhur': false, 'Ashar': false, 'Maghrib': false, 'Isya': false};
    }
    try {
      final map = jsonDecode(jsonString) as Map<String, dynamic>;
      return map.map((key, value) => MapEntry(key, value as bool));
    } catch (_) {
      return {'Subuh': false, 'Dzuhur': false, 'Ashar': false, 'Maghrib': false, 'Isya': false};
    }
  }

  Future<void> savePrayerTracker(Map<String, bool> tracker) async {
    final today = DateTime.now().toIso8601String().split('T')[0];
    final json = jsonEncode(tracker);
    
    await _prefs.setString(_dailyGoalDateKey, today);
    await _prefs.setString(_prayerTrackerKey, json);
  }
}
