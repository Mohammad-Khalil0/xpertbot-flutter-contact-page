// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:my_contact_page/main.dart';

void main() {
  testWidgets('Contact page renders expected profile details',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Mohammad Khalil'), findsOneWidget);
    expect(find.text('Flutter Developer'), findsOneWidget);
    expect(find.text('+961 81 863 168'), findsOneWidget);
    expect(find.text('mohammad.s.khalil05@gmail.com'), findsOneWidget);
    expect(find.byType(Card), findsNWidgets(2));
  });
}
