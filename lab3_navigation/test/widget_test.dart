// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:lab3_navigation/main.dart';

void main() {
  testWidgets('Navigates to the viewing page', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Navigation'), findsOneWidget);
    expect(find.text('Viewing Page'), findsNothing);

    await tester.tap(find.text('Viewing'));
    await tester.pumpAndSettle();

    expect(find.text('Viewing'), findsOneWidget);
    expect(find.text('Viewing Page'), findsOneWidget);
  });
}
