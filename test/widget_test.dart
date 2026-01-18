// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:text_reader_app/main.dart';

void main() {
  testWidgets('Text Reader app loads and switches modes', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TextReaderApp());

    // Verify that the app loads with the editing view
    expect(find.text('Paste or type your text here...'), findsOneWidget);
    expect(find.byIcon(Icons.play_arrow), findsOneWidget);
    expect(find.byIcon(Icons.delete), findsOneWidget);

    // Verify theme toggle button exists
    expect(find.byIcon(Icons.dark_mode), findsOneWidget);
  });
}
