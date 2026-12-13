import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

/// A compact notice for helpful information.
@Morphix(args: {'message': 'Entrega gratuita para voce!'}, category: 'Feedback')
class DsNotice extends StatelessWidget {
  const DsNotice({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Chip(
      avatar: Icon(Icons.auto_awesome, color: scheme.primary),
      label: Text(message),
      backgroundColor: scheme.primaryContainer,
    );
  }
}
