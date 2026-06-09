import 'package:flutter/material.dart';
import 'app_colors.dart';

/// Centralised text-style tokens.
/// Every widget that needs a TextStyle should use one of these
/// (or derive from it) rather than inlining raw style values.
class AppTextStyles {
  AppTextStyles._();

  // ── Logo / brand ───────────────────────────────────
  static const TextStyle logoTitle = TextStyle(
    fontSize: 26,
    fontWeight: FontWeight.w800,
    color: AppColors.primaryBlue,
    fontFamily: 'Cairo',
    height: 1.1,
  );

  static const TextStyle logoSubtitle = TextStyle(
    fontSize: 12,
    color: AppColors.dateColor,
    fontFamily: 'Cairo',
  );

  // ── Section headers ("اليوم" / "أمس") ─────────────
  static const TextStyle sectionHeader = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.w700,
    color: AppColors.sectionLabel,
    fontFamily: 'Cairo',
  );

  // ── Session card ───────────────────────────────────
  static const TextStyle cardTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: Color(0xFF111827),
    fontFamily: 'Cairo',
  );

  static const TextStyle cardDate = TextStyle(
    fontSize: 13,
    color: AppColors.dateColor,
    fontFamily: 'Cairo',
  );

  // ── Stat badges ────────────────────────────────────
  static const TextStyle statValue = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    fontFamily: 'Cairo',
  );

  static const TextStyle statLabel = TextStyle(
    fontSize: 12,
    color: AppColors.dateColor,
    fontFamily: 'Cairo',
  );

  static const TextStyle totalValue = TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    fontFamily: 'Cairo',
  );

  // ── FAB label ──────────────────────────────────────
  static const TextStyle fabLabel = TextStyle(
    fontSize: 16,
    fontWeight: FontWeight.w700,
    fontFamily: 'Cairo',
  );

  // ── Nav item label ─────────────────────────────────
  static TextStyle navLabel({required bool isActive}) => TextStyle(
        fontSize: 12,
        fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
        color: isActive ? AppColors.navActiveBg : AppColors.dateColor,
        fontFamily: 'Cairo',
      );
}
