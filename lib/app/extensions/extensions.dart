import 'package:flutter/material.dart';

/// `12.height` / `8.width` shorthands for spacing.
extension SizeBox on num {
  SizedBox get height => SizedBox(height: toDouble());
  SizedBox get width => SizedBox(width: toDouble());
}

/// Opacity helper that avoids the deprecated `withOpacity`.
extension ColorOpacityHelper on Color {
  Color withOpacityValue(double opacity) =>
      withAlpha((opacity * 255).round());
}

/// ISO-ish week-of-year for a [DateTime].
extension WeekOfYear on DateTime {
  int get weekOfYear {
    final firstDayOfYear = DateTime(year, 1, 1);
    final daysSinceFirstDay =
        difference(firstDayOfYear).inDays + firstDayOfYear.weekday;
    return (daysSinceFirstDay / 7).ceil();
  }
}
