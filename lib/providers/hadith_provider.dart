import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../data/models/hadith_arbain.dart';

final hadithArbainProvider = FutureProvider.autoDispose<List<HadithArbain>>((ref) async {
  final response = await http.get(Uri.parse('https://api.myquran.com/v2/hadits/arbain/semua'));
  
  if (response.statusCode == 200) {
    final data = json.decode(response.body)['data'] as List;
    return data.map((json) => HadithArbain.fromJson(json)).toList();
  } else {
    throw Exception('Gagal memuat Hadits Arbain');
  }
});
