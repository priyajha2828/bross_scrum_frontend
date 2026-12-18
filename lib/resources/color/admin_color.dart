import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // ============================================================
  // THEME
  // ============================================================

  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  // ============================================================
  // PRIMARY
  // ============================================================

  static Color primary(BuildContext context) =>
      isDark(context) ? const Color(0xFF4C9AFF) : const Color(0xFF0052CC);

  static Color primaryLight(BuildContext context) =>
      isDark(context) ? const Color(0xFF1E3A5F) : const Color(0xFFE9F2FF);

  static Color primaryDark(BuildContext context) =>
      isDark(context) ? const Color(0xFF2684FF) : const Color(0xFF0747A6);

  static Color secondary(BuildContext context) =>
      isDark(context) ? const Color(0xFF60A5FA) : const Color(0xFF4C9AFF);

  // ============================================================
  // BACKGROUND
  // ============================================================

  static Color background(BuildContext context) =>
      isDark(context) ? const Color(0xFF111827) : const Color(0xFFF7F8FC);

  static Color surface(BuildContext context) =>
      isDark(context) ? const Color(0xFF1F2937) : Colors.white;

  static Color cardBackground(BuildContext context) =>
      isDark(context) ? const Color(0xFF1F2937) : Colors.white;

  // ============================================================
  // TEXT
  // ============================================================

  static Color black(BuildContext context) =>
      isDark(context) ? Colors.white : const Color(0xFF172B4D);

  static Color textPrimary(BuildContext context) =>
      isDark(context) ? Colors.white : const Color(0xFF172B4D);

  static Color grey(BuildContext context) =>
      isDark(context) ? const Color(0xFF9CA3AF) : const Color(0xFF6B778C);

  static Color textSecondary(BuildContext context) =>
      isDark(context) ? const Color(0xFF9CA3AF) : const Color(0xFF6B778C);

  static Color textLight(BuildContext context) =>
      isDark(context) ? const Color(0xFF6B7280) : const Color(0xFF8993A4);

  // ============================================================
  // BORDER / DIVIDER
  // ============================================================

  static Color border(BuildContext context) =>
      isDark(context) ? const Color(0xFF374151) : const Color(0xFFDFE1E6);

  static Color divider(BuildContext context) =>
      isDark(context) ? const Color(0xFF374151) : const Color(0xFFEBECF0);

  // ============================================================
  // STATUS
  // ============================================================

  static Color success(BuildContext context) =>
      isDark(context) ? const Color(0xFF4ADE80) : const Color(0xFF36B37E);

  static Color warning(BuildContext context) =>
      isDark(context) ? const Color(0xFFFCD34D) : const Color(0xFFFFAB00);

  static Color danger(BuildContext context) =>
      isDark(context) ? const Color(0xFFF87171) : const Color(0xFFFF5630);

  // ============================================================
  // ACTIVE
  // ============================================================

  static Color active(BuildContext context) =>
      isDark(context) ? const Color(0xFF4ADE80) : const Color(0xFF36B37E);

  static Color activeBackground(BuildContext context) =>
      isDark(context) ? const Color(0xFF064E3B) : const Color(0xFFE3FCEF);

  // ============================================================
  // COMPLETED
  // ============================================================

  static Color completed(BuildContext context) =>
      isDark(context) ? const Color(0xFF60A5FA) : const Color(0xFF0052CC);

  static Color completedBackground(BuildContext context) =>
      isDark(context) ? const Color(0xFF1E3A5F) : const Color(0xFFE9F2FF);

  // ============================================================
  // ARCHIVED
  // ============================================================

  static Color archived(BuildContext context) =>
      isDark(context) ? const Color(0xFF9CA3AF) : const Color(0xFF6B778C);

  static Color archivedBackground(BuildContext context) =>
      isDark(context) ? const Color(0xFF374151) : const Color(0xFFEBECF0);

  // ============================================================
  // PENDING
  // ============================================================

  static Color pending(BuildContext context) =>
      isDark(context) ? const Color(0xFFFCD34D) : const Color(0xFFFFAB00);

  static Color pendingBackground(BuildContext context) =>
      isDark(context) ? const Color(0xFF78350F) : const Color(0xFFFFF0B3);

  // ============================================================
  // PROGRESS
  // ============================================================

  static Color progress(BuildContext context) =>
      isDark(context) ? const Color(0xFF4C9AFF) : const Color(0xFF0052CC);

  static Color progressBackground(BuildContext context) =>
      isDark(context) ? const Color(0xFF374151) : const Color(0xFFDFE1E6);

  // ============================================================
  // PROJECT ICON
  // ============================================================

  static Color projectIcon(BuildContext context) =>
      isDark(context) ? const Color(0xFF60A5FA) : const Color(0xFF0052CC);

  static Color projectIconBackground(BuildContext context) =>
      isDark(context) ? const Color(0xFF1E3A5F) : const Color(0xFFE9F2FF);

  // ============================================================
  // ACTION
  // ============================================================

  static Color edit(BuildContext context) =>
      isDark(context) ? const Color(0xFF60A5FA) : const Color(0xFF0052CC);

  static Color delete(BuildContext context) =>
      isDark(context) ? const Color(0xFFF87171) : const Color(0xFFFF5630);

  // ============================================================
  // EXTRA
  // ============================================================

  static Color lightBlue(BuildContext context) =>
      isDark(context) ? const Color(0xFF1E3A5F) : const Color(0xFFE9F2FF);

  // ============================================================
  // COMMON
  // ============================================================

  static const Color white = Colors.white;

  static const Color transparent = Colors.transparent;
}
