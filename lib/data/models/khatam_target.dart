class KhatamTarget {
  final DateTime startDate;
  final int targetDays;
  final int currentPages;
  final int totalPages = 604; // Standard Uthmani Quran pages

  KhatamTarget({
    required this.startDate,
    required this.targetDays,
    this.currentPages = 0,
  });

  factory KhatamTarget.fromJson(Map<String, dynamic> json) => KhatamTarget(
    startDate: DateTime.parse(json['start_date']),
    targetDays: json['target_days'],
    currentPages: json['current_pages'],
  );

  Map<String, dynamic> toJson() => {
    'start_date': startDate.toIso8601String(),
    'target_days': targetDays,
    'current_pages': currentPages,
  };

  KhatamTarget copyWith({
    DateTime? startDate,
    int? targetDays,
    int? currentPages,
  }) {
    return KhatamTarget(
      startDate: startDate ?? this.startDate,
      targetDays: targetDays ?? this.targetDays,
      currentPages: currentPages ?? this.currentPages,
    );
  }
}
