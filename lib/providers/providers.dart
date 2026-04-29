import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/services/quran_api_service.dart';
import '../data/services/local_storage_service.dart';
import '../data/services/audio_player_service.dart';
import '../data/sources/mock/mock_services.dart';
import '../data/models/surah.dart';
import '../data/models/surah_detail.dart';
import '../data/models/last_read.dart';
import '../data/models/asmaul_husna.dart';

export 'prayer_provider.dart';
export 'daily_goal_provider.dart';
export 'prayer_tracker_provider.dart';
export 'khatam_provider.dart';
export 'calendar_provider.dart';
export 'hadith_provider.dart';

class BottomNavIndexNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void setIndex(int index) => state = index;
}

final bottomNavIndexProvider = NotifierProvider<BottomNavIndexNotifier, int>(() => BottomNavIndexNotifier());

// ─── Service Providers ───

final quranApiServiceProvider = Provider<QuranApiService>((ref) {
  return QuranApiService();
});

final prayerTimesProvider = FutureProvider.autoDispose<Map<String, String>>((ref) async {
  return await MockServices.getTodayPrayerTimes();
});



final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('Must be overridden in ProviderScope');
});

final localStorageServiceProvider = Provider<LocalStorageService>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return LocalStorageService(prefs);
});

final audioPlayerServiceProvider = Provider<AudioPlayerService>((ref) {
  final service = AudioPlayerService();
  ref.onDispose(() => service.dispose());
  return service;
});

// ─── Surah List Provider ───

final surahListProvider =
    FutureProvider.autoDispose<List<Surah>>((ref) async {
  final apiService = ref.read(quranApiServiceProvider);
  return await apiService.getSurahList();
});

// ─── Surah Detail Provider ───

final asmaulHusnaProvider = FutureProvider.autoDispose<List<AsmaulHusna>>((ref) async {
  final response = await http.get(Uri.parse('https://api.aladhan.com/v1/asmaAlHusna'));
  if (response.statusCode == 200) {
    final data = json.decode(response.body)['data'] as List;
    return data.map((json) => AsmaulHusna.fromJson(json)).toList();
  } else {
    throw Exception('Gagal memuat Asmaul Husna');
  }
});
final surahDetailProvider =
    FutureProvider.autoDispose.family<SurahDetail, int>((ref, nomorSurat) async {
  final apiService = ref.read(quranApiServiceProvider);
  return await apiService.getSurahDetail(nomorSurat);
});

// ─── Search Query Provider ───

final searchQueryProvider = NotifierProvider<SearchQueryNotifier, String>(() {
  return SearchQueryNotifier();
});

class SearchQueryNotifier extends Notifier<String> {
  @override
  String build() => '';

  void update(String value) {
    state = value;
  }
}

// ─── Filtered Surah List ───

final filteredSurahListProvider =
    Provider.autoDispose<AsyncValue<List<Surah>>>((ref) {
  final surahList = ref.watch(surahListProvider);
  final query = ref.watch(searchQueryProvider).toLowerCase().trim();

  return surahList.whenData((surahs) {
    if (query.isEmpty) return surahs;
    return surahs.where((s) {
      return s.namaLatin.toLowerCase().contains(query) ||
          s.nama.contains(query) ||
          s.arti.toLowerCase().contains(query) ||
          s.nomor.toString() == query;
    }).toList();
  });
});

// ─── Last Read Provider ───

final lastReadProvider =
    NotifierProvider<LastReadNotifier, LastRead?>(() {
  return LastReadNotifier();
});

class LastReadNotifier extends Notifier<LastRead?> {
  @override
  LastRead? build() {
    final storage = ref.watch(localStorageServiceProvider);
    return storage.getLastRead();
  }

  Future<void> save(LastRead lastRead) async {
    final storage = ref.read(localStorageServiceProvider);
    await storage.saveLastRead(lastRead);
    state = lastRead;
  }

  Future<void> clear() async {
    final storage = ref.read(localStorageServiceProvider);
    await storage.clearLastRead();
    state = null;
  }
}

// ─── Bookmarks Provider ───

final bookmarksProvider =
    NotifierProvider<BookmarksNotifier, List<LastRead>>(() {
  return BookmarksNotifier();
});

class BookmarksNotifier extends Notifier<List<LastRead>> {
  @override
  List<LastRead> build() {
    final storage = ref.watch(localStorageServiceProvider);
    return storage.getBookmarks();
  }

  Future<void> add(LastRead bookmark) async {
    final storage = ref.read(localStorageServiceProvider);
    await storage.addBookmark(bookmark);
    state = storage.getBookmarks();
  }

  Future<void> remove(int surahNumber, int ayahNumber) async {
    final storage = ref.read(localStorageServiceProvider);
    await storage.removeBookmark(surahNumber, ayahNumber);
    state = storage.getBookmarks();
  }

  bool isBookmarked(int surahNumber, int ayahNumber) {
    final storage = ref.read(localStorageServiceProvider);
    return storage.isBookmarked(surahNumber, ayahNumber);
  }
}

// ─── Audio State Provider ───

enum AudioPlayMode { none, surah, ayah }

class AudioState {
  final bool isPlaying;
  final int? currentSurahNumber;
  final int? currentAyahNumber;
  final AudioPlayMode mode;
  final String selectedQariKey;

  const AudioState({
    this.isPlaying = false,
    this.currentSurahNumber,
    this.currentAyahNumber,
    this.mode = AudioPlayMode.none,
    this.selectedQariKey = '05',
  });

  AudioState copyWith({
    bool? isPlaying,
    int? currentSurahNumber,
    int? currentAyahNumber,
    AudioPlayMode? mode,
    String? selectedQariKey,
  }) {
    return AudioState(
      isPlaying: isPlaying ?? this.isPlaying,
      currentSurahNumber: currentSurahNumber ?? this.currentSurahNumber,
      currentAyahNumber: currentAyahNumber ?? this.currentAyahNumber,
      mode: mode ?? this.mode,
      selectedQariKey: selectedQariKey ?? this.selectedQariKey,
    );
  }
}

final audioStateProvider =
    NotifierProvider<AudioStateNotifier, AudioState>(() {
  return AudioStateNotifier();
});

class AudioStateNotifier extends Notifier<AudioState> {
  @override
  AudioState build() => const AudioState();

  void setPlaying(bool playing) {
    state = state.copyWith(isPlaying: playing);
  }

  void setCurrentAyah(int surahNumber, int ayahNumber) {
    state = state.copyWith(
      currentSurahNumber: surahNumber,
      currentAyahNumber: ayahNumber,
      mode: AudioPlayMode.ayah,
    );
  }

  void setPlayingSurah(int surahNumber) {
    state = state.copyWith(
      currentSurahNumber: surahNumber,
      mode: AudioPlayMode.surah,
    );
  }

  void setQari(String key) {
    state = state.copyWith(selectedQariKey: key);
  }

  void reset() {
    state = const AudioState();
  }
}
