import 'package:flutter/material.dart';

/// Central color palette — extracted from Figma design.
/// All features reference this file; no color literals elsewhere.
class AppColors {
  AppColors._();

  // ── Brand ──────────────────────────────────────────
  static const Color primaryBlue  = Color(0xFF1A3F6F); // dark navy (logo / titles)
  static const Color accentBlue   = Color(0xFF2563EB); // bright blue (totals)
  static const Color fabBlue      = Color(0xFF1E40AF); // FAB background

  // ── Backgrounds ────────────────────────────────────
  static const Color background      = Color(0xFFF2F4F7);
  static const Color cardBackground  = Color(0xFFFFFFFF);

  // ── Status icon boxes ──────────────────────────────
  static const Color iconBoxBlue = Color(0xFFDBEAFE); // syncing
  static const Color iconBoxRed  = Color(0xFFFFE4E4); // error

  // ── Stat badge colours ─────────────────────────────
  static const Color pendingOrange       = Color(0xFFE07B39);
  static const Color pendingBadgeBg      = Color(0xFFFFF7ED);
  static const Color pendingBadgeBorder  = Color(0xFFFED7AA);

  static const Color submittedGreen      = Color(0xFF16A34A);
  static const Color submittedBadgeBg    = Color(0xFFF0FDF4);
  static const Color submittedBadgeBorder= Color(0xFFBBF7D0);

  static const Color completedGray   = Color(0xFF9CA3AF);
  static const Color completedIconBg = Color(0xFFE5E7EB);

  static const Color totalBlue = Color(0xFF2563EB);

  // ── Text ───────────────────────────────────────────
  static const Color sectionLabel = Color(0xFF374151);
  static const Color dateColor    = Color(0xFF6B7280);

  // ── Misc ───────────────────────────────────────────
  static const Color divider        = Color(0xFFE5E7EB);
  static const Color cloudIconColor = Color(0xFF60A5FA);
  static const Color dotBlue        = Color(0xFF3B82F6);

  // ── Bottom nav ─────────────────────────────────────
  static const Color navActiveBg  = Color(0xFF22C55E);
  static const Color navActiveIcon = Colors.white;
}
