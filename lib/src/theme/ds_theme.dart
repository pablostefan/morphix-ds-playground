import 'package:flutter/material.dart';

import '../tokens/ds_brand.dart';
import '../tokens/ds_spacing.dart';

/// Monta o [ThemeData] de uma [DsBrand] no brilho pedido.
ThemeData buildDsTheme(
  DsBrand brand, {
  Brightness brightness = Brightness.light,
}) {
  final scheme = ColorScheme.fromSeed(
    seedColor: brand.seed,
    brightness: brightness,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    fontFamily: brand.fontFamily,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DsRadius.md),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DsRadius.md),
      ),
    ),
  );
}
