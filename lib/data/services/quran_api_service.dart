import 'package:dio/dio.dart';
import '../../core/constants/api_constants.dart';
import '../models/surah.dart';
import '../models/surah_detail.dart';

/// Service layer for communicating with the eQuran.id API
class QuranApiService {
  late final Dio _dio;

  QuranApiService() {
    _dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
        headers: {
          'Accept': 'application/json',
        },
      ),
    );
  }

  /// Fetch the list of all 114 Surahs
  Future<List<Surah>> getSurahList() async {
    try {
      final response = await _dio.get(ApiConstants.surahList);
      final data = response.data;

      if (data['code'] == 200) {
        final list = data['data'] as List<dynamic>;
        return list
            .map((json) => Surah.fromJson(json as Map<String, dynamic>))
            .toList();
      }
      throw Exception(data['message'] ?? 'Gagal memuat daftar surah');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  /// Fetch a specific Surah with all its Ayahs
  Future<SurahDetail> getSurahDetail(int nomorSurat) async {
    try {
      final response = await _dio.get(ApiConstants.surahDetail(nomorSurat));
      final data = response.data;

      if (data['code'] == 200) {
        return SurahDetail.fromJson(data['data'] as Map<String, dynamic>);
      }
      throw Exception(data['message'] ?? 'Gagal memuat detail surah');
    } on DioException catch (e) {
      throw _handleDioError(e);
    }
  }

  Exception _handleDioError(DioException e) {
    switch (e.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.receiveTimeout:
        return Exception('Koneksi timeout. Periksa jaringan internet Anda.');
      case DioExceptionType.connectionError:
        return Exception('Tidak ada koneksi internet.');
      case DioExceptionType.badResponse:
        return Exception(
            'Server error (${e.response?.statusCode}). Coba lagi nanti.');
      default:
        return Exception('Terjadi kesalahan. Coba lagi.');
    }
  }
}
