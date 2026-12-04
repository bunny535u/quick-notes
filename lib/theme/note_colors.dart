import 'package:flutter/material.dart';

/// Pastel card colors for notes in light and dark themes.
class NoteColors {
  static const List<Color> lightPalette = [
    Color(0xFFFFFFFF), // Default
    Color(0xFFFFF3CD), // Warm Yellow
    Color(0xFFD1E7DD), // Mint Green
    Color(0xFFCFE2FF), // Soft Blue
    Color(0xFFF8D7DA), // Rose Pink
    Color(0xFFE2D9F3), // Lavender
  ];

  static const List<Color> darkPalette = [
    Color(0xFF1E1E24), // Default
    Color(0xFF3A3219), // Warm Amber
    Color(0xFF1B362B), // Deep Mint
    Color(0xFF1A2D46), // Deep Blue
    Color(0xFF3D1F24), // Deep Rose
    Color(0xFF2B223D), // Deep Lavender
  ];

  static Color resolve(BuildContext context, int index) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final palette = isDark ? darkPalette : lightPalette;
    return palette[index.clamp(0, palette.length - 1)];
  }
}
