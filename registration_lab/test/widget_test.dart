import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:registration_lab/main.dart'; // <-- change to your actual package name

void main() {
  testWidgets('Registration form UI loads correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RegistrationApp());

    // Check if all fields exist
    expect(find.text('Register'), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(4));
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Confirm Password'), findsOneWidget);
  });

  testWidgets('Shows validation errors when fields are empty', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RegistrationApp());

    // Tap register without entering anything
    await tester.tap(find.text('Register'));
    await tester.pump();

    expect(find.text('Please enter your name'), findsOneWidget);
    expect(find.text('Please enter an email'), findsOneWidget);
    expect(find.text('Please enter a password'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);
  });

  testWidgets('Shows error for invalid email', (WidgetTester tester) async {
    await tester.pumpWidget(const RegistrationApp());

    await tester.enterText(find.byType(TextFormField).at(1), 'invalidemail');
    await tester.tap(find.text('Register'));
    await tester.pump();

    expect(find.text('Please enter a valid email'), findsOneWidget);
  });

  testWidgets('Shows error when passwords do not match', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RegistrationApp());

    await tester.enterText(find.byType(TextFormField).at(2), '123456');
    await tester.enterText(find.byType(TextFormField).at(3), '654321');

    await tester.tap(find.text('Register'));
    await tester.pump();

    expect(find.text('Passwords do not match'), findsOneWidget);
  });

  testWidgets('Successful registration shows dialog', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const RegistrationApp());

    // Fill all fields correctly
    await tester.enterText(find.byType(TextFormField).at(0), 'Semhal');
    await tester.enterText(find.byType(TextFormField).at(1), 'test@mail.com');
    await tester.enterText(find.byType(TextFormField).at(2), '123456');
    await tester.enterText(find.byType(TextFormField).at(3), '123456');

    await tester.tap(find.text('Register'));
    await tester.pumpAndSettle();

    // Check dialog
    expect(find.text('Registration Successful'), findsOneWidget);
    expect(find.text('Welcome, Semhal!'), findsOneWidget);
  });
}
