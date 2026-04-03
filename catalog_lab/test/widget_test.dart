import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:catalog_lab/main.dart'; 

void main() {
  group('CatalogApp Widget Tests', () {
    testWidgets('App should launch without errors', (tester) async {
      await tester.pumpWidget(const CatalogApp());

      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.byType(CatalogScreen), findsOneWidget);
    });

    testWidgets('AppBar should display correct title', (tester) async {
      await tester.pumpWidget(const CatalogApp());

      expect(find.text('Catalog'), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
    });

    testWidgets('GridView should display all 6 products', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump(); // Allow time for build

      expect(find.byType(GridView), findsOneWidget);
      expect(find.byType(Card), findsNWidgets(6));
    });

    testWidgets('All product names should be visible', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      expect(find.text('Coffee Mug'), findsOneWidget);
      expect(find.text('Notebook'), findsOneWidget);
      expect(find.text('Pen Set'), findsOneWidget);
      expect(find.text('Backpack'), findsOneWidget);
      expect(find.text('Headphones'), findsOneWidget);
      expect(find.text('Smart Watch'), findsOneWidget);
    });

    testWidgets('All product prices should be visible', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      expect(find.text('\$12.99'), findsOneWidget);
      expect(find.text('\$5.99'), findsOneWidget);
      expect(find.text('\$8.49'), findsOneWidget);
      expect(find.text('\$49.99'), findsOneWidget);
      expect(find.text('\$89.99'), findsOneWidget);
      expect(find.text('\$199.99'), findsOneWidget);
    });

    testWidgets('Each product should have an image', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      expect(find.byType(Image), findsNWidgets(6));
    });

    testWidgets('Tapping first product should show SnackBar', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      // Find and tap the first card
      final firstCard = find.byType(Card).first;
      await tester.tap(firstCard);
      await tester.pump();

      expect(find.text('You selected Coffee Mug'), findsOneWidget);
    });

    testWidgets('Tapping second product should show correct SnackBar', (
      tester,
    ) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      final cards = find.byType(Card);
      await tester.tap(cards.at(1));
      await tester.pump();

      expect(find.text('You selected Notebook'), findsOneWidget);
    });

    testWidgets('Tapping last product should show correct SnackBar', (
      tester,
    ) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      final cards = find.byType(Card);
      await tester.tap(cards.at(5));
      await tester.pump();

      expect(find.text('You selected Smart Watch'), findsOneWidget);
    });

    testWidgets('Grid layout should have 2 columns', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      final gridView = tester.widget<GridView>(find.byType(GridView));
      final gridDelegate =
          gridView.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;

      expect(gridDelegate.crossAxisCount, 2);
    });

    testWidgets('Grid should have correct spacing', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      final gridView = tester.widget<GridView>(find.byType(GridView));
      final gridDelegate =
          gridView.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;

      expect(gridDelegate.crossAxisSpacing, 8);
      expect(gridDelegate.mainAxisSpacing, 8);
      expect(gridDelegate.childAspectRatio, 0.75);
    });

    testWidgets('Body should have correct padding', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      final paddingWidget = tester.widget<Padding>(find.byType(Padding).first);
      expect(paddingWidget.padding, const EdgeInsets.all(8.0));
    });

    testWidgets('Product names should be bold', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      final coffeeMugText = tester.widget<Text>(find.text('Coffee Mug'));

      expect(coffeeMugText.style?.fontWeight, FontWeight.bold);
    });

    testWidgets('All products should have InkWell for tap interaction', (
      tester,
    ) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      expect(find.byType(InkWell), findsNWidgets(6));
    });

    testWidgets('Cards should have background color with alpha', (
      tester,
    ) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      final firstCard = tester.widget<Card>(find.byType(Card).first);
      final cardColor = firstCard.color;

      expect(cardColor, isNotNull);
      if (cardColor != null) {
        expect(cardColor.alpha, 25); // 0.1 * 255 ≈ 25
      }
    });

    testWidgets('Images should use BoxFit.cover', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      final firstImage = tester.widget<Image>(
        find.descendant(
          of: find.byType(Card).first,
          matching: find.byType(Image),
        ),
      );

      expect(firstImage.fit, BoxFit.cover);
    });

    testWidgets('Each product card should have Column layout', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      expect(find.byType(Column), findsNWidgets(6));
    });

    testWidgets('Column should have center alignment', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      final firstColumn = tester.widget<Column>(
        find.descendant(
          of: find.byType(Card).first,
          matching: find.byType(Column),
        ),
      );

      expect(firstColumn.crossAxisAlignment, CrossAxisAlignment.center);
    });

    testWidgets('SnackBar should appear and disappear', (tester) async {
      await tester.pumpWidget(const CatalogApp());
      await tester.pump();

      // Tap a product
      final firstCard = find.byType(Card).first;
      await tester.tap(firstCard);
      await tester.pump();

      // SnackBar should appear
      expect(find.text('You selected Coffee Mug'), findsOneWidget);

      // Wait for SnackBar to disappear
      await tester.pump(const Duration(seconds: 3));

      // SnackBar should be gone
      expect(find.text('You selected Coffee Mug'), findsNothing);
    });
  });
}
