import 'package:flutter/material.dart';

/// Central color palette configured for the assignment theme.
/// [primary] can be updated or reset at runtime via [updatePrimaryColor]
/// and [resetPrimaryColor].
class AppColors {
  AppColors._();

  // Core palette from assignment brief
  static const Color _defaultPrimary = Color(0xFF0891B2); // Deep Cyan / Teal
  static const Color primarySoft = Color(0xFFE6F6FA); // Light Ice Cyan tint
  static const Color secondary = Color(0xFF0F2530); // Deep Navy / Slate
  static const Color error = Color(0xFFE5484D); // Alert / Error Crimson

  static Color _dynamicPrimary = _defaultPrimary;
  static Color get primary => _dynamicPrimary;

  static void updatePrimaryColor(Color? newColor) {
    if (newColor != null) {
      _dynamicPrimary = newColor;
    }
  }

  static void resetPrimaryColor() {
    _dynamicPrimary = _defaultPrimary;
  }

  // Neutrals (Light mode)
  static const Color white = Color(0xFFFFFFFF);
  static const Color backgroundLight = Color(0xFFF8FBFD);
  static const Color surfaceLight = Color(0xFFFFFFFF);
  static const Color cardColor = Color(0xFFF3F7F9);
  static const Color textColor = Color(0xFF0F2530);
  static const Color lightTextColor = Color(0xFF526670);
  static const Color mutedText = Color(0xFF71828B);
  static const Color hint = Color(0xFF94A3B8);

  // Neutrals (Dark mode)
  static const Color backgroundDark = Color(0xFF09141A);
  static const Color surfaceDark = Color(0xFF0F2530);
  static const Color cardDark = Color(0xFF142F3D);
  static const Color textDark = Color(0xFFF1F7F9);
  static const Color lightTextDark = Color(0xFFB3C5CE);

  // Borders, dividers & icons
  static const Color grey = Color(0xFF94A3B8);
  static const Color lightGrey = Color(0xFFE6F0F4);
  static const Color border = Color(0xFFD5E2E8);
  static const Color inputBorder = Color(0xFFCBD9E0);
  static const Color iconColor = Color(0xFF64748B);

  // Semantic accents
  static const Color success = Color(0xFF0E9F6E);
  static const Color red = error;
  static const Color warning = Color(0xFFD97706);
  static const Color info = _defaultPrimary;

  // Read / Unread helpers for notice cards
  static const Color unreadBadgeBg = primarySoft;
  static const Color unreadBorder = Color(0xFF7DD3E8);
  static const Color readCardBg = Color(0xFFF8FAFC);

  static LinearGradient get primaryGradient => LinearGradient(
    colors: [primarySoft, primary],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
