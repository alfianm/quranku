class DailyGoal {
  final String id;
  final String title;
  final String subtitle;
  final bool isCompleted;
  final String iconType;

  DailyGoal({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.isCompleted,
    required this.iconType,
  });

  DailyGoal copyWith({
    String? id,
    String? title,
    String? subtitle,
    bool? isCompleted,
    String? iconType,
  }) {
    return DailyGoal(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      isCompleted: isCompleted ?? this.isCompleted,
      iconType: iconType ?? this.iconType,
    );
  }

  factory DailyGoal.fromJson(Map<String, dynamic> json) {
    return DailyGoal(
      id: json['id'],
      title: json['title'],
      subtitle: json['subtitle'],
      isCompleted: json['isCompleted'],
      iconType: json['iconType'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'isCompleted': isCompleted,
      'iconType': iconType,
    };
  }
}
