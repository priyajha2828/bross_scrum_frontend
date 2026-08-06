import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static bool isDark(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark;

  // Primary Colors
  static Color primary(BuildContext context) =>
      isDark(context) ? const Color(0xFF4C9AFF) : const Color(0xFF0052CC);

  static Color secondary(BuildContext context) =>
      isDark(context) ? const Color(0xFF60A5FA) : const Color(0xFF4C9AFF);

  // Background
  static Color background(BuildContext context) =>
      isDark(context) ? const Color(0xFF111827) : const Color(0xFFF7F8FC);

  // Surface / Card
  static Color surface(BuildContext context) =>
      isDark(context) ? const Color(0xFF1F2937) : Colors.white;

  // Text
  static Color black(BuildContext context) =>
      isDark(context) ? Colors.white : const Color(0xFF172B4D);

  static Color grey(BuildContext context) =>
      isDark(context) ? const Color(0xFF9CA3AF) : const Color(0xFF6B778C);

  // Border
  static Color border(BuildContext context) =>
      isDark(context) ? const Color(0xFF374151) : const Color(0xFFDFE1E6);

  // Status Colors
  static Color success(BuildContext context) =>
      isDark(context) ? const Color(0xFF4ADE80) : const Color(0xFF36B37E);

  static Color warning(BuildContext context) =>
      isDark(context) ? const Color(0xFFFCD34D) : const Color(0xFFFFAB00);

  static Color danger(BuildContext context) =>
      isDark(context) ? const Color(0xFFF87171) : const Color(0xFFFF5630);

  // Extra Colors
  static Color lightBlue(BuildContext context) =>
      isDark(context) ? const Color(0xFF1E3A5F) : const Color(0xFFE9F2FF);

  // Common Colors
  static const Color white = Colors.white;
  static const Color transparent = Colors.transparent;
}