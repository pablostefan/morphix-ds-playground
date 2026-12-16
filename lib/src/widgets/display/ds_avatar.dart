import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

enum DsAvatarSize {
  small(24),
  medium(40),
  large(64);

  const DsAvatarSize(this.dimension);
  final double dimension;
}

/// Avatar com iniciais, ou imagem quando [image] e informada.
@Morphix(args: {'name': 'Ana Souza'}, category: 'Display')
class DsAvatar extends StatelessWidget {
  const DsAvatar({
    required this.name,
    this.size = DsAvatarSize.medium,
    this.image,
    super.key,
  });

  final String name;
  final DsAvatarSize size;
  final ImageProvider? image;

  String get _initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    return parts.take(2).map((p) => p.isEmpty ? '' : p[0].toUpperCase()).join();
  }

  @override
  Widget build(BuildContext context) {
    final label = name.trim();
    final avatar = CircleAvatar(
      radius: size.dimension / 2,
      backgroundImage: image,
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
      child: image == null
          ? Text(_initials, style: TextStyle(fontSize: size.dimension / 3))
          : null,
    );
    if (label.isEmpty) return avatar;
    return Semantics(label: label, excludeSemantics: true, child: avatar);
  }
}
