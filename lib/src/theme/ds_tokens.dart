import 'package:flutter/material.dart';

import '../tokens/ds_brand.dart';
import '../tokens/ds_spacing.dart';

/// Controls the space available around component content.
enum DsDensity { comfortable, compact }

/// Brand-independent values used to construct semantic and component tokens.
class DsPrimitiveTokens {
  const DsPrimitiveTokens({required this.seed, required this.radius});

  final Color seed;
  final double radius;
}

/// Colors describe their purpose, including content on inverted surfaces.
class DsSemanticColors {
  const DsSemanticColors({
    required this.surface,
    required this.onSurface,
    required this.primary,
    required this.onPrimary,
    required this.inverseSurface,
    required this.onInverseSurface,
  });

  final Color surface;
  final Color onSurface;
  final Color primary;
  final Color onPrimary;
  final Color inverseSurface;
  final Color onInverseSurface;
}

class DsComponentTokens {
  const DsComponentTokens({
    required this.radius,
    required this.padding,
    required this.minHeight,
  });

  final double radius;
  final double padding;
  final double minHeight;
}

/// Resolved tokens for one brand, brightness and density.
class DsTokens extends ThemeExtension<DsTokens> {
  const DsTokens({
    required this.brand,
    required this.brightness,
    required this.density,
    required this.primitives,
    required this.colors,
    required this.component,
  });

  factory DsTokens.resolve(
    DsBrand brand, {
    Brightness brightness = Brightness.light,
    DsDensity density = DsDensity.comfortable,
  }) {
    final primitives = DsPrimitiveTokens(seed: brand.seed, radius: DsRadius.md);
    final scheme = ColorScheme.fromSeed(
      seedColor: primitives.seed,
      brightness: brightness,
    );
    return DsTokens(
      brand: brand,
      brightness: brightness,
      density: density,
      primitives: primitives,
      colors: DsSemanticColors(
        surface: scheme.surface,
        onSurface: scheme.onSurface,
        primary: scheme.primary,
        onPrimary: scheme.onPrimary,
        inverseSurface: scheme.inverseSurface,
        onInverseSurface: scheme.onInverseSurface,
      ),
      component: DsComponentTokens(
        // Ember deliberately has its own component shape, without changing
        // shared primitives or either of the other brands.
        radius: brand == DsBrand.ember ? DsRadius.sm : primitives.radius,
        padding: density == DsDensity.compact ? DsSpacing.sm : DsSpacing.md,
        minHeight: density == DsDensity.compact ? 40 : 48,
      ),
    );
  }

  final DsBrand brand;
  final Brightness brightness;
  final DsDensity density;
  final DsPrimitiveTokens primitives;
  final DsSemanticColors colors;
  final DsComponentTokens component;

  @override
  DsTokens copyWith({
    DsBrand? brand,
    Brightness? brightness,
    DsDensity? density,
    DsPrimitiveTokens? primitives,
    DsSemanticColors? colors,
    DsComponentTokens? component,
  }) => DsTokens(
    brand: brand ?? this.brand,
    brightness: brightness ?? this.brightness,
    density: density ?? this.density,
    primitives: primitives ?? this.primitives,
    colors: colors ?? this.colors,
    component: component ?? this.component,
  );

  @override
  DsTokens lerp(covariant DsTokens? other, double t) =>
      other == null || t < 0.5 ? this : other;
}

/// An explicit local scope; otherwise tokens follow the nearest Material theme.
class DsTheme extends InheritedWidget {
  const DsTheme({super.key, required this.tokens, required super.child});

  final DsTokens tokens;

  static DsTokens of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<DsTheme>();
    if (scope != null) return scope.tokens;
    final theme = Theme.of(context);
    return theme.extension<DsTokens>() ??
        DsTokens.resolve(DsBrand.aurora, brightness: theme.brightness);
  }

  @override
  bool updateShouldNotify(DsTheme oldWidget) => tokens != oldWidget.tokens;
}
