import 'package:flutter/material.dart';

/// A single dark-grey palette — Linear/Vercel-inspired: slate rather than
/// true black, muted indigo accent, elevation communicated by a subtle
/// lightening per surface layer, not by Material's default tonal-overlay
/// elevation. There is no light-mode counterpart — the product brief is
/// "one premium dark theme," not an unfinished light mode.
abstract final class AppColors {
  // Surfaces, darkest to lightest — background, then panels, then cards,
  // then things drawn on top of those (menus, dialogs, tooltips).
  static const Color background = Color(0xFF0B0C0E);
  static const Color surface = Color(0xFF131417);
  static const Color surfaceElevated = Color(0xFF17181C);
  static const Color surfaceSunken = Color(0xFF1C1D22);
  static const Color surfaceHover = Color(0xFF1F2025);
  static const Color surfaceOverlay = Color(0xFF202226);

  static const Color border = Color(0xFF26272C);
  static const Color borderSubtle = Color(0xFF1D1E22);

  // Text
  static const Color textPrimary = Color(0xFFEDEDEF);
  static const Color textSecondary = Color(0xFF9BA1AC);
  static const Color textTertiary = Color(0xFF5F6570);
  static const Color textOnAccent = Color(0xFFFFFFFF);

  // Brand / accent — muted indigo, not neon.
  static const Color primary = Color(0xFF5B6EF5);
  static const Color primaryHover = Color(0xFF6E80F7);
  static const Color primaryPressed = Color(0xFF4A5AE0);
  // Solid dark-indigo tint for chips/avatars — primary at low opacity over
  // near-black surfaces reads muddy, so this is a hand-picked solid color.
  static const Color primaryTint = Color(0xFF20244A);
  static const Color onPrimaryTint = Color(0xFFAEB8FB);

  // Status
  static const Color online = Color(0xFF3ECF8E);
  static const Color danger = Color(0xFFF2545B);
  static const Color warning = Color(0xFFF5A623);
}
