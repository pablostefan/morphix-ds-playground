/// Escala de espacamento do design system (multiplos de 4).
abstract final class DsSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 20;
  @Deprecated('Use DsSpacing.md instead.')
  static const double medium = md;
  static const double lg = 24;
  static const double xl = 32;
}

/// Raios de borda.
abstract final class DsRadius {
  static const double sm = 6;
  static const double md = 10;
  static const double pill = 999;
}
