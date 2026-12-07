import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Backgrounds
  static const Color background       = Color(0xFF0A0A0F);
  static const Color surface          = Color(0xFF141420);
  static const Color surfaceVariant   = Color(0xFF1E1E2E);
  static const Color card             = Color(0xFF1A1A28);

  // Accent
  static const Color primary          = Color(0xFF6C63FF);
  static const Color primaryLight     = Color(0xFF8B84FF);
  static const Color secondary        = Color(0xFFFF6584);
  static const Color accent           = Color(0xFF43E97B);

  // Timeline
  static const Color timelineTrack    = Color(0xFF1C1C2C);
  static const Color clipColor        = Color(0xFF2D2D45);
  static const Color clipSelected     = Color(0xFF6C63FF);
  static const Color playhead         = Color(0xFFFF4B6E);

  // Text
  static const Color textPrimary      = Color(0xFFFFFFFF);
  static const Color textSecondary    = Color(0xFFB0B0CC);
  static const Color textHint         = Color(0xFF606080);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [Color(0xFF6C63FF), Color(0xFF43E97B)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient darkGradient = LinearGradient(
    colors: [Color(0xFF0A0A0F), Color(0xFF141420)],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Filters preview gradient presets
  static const List<List<Color>> filterPreviews = [
    [Color(0xFFFFFFFF), Color(0xFFE0E0E0)],  // Normal
    [Color(0xFFB0A090), Color(0xFF907060)],  // Vintage
    [Color(0xFFA0A0A0), Color(0xFF606060)],  // B&W
    [Color(0xFFFF9966), Color(0xFFFF5E62)],  // Warm
    [Color(0xFF667EEA), Color(0xFF764BA2)],  // Cool
    [Color(0xFF43E97B), Color(0xFF38F9D7)],  // Fresh
    [Color(0xFFF093FB), Color(0xFFF5576C)],  // Neon
    [Color(0xFF4FACFE), Color(0xFF00F2FE)],  // Ocean
  ];
}
