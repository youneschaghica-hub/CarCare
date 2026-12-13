import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:carcare/main.dart';

void main() {
  testWidgets('Verification du tableau de bord CarCare',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('CarCare'), findsOneWidget);
    expect(find.text('Bienvenue sur CarCare'), findsOneWidget);
    expect(find.text('Mes véhicules'), findsOneWidget);
    expect(find.text('Entretien'), findsOneWidget);
    expect(find.text('Dépenses'), findsOneWidget);
    expect(find.text('Historique'), findsOneWidget);
    expect(find.text('État du véhicule'), findsOneWidget);
    expect(find.text('Mon profil'), findsOneWidget);
  });

  testWidgets('Verification de la navigation',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.text('Mes véhicules'));
    await tester.pumpAndSettle();

    expect(
      find.text('Aucun véhicule enregistré'),
      findsOneWidget,
    );

    expect(
      find.byType(FloatingActionButton),
      findsOneWidget,
    );
  });
}