// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stock_list_demo/main.dart';

void main() {
  testWidgets('Renders stock list screen with search', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // AppBar title
    expect(find.text('Stocks'), findsOneWidget);

    // Search field
    expect(find.byType(TextField), findsOneWidget);

    // Wait for data load
    await tester.pumpAndSettle();

    // Ensure list populated (at least one ListTile)
    expect(find.byType(ListTile), findsWidgets);

    // Search for a known ticker
    await tester.enterText(find.byType(TextField), 'AAPL');
    await tester.pumpAndSettle();

    // At least one matching item remains
    expect(find.byType(ListTile), findsWidgets);
  });
}
