// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:ai39b/calculator_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai39b/main.dart';
import 'package:integration_test/integration_test.dart';

void main() {
  group("calculator test", () {
    testWidgets('GIVEN WHEN THEN', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      IntegrationTestWidgetsFlutterBinding.ensureInitialized();
      await tester.pumpWidget(
          MaterialApp(
              home: CalculatorScreen()));

      await tester.enterText(find.byKey(Key("num1")), "10");
      await Future.delayed(Duration(seconds: 2));
      await tester.enterText(find.byKey(Key("num2")), "10");
      await Future.delayed(Duration(seconds: 2));
      await tester.tap(find.byKey(Key("btn")));
      await Future.delayed(Duration(seconds: 2));
      await tester.pump();

      expect(find.text('sum is 5'), findsOneWidget);
    });
  });
}
