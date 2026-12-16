import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../widgets/actions/ds_button.dart';
import '../widgets/display/ds_badge.dart';
import '../widgets/display/ds_card.dart';
import '../widgets/feedback/ds_notice.dart';

/// A deterministic example of data, a feature flag, and navigation.
@MorphixPage(category: 'Pages')
class ParcelTrackingPage extends StatelessWidget {
  const ParcelTrackingPage({super.key, this.showDeliveryNote = true});

  /// Controls the optional delivery note in this example.
  final bool showDeliveryNote;

  @override
  Widget build(BuildContext context) {
    final parcel = const _FakeParcelRepository().load();
    return Scaffold(
      appBar: AppBar(title: const Text('Parcel tracking')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          if (showDeliveryNote) ...[
            const DsNotice(
              message: 'Delivery updates are available.',
              variant: DsNoticeVariant.highlighted,
            ),
            const SizedBox(height: 16),
          ],
          DsCard(
            title: parcel.title,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DsBadge(label: 'In transit'),
                const SizedBox(height: 12),
                Text(parcel.destination),
                const SizedBox(height: 16),
                DsButton(
                  label: 'View journey',
                  onPressed: () => Navigator.of(context).push<void>(
                    MaterialPageRoute<void>(
                      builder: (context) => _JourneyPage(parcel: parcel),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Parcel {
  const _Parcel(this.title, this.destination, this.latestEvent);

  final String title;
  final String destination;
  final String latestEvent;
}

class _FakeParcelRepository {
  const _FakeParcelRepository();

  _Parcel load() => const _Parcel(
    'Parcel #P-204',
    'Destination: Cedar Bay',
    'Departed from Pine Junction',
  );
}

class _JourneyPage extends StatelessWidget {
  const _JourneyPage({required this.parcel});

  final _Parcel parcel;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Journey')),
    body: Padding(
      padding: const EdgeInsets.all(24),
      child: DsCard(title: parcel.title, child: Text(parcel.latestEvent)),
    ),
  );
}
