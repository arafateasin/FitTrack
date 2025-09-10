// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:fittrack_flutter/main.dart';

void main() {
  testWidgets('FitTrack app shows Home screen and app bar', (
    WidgetTester tester,
  ) async {
    // Build the FitTrack app and trigger a frame.
    await tester.pumpWidget(const FitTrackApp());

    // Verify that the app bar title is present.
    expect(find.text('FitTrack'), findsOneWidget);

    // Verify that the Home screen welcome text is present.
    expect(find.textContaining('Welcome to FitTrack!'), findsOneWidget);
  });
}
