import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';
import 'package:morphix_ds_playground/morphix_ds_playground.dart';

/// Profile summary composed from the shared design system.
@Morphix(args: {'name': 'Ana Souza', 'role': 'Designer'}, category: 'Profile')
class ProfileCard extends StatelessWidget {
  const ProfileCard({
    required this.name,
    required this.role,
    this.onEdit,
    super.key,
  });

  final String name;
  final String role;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    return DsCard(
      title: 'Perfil',
      child: Row(
        children: [
          DsAvatar(name: name, size: DsAvatarSize.large),
          const SizedBox(width: DsSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: DsSpacing.xs),
                DsBadge(label: role),
              ],
            ),
          ),
          DsButton.icon(
            label: 'Editar perfil',
            icon: Icons.edit,
            onPressed: onEdit,
          ),
        ],
      ),
    );
  }
}
