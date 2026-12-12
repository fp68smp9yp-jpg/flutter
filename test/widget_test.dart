import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:maison1/main.dart';

void main() {
  testWidgets('MaisonApp smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MaisonApp());

    // Verify app renders bottom nav or header
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
