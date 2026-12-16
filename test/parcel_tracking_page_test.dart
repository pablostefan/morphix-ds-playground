import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:morphix_ds_playground/src/pages/parcel_tracking_page.dart';
import 'package:morphix_ds_playground/src/widgets/actions/ds_button.dart';

void main() {
  testWidgets('fits the journey button on narrow screens with large text', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      const MaterialApp(
        home: MediaQuery(
          data: MediaQueryData(textScaler: TextScaler.linear(2)),
          child: ParcelTrackingPage(),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
    expect(find.text('View journey'), findsOneWidget);
  });

  testWidgets('button keeps its natural width and wraps beside an icon', (
    tester,
  ) async {
    Widget button({required double width, required double scale}) =>
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(textScaler: TextScaler.linear(scale)),
            child: Scaffold(
              body: Align(
                alignment: Alignment.topLeft,
                child: SizedBox(
                  width: width,
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: DsButton.icon(
                      label: 'View journey',
                      icon: Icons.arrow_forward,
                      onPressed: () {},
                    ),
                  ),
                ),
              ),
            ),
          ),
        );

    await tester.pumpWidget(button(width: 400, scale: 1));
    final normalWidth = tester.getSize(find.byType(FilledButton)).width;
    expect(normalWidth, lessThan(400));
    final normalHeight = tester.getSize(find.text('View journey')).height;

    await tester.pumpWidget(button(width: 160, scale: 2));
    expect(tester.takeException(), isNull);
    expect(
      tester.getSize(find.text('View journey')).height,
      greaterThan(normalHeight * 2),
    );
    expect(
      tester.getSize(find.byType(FilledButton)).width,
      lessThanOrEqualTo(160),
    );
  });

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
