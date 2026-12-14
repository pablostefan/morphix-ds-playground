import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile/profile_card.dart';

void main() {
  testWidgets('shows profile details and invokes edit', (tester) async {
    var edited = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ProfileCard(
            name: 'Ana Souza',
            role: 'Designer',
            onEdit: () => edited = true,
          ),
        ),
      ),
    );

    expect(find.text('Ana Souza'), findsOneWidget);
    expect(find.text('Designer'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.edit));
    expect(edited, isTrue);
  });
}
