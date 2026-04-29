/// API constants for the eQuran.id REST API v2
class ApiConstants {
  ApiConstants._();

  static const String baseUrl = 'https://equran.id/api/v2';

  /// GET /surat - List all 114 Surahs
  static const String surahList = '/surat';

  /// GET /surat/{nomor} - Get a specific Surah with ayahs
  static String surahDetail(int nomor) => '/surat/$nomor';

  /// Qari names mapped to their audio keys from the API
  static const Map<String, String> qariNames = {
    '01': 'Abdullah Al-Juhany',
    '02': 'Abdul Muhsin Al-Qasim',
    '03': 'Abdurrahman as-Sudais',
    '04': 'Ibrahim Al-Dossari',
    '05': 'Misyari Rasyid Al-Afasi',
    '06': 'Yasser Al-Dosari',
  };
}
