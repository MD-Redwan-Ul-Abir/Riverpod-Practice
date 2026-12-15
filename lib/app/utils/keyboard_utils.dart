import 'package:flutter/material.dart';

/// Helpers for dismissing the keyboard and keeping focused fields visible.
class KeyboardUtils {
  KeyboardUtils._();

  /// Dismisses the keyboard by unfocusing the active node.
  static void dismissKeyboard(BuildContext context) {
    FocusScope.of(context).unfocus();
  }

  /// Scrolls so the currently focused widget stays visible above the keyboard.
  static void ensureFocusedItemVisible(
    BuildContext context, {
    double alignment = 0.5,
  }) {
    Scrollable.ensureVisible(
      context,
      alignment: alignment,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
}
