import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../../tokens/ds_spacing.dart';

enum DsButtonVariant { primary, secondary, danger }

/// Botao de acao principal do design system.
@Morphix(args: {'label': 'Continuar'}, category: 'Actions')
class DsButton extends StatelessWidget {
  const DsButton({
    required this.label,
    this.onPressed,
    this.variant = DsButtonVariant.primary,
    this.loading = false,
    this.leading,
    this.icon,
    super.key,
  });

  @Deprecated('Use DsButton instead.')
  const DsButton.legacy({
    required String label,
    VoidCallback? onPressed,
    Key? key,
  }) : this(label: label, onPressed: onPressed, key: key);

  /// Botao com icone a esquerda.
  const DsButton.icon({
    required this.label,
    required IconData this.icon,
    this.onPressed,
    this.variant = DsButtonVariant.primary,
    super.key,
  }) : loading = false,
       leading = null;

  /// Acao destrutiva, sempre em [DsButtonVariant.danger].
  factory DsButton.danger({required String label, VoidCallback? onPressed}) =>
      DsButton(
        label: label,
        onPressed: onPressed,
        variant: DsButtonVariant.danger,
      );

  final String label;
  final VoidCallback? onPressed;
  final DsButtonVariant variant;
  final bool loading;
  final Widget? leading;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final content = Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (loading)
          const SizedBox(
            width: 16,
            height: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        else if (icon != null)
          Icon(icon, size: 18)
        else if (leading != null)
          leading!,
        if (loading || icon != null || leading != null)
          const SizedBox(width: DsSpacing.sm),
        Flexible(child: Text(label)),
      ],
    );
    final enabled = loading ? null : onPressed;
    return switch (variant) {
      DsButtonVariant.primary => FilledButton(
        onPressed: enabled,
        style: FilledButton.styleFrom(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
        ),
        child: content,
      ),
      DsButtonVariant.secondary => OutlinedButton(
        onPressed: enabled,
        child: content,
      ),
      DsButtonVariant.danger => FilledButton(
        onPressed: enabled,
        style: FilledButton.styleFrom(backgroundColor: scheme.error),
        child: content,
      ),
    };
  }
}
