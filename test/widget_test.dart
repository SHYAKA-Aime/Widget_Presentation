// Basic widget tests for the Color Mixer demo.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:slider_demo/main.dart';

void main() {
  testWidgets('shows three sliders and a hex preview', (tester) async {
    await tester.pumpWidget(const ColorMixerApp());

    // One Slider per colour channel.
    expect(find.byType(Slider), findsNWidgets(3));

    // The preview label shows the starting colour (#50A0DC = 80,160,220).
    expect(find.text('#50A0DC'), findsOneWidget);
  });

  testWidgets('dragging a slider updates the hex preview', (tester) async {
    await tester.pumpWidget(const ColorMixerApp());

    // Drag the first (Red) slider to the right and confirm the hex changes.
    await tester.drag(find.byType(Slider).first, const Offset(200, 0));
    await tester.pump();

    expect(find.text('#50A0DC'), findsNothing);
  });
}
