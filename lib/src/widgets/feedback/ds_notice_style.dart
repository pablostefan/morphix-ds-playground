part of 'ds_notice.dart';

/// Cores resolvidas a partir dos tokens semânticos do tema ativo.
class DsNoticeStyle {
  const DsNoticeStyle({required this.background, required this.foreground});

  final Color background;
  final Color foreground;

  static DsNoticeStyle resolve(
    DsTokens tokens,
    DsNoticeVariant variant, {
    required bool inverted,
  }) {
    final colors = tokens.colors;
    if (inverted) {
      return DsNoticeStyle(
        background: colors.inverseSurface,
        foreground: colors.onInverseSurface,
      );
    }
    return switch (variant) {
      DsNoticeVariant.neutral => DsNoticeStyle(
        background: colors.surface,
        foreground: colors.onSurface,
      ),
      DsNoticeVariant.highlighted => DsNoticeStyle(
        background: colors.primary,
        foreground: colors.onPrimary,
      ),
    };
  }
}
