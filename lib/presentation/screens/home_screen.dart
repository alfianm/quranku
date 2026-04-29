import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/providers.dart';
import '../../data/models/quran_metadata.dart';
import '../widgets/surah_card.dart';
import '../widgets/shimmer_loading.dart';
import 'surah_detail_screen.dart';
import 'bookmark_screen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});
  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> with SingleTickerProviderStateMixin {
  final _searchCtrl = TextEditingController();
  final _searchFocus = FocusNode();
  late TabController _tabController;

  static const _teal = Color(0xFF144B50);
  static const _tealLight = Color(0xFF266468);
  static const _bg = Color(0xFFF5F5F8);
  static const _textDark = Color(0xFF1E293B);
  static const _textMuted = Color(0xFF94A3B8);
  static const _border = Color(0xFFDDE3EA);
  static const _gold = Color(0xFFD3A052);

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchCtrl.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  void _goToDetail(int n) {
    Navigator.push(context, PageRouteBuilder(
      pageBuilder: (_, __, ___) => SurahDetailScreen(nomorSurat: n),
      transitionsBuilder: (_, a, __, c) => SlideTransition(
        position: Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
            .animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
        child: c,
      ),
      transitionDuration: const Duration(milliseconds: 300),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final lastRead = ref.watch(lastReadProvider);

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Al-Quran', style: GoogleFonts.plusJakartaSans(fontSize: 14, color: _textMuted, fontWeight: FontWeight.w500)),
            Text('Reading Surah', style: GoogleFonts.plusJakartaSans(fontSize: 24, fontWeight: FontWeight.w800, color: _textDark, letterSpacing: -0.5)),
          ],
        ),
        actions: [
          IconButton(
            icon: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
              child: const Icon(Icons.bookmark_rounded, color: _teal, size: 20),
            ),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BookmarkScreen())),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Stack(
        children: [
          Column(
            children: [
              // ─── Search Bar ───
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: TextField(
                  controller: _searchCtrl, focusNode: _searchFocus,
                  onChanged: (v) => ref.read(searchQueryProvider.notifier).update(v),
                  decoration: InputDecoration(
                    hintText: 'Cari surah, juz, atau halaman...',
                    hintStyle: GoogleFonts.plusJakartaSans(color: _textMuted),
                    prefixIcon: const Icon(Icons.search_rounded, color: _textMuted),
                    suffixIcon: _searchCtrl.text.isNotEmpty ? IconButton(
                      icon: const Icon(Icons.close_rounded, color: _textMuted, size: 20),
                      onPressed: () { _searchCtrl.clear(); ref.read(searchQueryProvider.notifier).update(''); _searchFocus.unfocus(); },
                    ) : null,
                    filled: true, fillColor: Colors.white,
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: _border)),
                    focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: _teal)),
                  ),
                ),
              ),
              // ─── Quick Chips ───
              Padding(
                padding: const EdgeInsets.only(top: 16, bottom: 8),
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: ['Al-Kahf', 'Yasin', 'Al-Mulk', 'Ar-Rahman', 'Al-Waqi\'ah'].map((chip) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: ActionChip(
                          label: Text(chip, style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600, color: _teal)),
                          backgroundColor: Colors.white,
                          side: const BorderSide(color: _border),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          onPressed: () {
                            _tabController.animateTo(0);
                            _searchCtrl.text = chip;
                            ref.read(searchQueryProvider.notifier).update(chip);
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),
              // ─── Tab Bar ───
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _border),
                ),
                child: TabBar(
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: _teal,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Colors.white,
                  unselectedLabelColor: _textMuted,
                  labelStyle: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700),
                  unselectedLabelStyle: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w600),
                  dividerColor: Colors.transparent,
                  padding: const EdgeInsets.all(4),
                  tabs: const [
                    Tab(text: 'SURAH', height: 36),
                    Tab(text: 'JUZ', height: 36),
                    Tab(text: 'PAGE', height: 36),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              // ─── Tab Content ───
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildSurahTab(),
                    _buildJuzTab(),
                    _buildPageTab(),
                  ],
                ),
              ),
            ],
          ),
          // ─── Continue Reading FAB ───
          if (lastRead != null)
            Positioned(
              left: 20, right: 20, bottom: 20,
              child: GestureDetector(
                onTap: () => _goToDetail(lastRead.surahNumber),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(colors: [_tealLight, _teal]),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [BoxShadow(color: _teal.withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 8))],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Text('Continue', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: Colors.white70, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text('${lastRead.surahNumber}. ${lastRead.surahNameLatin}', style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                      ]),
                      Row(children: [
                        Text(lastRead.surahNameArabic, style: GoogleFonts.amiriQuran(fontSize: 20, color: Colors.white)),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.2), shape: BoxShape.circle),
                          child: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 14),
                        )
                      ])
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  //  TAB 1: SURAH LIST
  // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Widget _buildSurahTab() {
    final filtered = ref.watch(filteredSurahListProvider);

    return filtered.when(
      data: (surahs) {
        if (surahs.isEmpty) {
          return Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
            Icon(Icons.search_off_rounded, size: 64, color: _textMuted.withValues(alpha: 0.5)),
            const SizedBox(height: 16),
            Text('Surah tidak ditemukan', style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w600, color: _textMuted)),
          ]));
        }
        return ListView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 120),
          itemCount: surahs.length,
          itemBuilder: (ctx, i) {
            final s = surahs[i];
            return SurahCard(surah: s, onTap: () => _goToDetail(s.nomor));
          },
        );
      },
      loading: () => const SurahListShimmer(),
      error: (e, _) => _ErrW(msg: e.toString(), onRetry: () => ref.invalidate(surahListProvider)),
    );
  }

  // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  //  TAB 2: JUZ LIST
  // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Widget _buildJuzTab() {
    final surahListAsync = ref.watch(surahListProvider);

    return surahListAsync.when(
      data: (surahs) {
        return ListView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 120),
          itemCount: quranJuzList.length,
          itemBuilder: (context, index) {
            final juz = quranJuzList[index];
            final surahNumbers = juzSurahMapping[juz.juzNumber] ?? [];
            final surahNames = surahNumbers.map((n) {
              try {
                return surahs.firstWhere((s) => s.nomor == n).namaLatin;
              } catch (_) {
                return 'Surah $n';
              }
            }).toList();

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _border),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => _goToDetail(juz.startSurah),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 52, height: 52,
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(colors: [_tealLight, _teal], begin: Alignment.topLeft, end: Alignment.bottomRight),
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: [BoxShadow(color: _teal.withValues(alpha: 0.2), blurRadius: 8, offset: const Offset(0, 3))],
                          ),
                          child: Center(child: Text('${juz.juzNumber}', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white))),
                        ),
                        const SizedBox(width: 16),
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Juz ${juz.juzNumber}', style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w700, color: _textDark)),
                            const SizedBox(height: 4),
                            Text(juz.name, style: GoogleFonts.plusJakartaSans(fontSize: 13, fontWeight: FontWeight.w600, color: _teal)),
                            const SizedBox(height: 6),
                            Text(surahNames.join(' • '), style: GoogleFonts.plusJakartaSans(fontSize: 12, color: _textMuted), maxLines: 1, overflow: TextOverflow.ellipsis),
                          ],
                        )),
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(color: _teal.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(12)),
                          child: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: _teal),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
      loading: () => const SurahListShimmer(),
      error: (e, _) => _ErrW(msg: e.toString(), onRetry: () => ref.invalidate(surahListProvider)),
    );
  }

  // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  //  TAB 3: PAGE BROWSING
  // ━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━
  Widget _buildPageTab() {
    final surahListAsync = ref.watch(surahListProvider);

    return surahListAsync.when(
      data: (surahs) {
        // Build page list: 604 pages, grouped by 20
        final pages = <int>[];
        for (int i = 1; i <= 604; i++) { pages.add(i); }

        return ListView.builder(
          padding: const EdgeInsets.only(top: 8, bottom: 120),
          itemCount: 31, // 604 pages ÷ 20 per group ≈ 31 groups
          itemBuilder: (context, groupIndex) {
            final startPage = groupIndex * 20 + 1;
            final endPage = (startPage + 19 > 604) ? 604 : startPage + 19;

            // Find which surahs start in this page range
            final surahsInRange = <String>{};
            for (final entry in pageToSurahMap.entries) {
              if (entry.key >= startPage && entry.key <= endPage) {
                try {
                  surahsInRange.add(surahs.firstWhere((s) => s.nomor == entry.value).namaLatin);
                } catch (_) {}
              }
            }

            // Find the first surah number in this range
            int firstSurahInRange = 1;
            for (final entry in pageToSurahMap.entries) {
              if (entry.key >= startPage) {
                firstSurahInRange = entry.value;
                break;
              }
            }

            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: _border),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 8, offset: const Offset(0, 2))],
              ),
              child: Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(20),
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () => _goToDetail(firstSurahInRange),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Container(
                          width: 52, height: 52,
                          decoration: BoxDecoration(
                            color: const Color(0xFFEEF2F6),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: _border),
                          ),
                          child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                            const Icon(Icons.menu_book_rounded, size: 18, color: _teal),
                            Text('$startPage', style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w700, color: _teal)),
                          ])),
                        ),
                        const SizedBox(width: 16),
                        Expanded(child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Halaman $startPage - $endPage', style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w700, color: _textDark)),
                            const SizedBox(height: 6),
                            Text(
                              surahsInRange.isNotEmpty ? surahsInRange.join(' • ') : 'Halaman $startPage',
                              style: GoogleFonts.plusJakartaSans(fontSize: 12, color: _textMuted),
                              maxLines: 1, overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        )),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(color: _gold.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(10)),
                          child: Text('${endPage - startPage + 1} hal', style: GoogleFonts.plusJakartaSans(fontSize: 11, fontWeight: FontWeight.w700, color: _gold)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
      loading: () => const SurahListShimmer(),
      error: (e, _) => _ErrW(msg: e.toString(), onRetry: () => ref.invalidate(surahListProvider)),
    );
  }
}

class _ErrW extends StatelessWidget {
  final String msg;
  final VoidCallback onRetry;
  const _ErrW({required this.msg, required this.onRetry});
  @override
  Widget build(BuildContext context) {
    return Center(child: Padding(padding: const EdgeInsets.all(32), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(width: 72, height: 72, decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(20)),
        child: Icon(Icons.wifi_off_rounded, size: 36, color: Colors.red[400])),
      const SizedBox(height: 20),
      Text('Oops! Gagal Memuat', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
      const SizedBox(height: 8),
      Text(msg.replaceAll('Exception: ', ''), textAlign: TextAlign.center, style: GoogleFonts.plusJakartaSans(fontSize: 14, color: const Color(0xFF94A3B8))),
      const SizedBox(height: 24),
      ElevatedButton.icon(onPressed: onRetry, icon: const Icon(Icons.refresh_rounded, size: 18), label: const Text('Coba Lagi'),
        style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF144B50), foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)))),
    ])));
  }
}
