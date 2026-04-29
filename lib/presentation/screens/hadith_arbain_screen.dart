import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../providers/providers.dart';
import '../../data/models/hadith_arbain.dart';

class HadithArbainScreen extends ConsumerWidget {
  const HadithArbainScreen({super.key});

  static const _teal = Color(0xFF144B50);
  static const _bg = Color(0xFFF5F5F8);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hadithAsync = ref.watch(hadithArbainProvider);

    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.arrow_back_ios_rounded, color: _teal, size: 18),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Hadits Arbain', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
      ),
      body: hadithAsync.when(
        data: (hadiths) {
          return ListView.builder(
            padding: const EdgeInsets.all(20),
            itemCount: hadiths.length,
            itemBuilder: (context, index) {
              final hadith = hadiths[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
                ),
                child: Material(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(20),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      Navigator.push(context, MaterialPageRoute(builder: (_) => HadithDetailScreen(hadith: hadith)));
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Row(
                        children: [
                          Container(
                            width: 46, height: 46,
                            decoration: BoxDecoration(
                              color: _teal.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(color: _teal.withValues(alpha: 0.1)),
                            ),
                            child: Center(
                              child: Text(hadith.no.toString(), style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w700, color: _teal)),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Hadits Ke-${hadith.no}', style: GoogleFonts.plusJakartaSans(fontSize: 13, color: Colors.grey)),
                                const SizedBox(height: 4),
                                Text(hadith.judul, style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right_rounded, color: Colors.grey),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator(color: _teal)),
        error: (err, _) => Center(child: Text('Error: $err', style: GoogleFonts.plusJakartaSans(color: Colors.red))),
      ),
    );
  }
}

class HadithDetailScreen extends StatelessWidget {
  final HadithArbain hadith;

  const HadithDetailScreen({super.key, required this.hadith});

  static const _teal = Color(0xFF144B50);
  static const _bg = Color(0xFFF5F5F8);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.arrow_back_ios_rounded, color: _teal, size: 18),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Hadits Ke-${hadith.no}', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [_teal, Color(0xFF1A5D63)], begin: Alignment.topLeft, end: Alignment.bottomRight),
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: _teal.withValues(alpha: 0.3), blurRadius: 20, offset: const Offset(0, 10))],
              ),
              child: Column(
                children: [
                  Text('الحديث الأربعون', style: GoogleFonts.amiri(fontSize: 24, color: Colors.white70)),
                  const SizedBox(height: 10),
                  Text(hadith.judul, textAlign: TextAlign.center, style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w800, color: Colors.white)),
                ],
              ),
            ),
            const SizedBox(height: 30),
            
            // Content Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    hadith.arab,
                    textAlign: TextAlign.right,
                    style: GoogleFonts.amiri(fontSize: 26, height: 2.2, color: const Color(0xFF1E293B)),
                  ),
                  const SizedBox(height: 30),
                  const Divider(color: Color(0xFFEEF2F6)),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      'Terjemahan',
                      textAlign: TextAlign.left,
                      style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w700, color: _teal),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      hadith.indo,
                      textAlign: TextAlign.left,
                      style: GoogleFonts.plusJakartaSans(fontSize: 15, height: 1.6, color: Colors.black87),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
