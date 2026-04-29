import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class LocationService {
  static const String _baseUrl = 'https://equran.id/api/v2';

  /// Get the user's current GPS position.
  Future<Position?> getCurrentPosition() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return null;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return null;
    }

    if (permission == LocationPermission.deniedForever) return null;

    return await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.low,
        timeLimit: Duration(seconds: 15),
      ),
    );
  }

  /// Reverse geocode using Nominatim (OpenStreetMap) - works on ALL platforms including Web.
  Future<Map<String, String>?> reverseGeocode(double lat, double lng) async {
    try {
      final url = Uri.parse(
        'https://nominatim.openstreetmap.org/reverse?format=json&lat=$lat&lon=$lng&accept-language=id',
      );
      final response = await http.get(url, headers: {
        'User-Agent': 'QuranKuApp/1.0',
      });

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final address = data['address'] as Map<String, dynamic>?;
        if (address != null) {
          return {
            'state': address['state'] ?? '',
            'county': address['county'] ?? '',
            'city': address['city'] ?? address['town'] ?? address['village'] ?? '',
            'municipality': address['municipality'] ?? '',
          };
        }
      }
    } catch (_) {
      // Nominatim failed
    }
    return null;
  }

  /// Fetch the list of available provinces from the API.
  Future<List<String>> getProvinces() async {
    final response = await http.get(Uri.parse('$_baseUrl/shalat/provinsi'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['code'] == 200) {
        return List<String>.from(data['data']);
      }
    }
    return [];
  }

  /// Fetch the list of cities for a given province from the API.
  Future<List<String>> getCities(String provinsi) async {
    final response = await http.post(
      Uri.parse('$_baseUrl/shalat/kabkota'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({'provinsi': provinsi}),
    );
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      if (data['code'] == 200) {
        return List<String>.from(data['data']);
      }
    }
    return [];
  }

  /// Find the best matching name from a list of candidates.
  String? findBestMatch(String query, List<String> candidates) {
    if (query.isEmpty) return null;
    final normalised = _normalise(query);

    // 1. Exact normalised match
    for (final c in candidates) {
      if (_normalise(c) == normalised) return c;
    }

    // 2. Contains match (either direction)
    for (final c in candidates) {
      final nc = _normalise(c);
      if (nc.contains(normalised) || normalised.contains(nc)) return c;
    }

    // 3. Word-overlap scoring
    final queryWords = normalised.split(' ').where((w) => w.length > 2).toSet();
    String? bestCandidate;
    int bestScore = 0;

    for (final c in candidates) {
      final cWords = _normalise(c).split(' ').where((w) => w.length > 2).toSet();
      final overlap = queryWords.intersection(cWords).length;
      if (overlap > bestScore) {
        bestScore = overlap;
        bestCandidate = c;
      }
    }

    if (bestScore > 0) return bestCandidate;
    return null;
  }

  String _normalise(String s) {
    return s
        .toLowerCase()
        .replaceAll(RegExp(r'[^\w\s]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }

  /// Main method: detect location via GPS, resolve to API-compatible province/city.
  Future<Map<String, String>?> detectLocation() async {
    try {
      // Step 1: Get GPS coordinates
      final position = await getCurrentPosition();
      if (position == null) return null;

      // Step 2: Reverse geocode via Nominatim
      final geocoded = await reverseGeocode(position.latitude, position.longitude);
      if (geocoded == null) return null;

      final state = geocoded['state'] ?? '';
      final county = geocoded['county'] ?? '';
      final city = geocoded['city'] ?? '';
      final municipality = geocoded['municipality'] ?? '';

      // Step 3: Match province
      final provinces = await getProvinces();
      if (provinces.isEmpty) return null;

      // Try multiple fields to match province
      String? matchedProvince;
      for (final candidate in [state, county, city, municipality]) {
        matchedProvince = findBestMatch(candidate, provinces);
        if (matchedProvince != null) break;
      }

      if (matchedProvince == null) return null;

      // Step 4: Match city
      final cities = await getCities(matchedProvince);
      if (cities.isEmpty) return null;

      // Try multiple fields to match city
      String? matchedCity;
      for (final candidate in [county, municipality, city, state]) {
        matchedCity = findBestMatch(candidate, cities);
        if (matchedCity != null) break;
      }

      // If still no match, pick the first city
      matchedCity ??= cities.first;

      return {
        'provinsi': matchedProvince,
        'kabkota': matchedCity,
      };
    } catch (_) {
      return null;
    }
  }
}
