import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morphix_ds_playground/src/pages/parcel_tracking_page.dart';

void main() {
  testWidgets('renders fake data and navigates back from journey', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ParcelTrackingPage()));
    expect(find.text('Parcel #P-204'), findsOneWidget);
    expect(find.text('Delivery updates are available.'), findsOneWidget);
    await tester.tap(find.text('View journey'));
    await tester.pumpAndSettle();
    expect(find.text('Departed from Pine Junction'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Parcel tracking'), findsOneWidget);
  });

  testWidgets('feature flag hides the delivery note', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: ParcelTrackingPage(showDeliveryNote: false)),
    );
    expect(find.text('Delivery updates are available.'), findsNothing);
    expect(find.text('Parcel #P-204'), findsOneWidget);
  });
}
