import 'package:flutter/material.dart';

/// Premium Islamic-themed color palette: soft teal, modern greens, clean whites, and subtle gradients
class AppColors {
  AppColors._();

  // ─── Primary (Soft Teal / Emerald mix) ───
  static const Color primary = Color(0xFF00B4A7); // Teal from Image 3
  static const Color primaryLight = Color(0xFF2DD4BF);
  static const Color primaryDark = Color(0xFF008D83);
  static const Color primarySurface = Color(0xFFF0FDFB); // Very soft teal background
  static const Color primaryGreen = Color(0xFF4ADE80); // Green from Image 1 & 2

  // ─── Accent (Soft Purple & Gold) ───
  static const Color accent = Color(0xFF8B5CF6); // Soft Purple from Image 3
  static const Color accentLight = Color(0xFFA78BFA);
  static const Color accentGold = Color(0xFFFBBF24); // Warm gold

  // ─── Neutrals ───
  static const Color background = Color(0xFFF8FAFC); // Clean slate
  static const Color surface = Color(0xFFFFFFFF);
  static const Color cardBorder = Color(0xFFF1F5F9);
  static const Color divider = Color(0xFFE2E8F0);

  // ─── Text ───
  static const Color textPrimary = Color(0xFF0F172A); // Slate 900
  static const Color textSecondary = Color(0xFF64748B); // Slate 500
  static const Color textTertiary = Color(0xFF94A3B8); // Slate 400
  static const Color textOnPrimary = Color(0xFFFFFFFF);

  // ─── Arabic text ───
  static const Color arabicText = Color(0xFF1E293B);

  // ─── Semantic ───
  static const Color makkiyah = Color(0xFF00B4A7);
  static const Color madaniyah = Color(0xFF8B5CF6);
  static const Color error = Color(0xFFEF4444);
  static const Color success = Color(0xFF10B981);

  // ─── Gradient ───
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF2DD4BF), Color(0xFF00B4A7)], // Teal gradient
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient headerGradient = LinearGradient(
    colors: [Color(0xFF00B4A7), Color(0xFF008D83)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient premiumGradient = LinearGradient(
    colors: [Color(0xFF00B4A7), Color(0xFF8B5CF6)], // Teal to Purple (Image 3)
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient greenGradient = LinearGradient(
    colors: [Color(0xFF34D399), Color(0xFF059669)], // Green gradient (Image 1 & 2)
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}
