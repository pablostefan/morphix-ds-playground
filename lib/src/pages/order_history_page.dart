import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../widgets/actions/ds_button.dart';
import '../widgets/display/ds_avatar.dart';
import '../widgets/display/ds_badge.dart';
import '../widgets/display/ds_card.dart';
import '../widgets/feedback/ds_banner.dart';

/// A realistic orders page composed from the playground design system.
@MorphixPage(category: 'Pages')
class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My orders'),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: DsAvatar(name: 'Ana Souza', size: DsAvatarSize.small),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'Your recent orders, Ana',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          const DsBanner(
            message: 'Track your latest purchases in one place.',
            kind: DsBannerKind.info,
          ),
          const SizedBox(height: 24),
          DsCard(
            title: 'Order #MX-1048',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  children: [
                    DsBadge(label: 'On its way', tone: DsBadgeTone.warning),
                    SizedBox(width: 8),
                    Flexible(child: Text('Estimated delivery: 18 December')),
                  ],
                ),
                const SizedBox(height: 12),
                const Text('Everyday backpack · 1 item · R\$ 249,00'),
                const SizedBox(height: 16),
                DsButton.icon(
                  label: 'Track order',
                  icon: Icons.local_shipping_outlined,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const DsCard(
            title: 'Order #MX-1031',
            child: Row(
              children: [
                DsBadge(label: 'Delivered', tone: DsBadgeTone.success),
                SizedBox(width: 12),
                Expanded(child: Text('Desk lamp · Delivered 3 December')),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
