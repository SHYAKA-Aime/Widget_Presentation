// Basic widget tests for the Smart Thermostat demo.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:slider_demo/main.dart';

void main() {
  testWidgets('shows one slider and the starting temperature', (tester) async {
    await tester.pumpWidget(const ThermostatApp());

    expect(find.byType(Slider), findsOneWidget);
    expect(find.text('22.0°C'), findsOneWidget);
    expect(find.text('Comfortable'), findsOneWidget);
  });

  testWidgets('dragging the slider changes the temperature', (tester) async {
    await tester.pumpWidget(const ThermostatApp());

    await tester.drag(find.byType(Slider), const Offset(300, 0));
    await tester.pump();

    // After dragging right, it should no longer read the starting value.
    expect(find.text('22.0°C'), findsNothing);
  });
}
