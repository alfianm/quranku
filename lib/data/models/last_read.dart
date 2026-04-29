/// Model for storing last read position
class LastRead {
  final int surahNumber;
  final String surahNameLatin;
  final String surahNameArabic;
  final int ayahNumber;
  final DateTime timestamp;

  const LastRead({
    required this.surahNumber,
    required this.surahNameLatin,
    required this.surahNameArabic,
    required this.ayahNumber,
    required this.timestamp,
  });

  factory LastRead.fromJson(Map<String, dynamic> json) {
    return LastRead(
      surahNumber: json['surahNumber'] as int,
      surahNameLatin: json['surahNameLatin'] as String,
      surahNameArabic: json['surahNameArabic'] as String,
      ayahNumber: json['ayahNumber'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'surahNumber': surahNumber,
      'surahNameLatin': surahNameLatin,
      'surahNameArabic': surahNameArabic,
      'ayahNumber': ayahNumber,
      'timestamp': timestamp.toIso8601String(),
    };
  }
}
