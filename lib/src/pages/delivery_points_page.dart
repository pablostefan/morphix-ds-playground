import 'package:flutter/material.dart';
import 'package:morphix_annotations/morphix_annotations.dart';

import '../widgets/display/ds_card.dart';

abstract class DeliveryPointsApi {
  Future<List<String>> nearby();
}

Widget providePoints(DeliveryPointsApi api, Widget child) =>
    _PointsScope(api: api, child: child);

class _PointsScope extends InheritedWidget {
  const _PointsScope({required this.api, required super.child});

  final DeliveryPointsApi api;

  @override
  bool updateShouldNotify(_PointsScope oldWidget) => api != oldWidget.api;
}

@MorphixPage(
  category: 'Pages',
  provides: ['DeliveryPointsApi'],
  inject: {'DeliveryPointsApi': 'providePoints'},
)
class DeliveryPointsPage extends StatefulWidget {
  const DeliveryPointsPage({super.key});

  @override
  State<DeliveryPointsPage> createState() => _DeliveryPointsPageState();
}

class _DeliveryPointsPageState extends State<DeliveryPointsPage> {
  late Future<List<String>> points;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final scope = context.dependOnInheritedWidgetOfExactType<_PointsScope>()!;
    points = scope.api.nearby();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Pickup locations')),
    body: FutureBuilder<List<String>>(
      future: points,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(child: Text('Searching nearby…'));
        }
        if (snapshot.hasError) {
          return const Center(child: Text('Could not load pickup locations.'));
        }
        final locations = snapshot.requireData;
        if (locations.isEmpty) {
          return const Center(child: Text('No pickup locations nearby.'));
        }
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final (index, name) in locations.indexed)
              DsCard(title: 'Pickup point ${index + 1}', child: Text(name)),
          ],
        );
      },
    ),
  );
}
