import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../../theme/ds_tokens.dart';

part 'ds_notice_style.dart';
part 'ds_notice_variant.dart';

/// Uma mensagem curta para acompanhar uma tarefa.
@Morphix(args: {'message': 'Tudo pronto para continuar.'}, category: 'Feedback')
class DsNotice extends StatelessWidget {
  const DsNotice({
    required this.message,
    this.variant = DsNoticeVariant.neutral,
    this.inverted = false,
    this.showIcon = true,
    this.duration = const Duration(milliseconds: 200),
    @Deprecated('Use showIcon instead.') this.showLeadingIcon,
    super.key,
  });

  final String message;
  final DsNoticeVariant variant;
  final bool inverted;
  final bool showIcon;
  final Duration duration;

  /// Mantido para consumidores existentes; quando informado prevalece sobre showIcon.
  @Deprecated('Use showIcon instead.')
  final bool? showLeadingIcon;

  @override
  Widget build(BuildContext context) {
    final tokens = DsTheme.of(context);
    final style = DsNoticeStyle.resolve(tokens, variant, inverted: inverted);
    return AnimatedContainer(
      duration: duration,
      constraints: BoxConstraints(minHeight: tokens.component.minHeight),
      padding: EdgeInsets.all(tokens.component.padding),
      decoration: BoxDecoration(
        color: style.background,
        borderRadius: BorderRadius.circular(tokens.component.radius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showLeadingIcon ?? showIcon) ...[
            DsNoticeIcon(variant: variant, color: style.foreground),
            SizedBox(width: tokens.component.padding / 2),
          ],
          Flexible(
            child: Text(message, style: TextStyle(color: style.foreground)),
          ),
        ],
      ),
    );
  }
}

/// Ícone decorativo próprio da mensagem; o texto fornece seu significado.
class DsNoticeIcon extends StatelessWidget {
  const DsNoticeIcon({required this.variant, required this.color, super.key});

  final DsNoticeVariant variant;
  final Color color;

  @override
  Widget build(BuildContext context) =>
      ExcludeSemantics(child: Icon(variant.icon, color: color, size: 20));
}
