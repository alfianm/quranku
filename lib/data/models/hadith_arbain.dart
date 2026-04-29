class HadithArbain {
  final int no;
  final String judul;
  final String arab;
  final String indo;

  HadithArbain({
    required this.no,
    required this.judul,
    required this.arab,
    required this.indo,
  });

  factory HadithArbain.fromJson(Map<String, dynamic> json) {
    return HadithArbain(
      no: int.tryParse(json['no'].toString()) ?? 0,
      judul: json['judul'] ?? '',
      arab: json['arab'] ?? '',
      indo: json['indo'] ?? '',
    );
  }
}
