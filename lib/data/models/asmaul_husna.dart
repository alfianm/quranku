class AsmaulHusna {
  final int number;
  final String name;
  final String transliteration;
  final String meaningEn;

  AsmaulHusna({
    required this.number,
    required this.name,
    required this.transliteration,
    required this.meaningEn,
  });

  factory AsmaulHusna.fromJson(Map<String, dynamic> json) {
    return AsmaulHusna(
      number: json['number'],
      name: json['name'],
      transliteration: json['transliteration'],
      meaningEn: json['en']['meaning'],
    );
  }
}
