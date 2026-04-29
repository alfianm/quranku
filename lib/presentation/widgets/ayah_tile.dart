import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/ayah.dart';

/// Widget for displaying a single Ayah with Arabic, Latin, and Translation
class AyahTile extends StatelessWidget {
  final Ayah ayah;
  final int surahNumber;
  final bool isPlaying;
  final bool isBookmarked;
  final VoidCallback onPlayTap;
  final VoidCallback onBookmarkTap;

  const AyahTile({
    super.key,
    required this.ayah,
    required this.surahNumber,
    required this.isPlaying,
    required this.isBookmarked,
    required this.onPlayTap,
    required this.onBookmarkTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isPlaying
              ? AppColors.primary.withValues(alpha: 0.4)
              : AppColors.cardBorder,
          width: isPlaying ? 1.5 : 1,
        ),
        boxShadow: isPlaying
            ? [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ]
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ─── Action Bar ───
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.primarySurface.withValues(alpha: 0.4),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(15)),
            ),
            child: Row(
              children: [
                // Ayah number badge
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    ayah.nomorAyat.toString(),
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                const Spacer(),
                // Play button
                _ActionButton(
                  icon: isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  onTap: onPlayTap,
                  isActive: isPlaying,
                ),
                const SizedBox(width: 4),
                // Bookmark button
                _ActionButton(
                  icon: isBookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  onTap: onBookmarkTap,
                  isActive: isBookmarked,
                ),
              ],
            ),
          ),

          // ─── Arabic Text ───
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Text(
              ayah.teksArab,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: GoogleFonts.amiriQuran(
                fontSize: 28,
                height: 2.2,
                color: AppColors.arabicText,
                letterSpacing: 0,
              ),
            ),
          ),

          const Divider(indent: 20, endIndent: 20),

          // ─── Latin Text ───
          if (ayah.teksLatin.isNotEmpty)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
              child: Text(
                ayah.teksLatin,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                  color: AppColors.textSecondary,
                  height: 1.6,
                ),
              ),
            ),

          // ─── Indonesian Translation ───
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: Text(
              ayah.teksIndonesia,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 14,
                color: AppColors.textPrimary,
                height: 1.6,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool isActive;

  const _ActionButton({
    required this.icon,
    required this.onTap,
    this.isActive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(10),
        child: Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
          ),
          alignment: Alignment.center,
          child: Icon(
            icon,
            size: 20,
            color: isActive ? AppColors.primary : AppColors.textTertiary,
          ),
        ),
      ),
    );
  }
}
