import 'package:flutter/material.dart';

/// Central color palette. [primary] is swappable at runtime via
/// [updatePrimaryColor] / [resetPrimaryColor] so branding can be themed.
class AppColors {
  AppColors._();

  static const Color white = Colors.white;
  static const Color black = Color(0xFF020202);
  static const Color transparent = Colors.transparent;

  static const Color _defaultPrimary = Color(0xFF0A95CF);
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

  static const Color secondary = Color(0xFF5B5A57);
  static const Color textColor = Color(0xFF2D3748);
  static const Color lightTextColor = Color(0xFF717E8F);
  static const Color hint = Color(0xFF9CA3AF);

  static const Color grey = Color(0xFF9CA3AF);
  static const Color lightGrey = Color(0xFFEBECF0);
  static const Color cardColor = Color(0xFFF3F3F3);
  static const Color border = Color(0xFFD3D6DA);
  static const Color inputBorder = Color(0xFFE1E3EA);
  static const Color iconColor = Color(0xFFD0D0D0);

  static const Color success = Color(0xFF00A933);
  static const Color error = Color(0xFFEF2E33);
  static const Color red = Color(0xFFEF2E33);
  static const Color warning = Color(0xFFFBBC05);
  static const Color info = Color(0xFF0EA5E9);

  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF4CD1E5), Color(0xFF0C99D1)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
