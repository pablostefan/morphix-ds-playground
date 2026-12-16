import 'package:flutter/material.dart';

import '../tokens/ds_brand.dart';
import '../tokens/ds_spacing.dart';
import 'ds_tokens.dart';

/// Monta o [ThemeData] de uma [DsBrand] no brilho pedido.
ThemeData buildDsTheme(
  DsBrand brand, {
  Brightness brightness = Brightness.light,
  DsDensity density = DsDensity.comfortable,
}) {
  final scheme = ColorScheme.fromSeed(
    seedColor: brand.seed,
    brightness: brightness,
  );
  return ThemeData(
    useMaterial3: true,
    extensions: [
      DsTokens.resolve(brand, brightness: brightness, density: density),
    ],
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
