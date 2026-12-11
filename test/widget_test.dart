import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';

import 'package:progetto_attivita/main.dart';

void main() {
  testWidgets('Cerca apre il risultato della città', (WidgetTester tester) async {
    await tester.pumpWidget(const CheTempoServeApp());

    await tester.enterText(find.byType(TextField), 'Roma');
    await tester.tap(find.text('Cerca'));
    await tester.pumpAndSettle();

    expect(find.text('Risultato'), findsOneWidget);
    expect(find.text('Roma'), findsOneWidget);
    expect(find.text('Qui mostreremo meteo e attività consigliata.'),
        findsOneWidget);
  });
}
