import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class CurrencyInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    if (newValue.text.isEmpty) return newValue;
    String newText = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (newText.isEmpty) return newValue.copyWith(text: '');
    String formatted = newText.replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');
    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}

class ZakatCalculatorScreen extends StatefulWidget {
  const ZakatCalculatorScreen({super.key});

  @override
  State<ZakatCalculatorScreen> createState() => _ZakatCalculatorScreenState();
}

class _ZakatCalculatorScreenState extends State<ZakatCalculatorScreen> {
  static const _teal = Color(0xFF144B50);
  static const _gold = Color(0xFFD3A052);
  static const _bg = Color(0xFFF5F5F8);

  final _maalController = TextEditingController();
  final _fitrahController = TextEditingController();

  int _totalMaal = 0;
  int _totalFitrah = 0;
  int _hargaBerasPerKg = 15000;

  @override
  void dispose() {
    _maalController.dispose();
    _fitrahController.dispose();
    super.dispose();
  }

  void _calculateMaal() {
    final amountText = _maalController.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (amountText.isEmpty) {
      setState(() => _totalMaal = 0);
      return;
    }
    final amount = int.parse(amountText);
    // Nisab sekitar 85 gram emas. Asumsi 1 gram = Rp1.000.000 -> Nisab = 85.000.000
    // Zakat = 2.5% dari total harta (jika sudah haul/setahun dan mencapai nisab)
    if (amount >= 85000000) {
      setState(() => _totalMaal = (amount * 0.025).toInt());
    } else {
      setState(() => _totalMaal = 0);
    }
  }

  void _calculateFitrah() {
    final amountText = _fitrahController.text.replaceAll(RegExp(r'[^0-9]'), '');
    if (amountText.isEmpty) {
      setState(() => _totalFitrah = 0);
      return;
    }
    final amount = int.parse(amountText);
    // Zakat Fitrah per orang = 2.5 kg beras * harga beras per kg
    setState(() => _totalFitrah = (amount * 2.5 * _hargaBerasPerKg).toInt());
  }

  String _formatRp(int amount) {
    return 'Rp' + amount.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (Match m) => '${m[1]}.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12)),
            child: const Icon(Icons.arrow_back_ios_rounded, color: _teal, size: 18),
          ),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Kalkulator Zakat', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B))),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Zakat Maal ───
            _buildSectionHeader('Zakat Maal (Harta)', 'Untuk harta simpanan yang mengendap 1 tahun (haul).'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))]),
              child: Column(
                children: [
                  TextField(
                    controller: _maalController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [
                      FilteringTextInputFormatter.digitsOnly,
                      CurrencyInputFormatter(),
                    ],
                    onChanged: (v) => _calculateMaal(),
                    decoration: InputDecoration(
                      labelText: 'Total Harta Setahun (Rp)',
                      labelStyle: GoogleFonts.plusJakartaSans(color: const Color(0xFF94A3B8)),
                      prefixText: 'Rp ',
                      prefixStyle: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, color: const Color(0xFF1E293B)),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFDDE3EA))),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: _teal)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, size: 16, color: _gold),
                      const SizedBox(width: 8),
                      Expanded(child: Text('Nisab (batas minimum): ~Rp 85.000.000 (85 gr emas)', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: const Color(0xFF94A3B8)))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: _teal.withValues(alpha: 0.05), borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      children: [
                        Text('Wajib Dibayar (2.5%)', style: GoogleFonts.plusJakartaSans(fontSize: 13, color: const Color(0xFF94A3B8))),
                        const SizedBox(height: 4),
                        Text(_totalMaal > 0 ? _formatRp(_totalMaal) : 'Belum wajib zakat', style: GoogleFonts.plusJakartaSans(fontSize: _totalMaal > 0 ? 24 : 16, fontWeight: FontWeight.w800, color: _teal)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),

            // ─── Zakat Fitrah ───
            _buildSectionHeader('Zakat Fitrah', 'Wajib ditunaikan di bulan Ramadhan sebelum Idul Fitri.'),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(24), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.03), blurRadius: 10, offset: const Offset(0, 4))]),
              child: Column(
                children: [
                  TextField(
                    controller: _fitrahController,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: (v) => _calculateFitrah(),
                    decoration: InputDecoration(
                      labelText: 'Jumlah Jiwa (Orang)',
                      labelStyle: GoogleFonts.plusJakartaSans(color: const Color(0xFF94A3B8)),
                      prefixIcon: const Icon(Icons.people_rounded, color: Color(0xFF94A3B8)),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: Color(0xFFDDE3EA))),
                      focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: _teal)),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.info_outline_rounded, size: 16, color: _gold),
                      const SizedBox(width: 8),
                      Expanded(child: Text('Perhitungan: 2.5 Kg beras per jiwa. Asumsi Rp ${_formatRp(_hargaBerasPerKg)}/Kg.', style: GoogleFonts.plusJakartaSans(fontSize: 12, color: const Color(0xFF94A3B8)))),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(color: _gold.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
                    child: Column(
                      children: [
                        Text('Total Zakat Fitrah', style: GoogleFonts.plusJakartaSans(fontSize: 13, color: const Color(0xFF94A3B8))),
                        const SizedBox(height: 4),
                        Text(_formatRp(_totalFitrah), style: GoogleFonts.plusJakartaSans(fontSize: 24, fontWeight: FontWeight.w800, color: _gold)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w800, color: const Color(0xFF1E293B))),
        const SizedBox(height: 4),
        Text(subtitle, style: GoogleFonts.plusJakartaSans(fontSize: 13, color: const Color(0xFF94A3B8))),
      ],
    );
  }
}
