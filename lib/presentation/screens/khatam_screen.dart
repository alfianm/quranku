import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../../providers/providers.dart';
import 'package:flutter/services.dart';

class KhatamScreen extends ConsumerStatefulWidget {
  const KhatamScreen({super.key});

  @override
  ConsumerState<KhatamScreen> createState() => _KhatamScreenState();
}

class _KhatamScreenState extends ConsumerState<KhatamScreen> {
  static const _teal = Color(0xFF144B50);
  static const _bg = Color(0xFFF5F5F8);

  void _showAddProgressDialog() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text('Update Bacaan', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Berapa halaman yang Anda baca hari ini?', style: GoogleFonts.plusJakartaSans(color: Colors.black54)),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: 'Jumlah Halaman',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal', style: GoogleFonts.plusJakartaSans(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _teal),
            onPressed: () {
              final pages = int.tryParse(controller.text) ?? 0;
              if (pages > 0) {
                ref.read(khatamTargetProvider.notifier).updateProgress(pages);
              }
              Navigator.pop(context);
            },
            child: Text('Simpan', style: GoogleFonts.plusJakartaSans(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showSetTargetDialog() {
    final controller = TextEditingController(text: '30');
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.white,
        title: Text('Mulai Target Khatam', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Berapa hari target Anda untuk mengkhatamkan Al-Qur\'an?', style: GoogleFonts.plusJakartaSans(color: Colors.black54)),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(
                labelText: 'Target Hari',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Batal', style: GoogleFonts.plusJakartaSans(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: _teal),
            onPressed: () {
              final days = int.tryParse(controller.text) ?? 30;
              ref.read(khatamTargetProvider.notifier).setTarget(days);
              Navigator.pop(context);
            },
            child: Text('Mulai', style: GoogleFonts.plusJakartaSans(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final target = ref.watch(khatamTargetProvider);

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
        title: Text('Khatam Tracker', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
        actions: [
          if (target != null)
            IconButton(
              icon: const Icon(Icons.refresh_rounded, color: Colors.grey),
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Reset Target?'),
                    content: const Text('Progress Anda saat ini akan dihapus.'),
                    actions: [
                      TextButton(onPressed: () => Navigator.pop(context), child: const Text('Batal')),
                      TextButton(
                        onPressed: () {
                          ref.read(khatamTargetProvider.notifier).clearTarget();
                          Navigator.pop(context);
                        },
                        child: const Text('Reset', style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ),
                );
              },
            ),
        ],
      ),
      body: target == null
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.flag_circle_rounded, size: 80, color: _teal.withOpacity(0.5)),
                  const SizedBox(height: 20),
                  Text('Belum Ada Target', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 10),
                  Text('Mulai perjalanan khatam Anda sekarang.', style: GoogleFonts.plusJakartaSans(color: Colors.grey)),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _teal,
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    ),
                    onPressed: _showSetTargetDialog,
                    child: Text('Buat Target Khatam', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, color: Colors.white)),
                  )
                ],
              ),
            )
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 20, offset: const Offset(0, 10))],
                    ),
                    child: Column(
                      children: [
                        CircularPercentIndicator(
                          radius: 100.0,
                          lineWidth: 18.0,
                          animation: true,
                          percent: (target.currentPages / target.totalPages).clamp(0.0, 1.0),
                          center: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text('${((target.currentPages / target.totalPages) * 100).toStringAsFixed(1)}%',
                                  style: GoogleFonts.plusJakartaSans(fontSize: 30, fontWeight: FontWeight.w800, color: _teal)),
                              Text('Selesai', style: GoogleFonts.plusJakartaSans(fontSize: 14, color: Colors.grey)),
                            ],
                          ),
                          circularStrokeCap: CircularStrokeCap.round,
                          backgroundColor: const Color(0xFFEEF2F6),
                          progressColor: _teal,
                        ),
                        const SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildStat('Dibaca', '${target.currentPages} Hal'),
                            Container(width: 1, height: 40, color: const Color(0xFFEEF2F6)),
                            _buildStat('Target', '${target.targetDays} Hari'),
                            Container(width: 1, height: 40, color: const Color(0xFFEEF2F6)),
                            _buildStat('Sisa', '${(target.totalPages - target.currentPages).clamp(0, target.totalPages)} Hal'),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                  
                  // Info Box
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: _teal.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: _teal.withOpacity(0.1)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.lightbulb_outline_rounded, color: _teal, size: 30),
                        const SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Target Harian Anda', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, color: _teal)),
                              const SizedBox(height: 4),
                              Text('Untuk khatam dalam ${target.targetDays} hari, Anda perlu membaca sekitar ${(target.totalPages / target.targetDays).ceil()} halaman per hari.', 
                                style: GoogleFonts.plusJakartaSans(fontSize: 13, color: Colors.black87)),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add_rounded, color: Colors.white),
                      label: Text('Update Progress', style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _teal,
                        padding: const EdgeInsets.symmetric(vertical: 20),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        elevation: 10,
                        shadowColor: _teal.withOpacity(0.3),
                      ),
                      onPressed: _showAddProgressDialog,
                    ),
                  )
                ],
              ),
            ),
    );
  }

  Widget _buildStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800, color: const Color(0xFF1E293B))),
        const SizedBox(height: 4),
        Text(label, style: GoogleFonts.plusJakartaSans(fontSize: 13, color: Colors.grey)),
      ],
    );
  }
}
