import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

/// Campo de texto com rotulo e mensagem de erro.
@Morphix(args: {'label': 'E-mail'}, category: 'Inputs')
class DsTextField extends StatelessWidget {
  const DsTextField({
    required this.label,
    this.hint,
    this.errorText,
    this.obscure = false,
    this.enabled = true,
    this.onChanged,
    super.key,
  });

  final String label;
  final String? hint;
  final String? errorText;
  final bool obscure;
  final bool enabled;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: TextField(
        enabled: enabled,
        obscureText: obscure,
        onChanged: onChanged,
        decoration: InputDecoration(
          border: const OutlineInputBorder(),
          labelText: label,
          hintText: hint,
          errorText: errorText,
        ),
      ),
    );
  }
}
