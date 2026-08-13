/// An 8px spacing scale, as the product brief explicitly calls for.
/// Named steps instead of raw numbers keep paddings consistent across
/// features without a design-system package.
abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;
  static const double xxl = 48;
}

abstract final class AppRadius {
  static const double sm = 8;
  static const double md = 10;
  static const double lg = 16;
  static const double xl = 20;
  static const double pill = 999;
}
