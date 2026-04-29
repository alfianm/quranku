import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/constants/api_constants.dart';
import '../../data/models/last_read.dart';
import '../../data/services/audio_player_service.dart';
import '../../providers/providers.dart';
import '../widgets/ayah_tile.dart';
import '../widgets/shimmer_loading.dart';

class SurahDetailScreen extends ConsumerStatefulWidget {
  final int nomorSurat;
  const SurahDetailScreen({super.key, required this.nomorSurat});
  @override
  ConsumerState<SurahDetailScreen> createState() => _SurahDetailScreenState();
}

class _SurahDetailScreenState extends ConsumerState<SurahDetailScreen> {
  int? _playingAyah;
  late final AudioPlayerService _audioService;

  static const _teal = Color(0xFF144B50);
  static const _bg = Color(0xFFF5F5F8);

  static const _border = Color(0xFFDDE3EA);
  static const _textDark = Color(0xFF1E293B);
  static const _textMuted = Color(0xFF94A3B8);


  @override
  void initState() {
    super.initState();
    _audioService = ref.read(audioPlayerServiceProvider);
  }

  @override
  void dispose() {
    _audioService.stop();
    super.dispose();
  }

  Future<void> _playAyah(int ayahNum, Map<String, String> audio) async {
    final audioService = ref.read(audioPlayerServiceProvider);
    final qariKey = ref.read(audioStateProvider).selectedQariKey;
    final url = audio[qariKey];
    if (url == null) return;

    if (_playingAyah == ayahNum && audioService.isPlaying) {
      await audioService.pause();
      setState(() => _playingAyah = null);
      return;
    }

    setState(() => _playingAyah = ayahNum);
    try {
      await audioService.stop();
      await Future.delayed(const Duration(milliseconds: 50));
      if (!mounted || _playingAyah != ayahNum) return;
      await audioService.player.setUrl(url);
      await audioService.player.play();
      if (mounted && _playingAyah == ayahNum) setState(() => _playingAyah = null);
    } catch (e) {
      if (e.toString().contains('interrupted') || e.toString().contains('abort')) return;
      if (mounted && _playingAyah == ayahNum) {
        setState(() => _playingAyah = null);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: const Text('Gagal memutar audio'), backgroundColor: Colors.red[400],
            behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        );
      }
    }
  }

  void _toggleBookmark(int surahNum, String nameLatin, String namaArab, int ayahNum) {
    final notifier = ref.read(bookmarksProvider.notifier);
    if (notifier.isBookmarked(surahNum, ayahNum)) {
      notifier.remove(surahNum, ayahNum);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Bookmark ayat $ayahNum dihapus'), backgroundColor: _textMuted,
        behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ));
    } else {
      notifier.add(LastRead(surahNumber: surahNum, surahNameLatin: nameLatin, surahNameArabic: namaArab, ayahNumber: ayahNum, timestamp: DateTime.now()));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Ayat $ayahNum ditandai'), backgroundColor: _teal,
        behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ));
    }
  }

  void _saveLastRead(int surahNum, String nameLatin, String namaArab, int ayahNum) {
    ref.read(lastReadProvider.notifier).save(LastRead(
      surahNumber: surahNum, surahNameLatin: nameLatin, surahNameArabic: namaArab, ayahNumber: ayahNum, timestamp: DateTime.now(),
    ));
  }

  void _showQariPicker() {
    final currentKey = ref.read(audioStateProvider).selectedQariKey;
    showModalBottomSheet(
      context: context, isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(width: 40, height: 4, decoration: BoxDecoration(color: _border, borderRadius: BorderRadius.circular(2))),
            const SizedBox(height: 20),
            Text('Pilih Qari', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w700, color: _textDark)),
            const SizedBox(height: 16),
            Flexible(
              child: SingleChildScrollView(
                child: Column(mainAxisSize: MainAxisSize.min,
                  children: ApiConstants.qariNames.entries.map((e) => ListTile(
                    leading: Icon(e.key == currentKey ? Icons.radio_button_checked : Icons.radio_button_off, color: _teal),
                    title: Text(e.value, style: GoogleFonts.plusJakartaSans(fontSize: 15, fontWeight: e.key == currentKey ? FontWeight.w700 : FontWeight.w500, color: _textDark)),
                    onTap: () { ref.read(audioStateProvider.notifier).setQari(e.key); Navigator.pop(ctx); },
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  )).toList(),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }

  Future<void> _playSurahFull(Map<String, String> audioFull) async {
    final qariKey = ref.read(audioStateProvider).selectedQariKey;
    final url = audioFull[qariKey];
    if (url == null) return;
    final audioService = ref.read(audioPlayerServiceProvider);

    if (audioService.isPlaying && ref.read(audioStateProvider).mode == AudioPlayMode.surah) {
      await audioService.pause();
      ref.read(audioStateProvider.notifier).setPlaying(false);
      return;
    }

    try {
      await audioService.stop();
      ref.read(audioStateProvider.notifier).setPlayingSurah(widget.nomorSurat);
      ref.read(audioStateProvider.notifier).setPlaying(true);
      await audioService.playUrl(url);
      if (mounted) ref.read(audioStateProvider.notifier).setPlaying(false);
    } catch (_) {
      if (mounted) {
        ref.read(audioStateProvider.notifier).setPlaying(false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: const Text('Gagal memutar audio surah'), backgroundColor: Colors.red[400],
            behavior: SnackBarBehavior.floating, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(surahDetailProvider(widget.nomorSurat));
    final bookmarks = ref.watch(bookmarksProvider);

    return Scaffold(
      backgroundColor: _bg,
      body: detail.when(
        data: (d) {
          return NotificationListener<ScrollNotification>(
            onNotification: (n) {
              if (n is ScrollUpdateNotification && d.ayat.isNotEmpty) {
                final idx = (n.metrics.pixels / 300).floor().clamp(0, d.ayat.length - 1);
                _saveLastRead(d.surah.nomor, d.surah.namaLatin, d.surah.nama, d.ayat[idx].nomorAyat);
              }
              return false;
            },
            child: CustomScrollView(slivers: [
              SliverAppBar(
                expandedHeight: 220, pinned: true,
                backgroundColor: _teal,
                leading: IconButton(
                  icon: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(12)),
                    child: const Icon(Icons.arrow_back_ios_rounded, color: Colors.white, size: 18),
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                actions: [
                  IconButton(
                    icon: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(12)),
                      child: const Icon(Icons.person_rounded, color: Colors.white, size: 18),
                    ),
                    onPressed: _showQariPicker,
                  ),
                  Consumer(builder: (context, ref, child) {
                    final audioState = ref.watch(audioStateProvider);
                    final isPlayingFull = audioState.isPlaying && audioState.mode == AudioPlayMode.surah && audioState.currentSurahNumber == widget.nomorSurat;
                    return IconButton(
                      icon: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(12)),
                        child: Icon(isPlayingFull ? Icons.pause_rounded : Icons.play_arrow_rounded, color: Colors.white, size: 18),
                      ),
                      onPressed: () => _playSurahFull(d.surah.audioFull),
                    );
                  }),
                  const SizedBox(width: 8),
                ],
                flexibleSpace: FlexibleSpaceBar(
                  background: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(colors: [Color(0xFF266468), Color(0xFF144B50)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                    ),
                    child: Center(child: Padding(
                      padding: const EdgeInsets.only(top: 60),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Text(d.surah.nama, style: GoogleFonts.amiriQuran(fontSize: 36, color: Colors.white)),
                        const SizedBox(height: 8),
                        Text(d.surah.namaLatin, style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white)),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(12)),
                          child: Text('${d.surah.arti} • ${d.surah.jumlahAyat} Ayat • ${d.surah.tempatTurun}',
                            style: GoogleFonts.plusJakartaSans(fontSize: 12, color: Colors.white70, fontWeight: FontWeight.w500)),
                        ),
                      ]),
                    )),
                  ),
                ),
              ),
              // Bismillah
              if (widget.nomorSurat != 1 && widget.nomorSurat != 9)
                SliverToBoxAdapter(child: Container(
                  margin: const EdgeInsets.fromLTRB(20, 20, 20, 4),
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20)),
                  child: Center(child: Text('بِسْمِ اللّٰهِ الرَّحْمٰنِ الرَّحِيْمِ',
                    style: GoogleFonts.amiriQuran(fontSize: 26, color: _teal))),
                )),
              // Ayahs
              SliverList(delegate: SliverChildBuilderDelegate((_, i) {
                final ayah = d.ayat[i];
                final isMarked = bookmarks.any((b) => b.surahNumber == d.surah.nomor && b.ayahNumber == ayah.nomorAyat);
                return AyahTile(
                  ayah: ayah, surahNumber: d.surah.nomor,
                  isPlaying: _playingAyah == ayah.nomorAyat,
                  isBookmarked: isMarked,
                  onPlayTap: () => _playAyah(ayah.nomorAyat, ayah.audio),
                  onBookmarkTap: () => _toggleBookmark(d.surah.nomor, d.surah.namaLatin, d.surah.nama, ayah.nomorAyat),
                );
              }, childCount: d.ayat.length)),
              const SliverToBoxAdapter(child: SizedBox(height: 80)),
            ]),
          );
        },
        loading: () => SafeArea(child: Column(children: [
          AppBar(
            backgroundColor: _bg, elevation: 0, scrolledUnderElevation: 0,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.arrow_back_ios_rounded, color: _teal, size: 18),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          const Expanded(child: AyahDetailShimmer()),
        ])),
        error: (e, _) => SafeArea(child: Column(children: [
          AppBar(
            backgroundColor: _bg, elevation: 0, scrolledUnderElevation: 0,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
                child: const Icon(Icons.arrow_back_ios_rounded, color: _teal, size: 18),
              ),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          Expanded(child: Center(child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(
                width: 80, height: 80,
                decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(24)),
                child: Icon(Icons.wifi_off_rounded, size: 40, color: Colors.red[400]),
              ),
              const SizedBox(height: 20),
              Text('Gagal Memuat', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w700, color: _textDark)),
              const SizedBox(height: 8),
              Text(e.toString().replaceAll('Exception: ', ''), textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(fontSize: 14, color: _textMuted)),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () => ref.invalidate(surahDetailProvider(widget.nomorSurat)),
                icon: const Icon(Icons.refresh_rounded, size: 18),
                label: const Text('Coba Lagi'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _teal, foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ]),
          ))),
        ])),
      ),
    );
  }
}
