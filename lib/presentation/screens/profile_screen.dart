import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

const _teal = Color(0xFF144B50);

const _bg = Color(0xFFF5F5F8);
const _border = Color(0xFFDDE3EA);
const _dark = Color(0xFF1E293B);
const _muted = Color(0xFF94A3B8);
const _cardBg = Color(0xFFEEF2F6);

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: _bg,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        scrolledUnderElevation: 0,
        centerTitle: true,
        title: Text(
          'Profil Saya',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: _dark,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ─── Guest Account Card (Optional Login) ───
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: _cardBg,
                      shape: BoxShape.circle,
                      border: Border.all(color: _border, width: 2),
                    ),
                    child: const Icon(Icons.person_rounded, size: 40, color: _muted),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Pengguna Tamu',
                    style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800, color: _dark),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Data tersimpan secara lokal di perangkat Anda.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.plusJakartaSans(fontSize: 13, color: _muted),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // TODO: Implement Login Flow
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Fitur login sedang dikembangkan')),
                        );
                      },
                      icon: const Icon(Icons.cloud_sync_rounded, size: 20),
                      label: Text(
                        'Masuk / Daftar Akun',
                        style: GoogleFonts.plusJakartaSans(fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: _teal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                        elevation: 0,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ─── Settings Section ───
            Text(
              'PENGATURAN UMUM',
              style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w700, color: _muted, letterSpacing: 1),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  _SettingsTile(icon: Icons.notifications_active_outlined, title: 'Notifikasi Adzan', subtitle: 'Atur suara dan pengingat waktu shalat', onTap: () => _showAdzanSettings(context)),
                  const Divider(height: 1, color: _border, indent: 60, endIndent: 20),
                  _SettingsTile(icon: Icons.text_format_rounded, title: 'Tampilan Bacaan', subtitle: 'Ukuran huruf dan terjemahan', onTap: () => _showReadingSettings(context)),
                  const Divider(height: 1, color: _border, indent: 60, endIndent: 20),
                  _SettingsTile(icon: Icons.dark_mode_outlined, title: 'Tema Aplikasi', subtitle: 'Sistem', onTap: () => _showThemeSettings(context)),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // ─── Support Section ───
            Text(
              'BANTUAN & INFORMASI',
              style: GoogleFonts.plusJakartaSans(fontSize: 12, fontWeight: FontWeight.w700, color: _muted, letterSpacing: 1),
            ),
            const SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 10)],
              ),
              child: Column(
                children: [
                  _SettingsTile(icon: Icons.help_outline_rounded, title: 'Pusat Bantuan', onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Membuka Pusat Bantuan...')));
                  }),
                  const Divider(height: 1, color: _border, indent: 60, endIndent: 20),
                  _SettingsTile(icon: Icons.star_border_rounded, title: 'Beri Rating Aplikasi', onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Mengarahkan ke Play Store/App Store...')));
                  }),
                  const Divider(height: 1, color: _border, indent: 60, endIndent: 20),
                  _SettingsTile(icon: Icons.info_outline_rounded, title: 'Tentang QuranKu', subtitle: 'Versi 1.0.0', onTap: () => _showAboutApp(context)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showAdzanSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Notifikasi Adzan', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800, color: _dark)),
            const SizedBox(height: 16),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: _teal,
              title: Text('Subuh', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600)),
              value: true,
              onChanged: (v) {},
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: _teal,
              title: Text('Dzuhur', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600)),
              value: true,
              onChanged: (v) {},
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: _teal,
              title: Text('Ashar', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600)),
              value: true,
              onChanged: (v) {},
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: _teal,
              title: Text('Maghrib', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600)),
              value: true,
              onChanged: (v) {},
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: _teal,
              title: Text('Isya', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600)),
              value: true,
              onChanged: (v) {},
            ),
          ],
        ),
      ),
    );
  }

  void _showReadingSettings(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (context) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tampilan Bacaan', style: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w800, color: _dark)),
            const SizedBox(height: 24),
            Text('Ukuran Huruf Arab', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600)),
            Slider(value: 0.5, activeColor: _teal, inactiveColor: _cardBg, onChanged: (v) {}),
            const SizedBox(height: 16),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: _teal,
              title: Text('Tampilkan Terjemahan', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600)),
              value: true,
              onChanged: (v) {},
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              activeColor: _teal,
              title: Text('Tampilkan Transliterasi (Latin)', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600)),
              value: true,
              onChanged: (v) {},
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: _teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                child: Text('Simpan Pengaturan', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showThemeSettings(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Tema Aplikasi', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w800, color: _dark)),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile(
              activeColor: _teal,
              title: Text('Sistem (Default)', style: GoogleFonts.plusJakartaSans()),
              value: 0,
              groupValue: 0,
              onChanged: (v) => Navigator.pop(context),
            ),
            RadioListTile(
              activeColor: _teal,
              title: Text('Terang', style: GoogleFonts.plusJakartaSans()),
              value: 1,
              groupValue: 0,
              onChanged: (v) => Navigator.pop(context),
            ),
            RadioListTile(
              activeColor: _teal,
              title: Text('Gelap', style: GoogleFonts.plusJakartaSans()),
              value: 2,
              groupValue: 0,
              onChanged: (v) => Navigator.pop(context),
            ),
          ],
        ),
      ),
    );
  }

  void _showAboutApp(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'QuranKu',
      applicationVersion: '1.0.0',
      applicationIcon: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: _teal, borderRadius: BorderRadius.circular(12)),
        child: const Icon(Icons.menu_book_rounded, color: Colors.white, size: 32),
      ),
      applicationLegalese: '© 2026 QuranKu App. All rights reserved.\nDikembangkan untuk kenyamanan ibadah Anda.',
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SettingsTile({required this.icon, required this.title, this.subtitle, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: _cardBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: _teal, size: 22),
      ),
      title: Text(
        title,
        style: GoogleFonts.plusJakartaSans(fontSize: 15, fontWeight: FontWeight.w600, color: _dark),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: GoogleFonts.plusJakartaSans(fontSize: 13, color: _muted),
            )
          : null,
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: _muted),
    );
  }
}
