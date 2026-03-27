import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:bottom_nav_lab/main.dart';

void main() {
  testWidgets('Bottom navigation switches screens', (
    WidgetTester tester,
  ) async {
    // Build the app
    await tester.pumpWidget(const BottomNavLab());

    // Verify Home screen is shown first
    expect(find.text('Go to Details'), findsOneWidget);

    // Tap Favorites tab
    await tester.tap(find.byIcon(Icons.favorite));
    await tester.pump();

    // Verify Favorites screen
    expect(find.text('Your Favorites Items will appear here.'), findsOneWidget);

    // Tap Profile tab
    await tester.tap(find.byIcon(Icons.person));
    await tester.pump();

    // Verify Profile screen
    expect(find.text('User Profile Information'), findsOneWidget);
  });
}
