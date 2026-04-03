import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:profile_card_app/main.dart'; // make sure this matches your project name

void main() {
  testWidgets('Profile screen displays correctly', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const ProfileCardApp());

    // Verify AppBar title
    expect(find.text('My Profile'), findsOneWidget);

    // Verify name
    expect(find.text('Alex Johnson'), findsOneWidget);

    // Verify job title
    expect(find.text('Flutter Developer'), findsOneWidget);

    // Verify avatar exists
    expect(find.byType(CircleAvatar), findsOneWidget);

    // Verify icons exist
    expect(find.byIcon(Icons.email), findsOneWidget);
    expect(find.byIcon(Icons.phone), findsOneWidget);
    expect(find.byIcon(Icons.share), findsOneWidget);
  });
}
