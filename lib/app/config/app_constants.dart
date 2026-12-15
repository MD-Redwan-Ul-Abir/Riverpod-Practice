import 'package:flutter/material.dart';

/// App-wide constant values (spacing, durations, radii, etc.).
class AppConstants {
  AppConstants._();

  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 350);

  static const double defaultPadding = 16.0;
  static const double defaultRadius = 12.0;

  static const EdgeInsets screenPadding = EdgeInsets.all(defaultPadding);
}
