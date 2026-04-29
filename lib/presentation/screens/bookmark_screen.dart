import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/providers.dart';
import 'surah_detail_screen.dart';

class BookmarkScreen extends ConsumerWidget {
  const BookmarkScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bookmarks = ref.watch(bookmarksProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F8),
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.arrow_back_ios_rounded, color: Color(0xFF144B50), size: 18),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Bookmark', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
        centerTitle: true,
      ),
      body: bookmarks.isEmpty
          ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              Container(
                width: 100, height: 100,
                decoration: BoxDecoration(
                  color: const Color(0xFFEEF2F6),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: const Color(0xFFDDE3EA)),
                ),
                child: Icon(Icons.bookmark_border_rounded, size: 48, color: const Color(0xFF94A3B8).withValues(alpha: 0.6)),
              ),
              const SizedBox(height: 20),
              Text('Belum ada bookmark', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
              const SizedBox(height: 8),
              Text('Tandai ayat favorit Anda saat membaca', style: GoogleFonts.plusJakartaSans(fontSize: 14, color: const Color(0xFF94A3B8))),
            ]))
          : ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 16),
              itemCount: bookmarks.length,
              itemBuilder: (_, i) {
                final b = bookmarks[i];
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 5),
                  child: Material(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    child: InkWell(
                      onTap: () => Navigator.push(context, MaterialPageRoute(
                        builder: (_) => SurahDetailScreen(nomorSurat: b.surahNumber),
                      )),
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.all(16),
                        child: Row(children: [
                          Container(
                            width: 48, height: 48,
                            decoration: BoxDecoration(
                              color: const Color(0xFFEEF2F6),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: const Color(0xFFDDE3EA)),
                            ),
                            child: const Icon(Icons.bookmark_rounded, color: Color(0xFF144B50), size: 22),
                          ),
                          const SizedBox(width: 14),
                          Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                            Text(b.surahNameLatin, style: GoogleFonts.plusJakartaSans(fontSize: 15, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
                            const SizedBox(height: 2),
                            Text('Ayat ${b.ayahNumber}', style: GoogleFonts.plusJakartaSans(fontSize: 13, color: const Color(0xFF94A3B8))),
                          ])),
                          Text(b.surahNameArabic, style: GoogleFonts.amiriQuran(fontSize: 20, color: const Color(0xFF144B50))),
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.delete_outline_rounded, size: 20, color: Color(0xFF94A3B8)),
                            onPressed: () => ref.read(bookmarksProvider.notifier).remove(b.surahNumber, b.ayahNumber),
                          ),
                        ]),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
