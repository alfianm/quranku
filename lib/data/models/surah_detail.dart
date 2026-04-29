import 'surah.dart';
import 'ayah.dart';

/// Full surah detail including its ayahs
class SurahDetail {
  final Surah surah;
  final List<Ayah> ayat;
  final Surah? suratSelanjutnya;
  final Surah? suratSebelumnya;

  const SurahDetail({
    required this.surah,
    required this.ayat,
    this.suratSelanjutnya,
    this.suratSebelumnya,
  });

  factory SurahDetail.fromJson(Map<String, dynamic> json) {
    final surah = Surah.fromJson(json);
    final ayatList = (json['ayat'] as List<dynamic>?)
            ?.map((a) => Ayah.fromJson(a as Map<String, dynamic>))
            .toList() ??
        [];

    Surah? nextSurah;
    if (json['suratSelanjutnya'] != null &&
        json['suratSelanjutnya'] is Map<String, dynamic> &&
        (json['suratSelanjutnya'] as Map<String, dynamic>).isNotEmpty) {
      try {
        nextSurah = Surah.fromJson(json['suratSelanjutnya']);
      } catch (_) {}
    }

    Surah? prevSurah;
    if (json['suratSebelumnya'] != null &&
        json['suratSebelumnya'] is Map<String, dynamic> &&
        (json['suratSebelumnya'] as Map<String, dynamic>).isNotEmpty) {
      try {
        prevSurah = Surah.fromJson(json['suratSebelumnya']);
      } catch (_) {}
    }

    return SurahDetail(
      surah: surah,
      ayat: ayatList,
      suratSelanjutnya: nextSurah,
      suratSebelumnya: prevSurah,
    );
  }
}
