import 'package:flutter/material.dart';

/// Elevation via layered shadows rather than Material's default dark-theme
/// tonal-overlay elevation, which barely reads on a near-black background.
/// Each preset stacks a tight, darker shadow (contact) with a softer,
/// larger one (ambient depth).
abstract final class AppShadows {
  static const List<BoxShadow> low = [
    BoxShadow(color: Color(0x66000000), blurRadius: 2, offset: Offset(0, 1)),
    BoxShadow(color: Color(0x40000000), blurRadius: 6, offset: Offset(0, 2)),
  ];

  static const List<BoxShadow> medium = [
    BoxShadow(color: Color(0x73000000), blurRadius: 4, offset: Offset(0, 2)),
    BoxShadow(color: Color(0x4D000000), blurRadius: 16, offset: Offset(0, 6)),
  ];
}
