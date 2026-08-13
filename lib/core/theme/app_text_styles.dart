import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:watch_together/core/theme/app_colors.dart';

/// Typography scale built on Inter — a neutral, highly-legible UI typeface
/// that renders identically across every browser running the web build.
abstract final class AppTextStyles {
  static TextStyle get _base => GoogleFonts.inter(color: AppColors.textPrimary);

  static TextStyle get display => _base.copyWith(
        fontSize: 40,
        fontWeight: FontWeight.w700,
        height: 1.15,
      );

  static TextStyle get headline => _base.copyWith(
        fontSize: 22,
        fontWeight: FontWeight.w700,
        height: 1.3,
      );

  static TextStyle get title => _base.copyWith(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        height: 1.4,
      );

  static TextStyle get body => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        height: 1.45,
      );

  static TextStyle get bodyStrong => body.copyWith(fontWeight: FontWeight.w600);

  static TextStyle get caption => _base.copyWith(
        fontSize: 12,
        fontWeight: FontWeight.w400,
        color: AppColors.textSecondary,
        height: 1.4,
      );

  static TextStyle get button => _base.copyWith(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        height: 1,
      );
}
