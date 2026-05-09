import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// Asegúrate de que este import coincida con el nombre de tu proyecto en pubspec.yaml
import 'package:marketplace_app/main.dart';

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // 1. Construye nuestra app y dispara un frame.
    // Usamos MarketplaceApp que es el nombre real de tu clase en main.dart
    await tester.pumpWidget(const MarketplaceApp());

    // 2. Verifica que nuestro contador comience en 0.
    // Nota: Si tu pantalla de inicio (LoginScreen) no tiene un texto '0', 
    // este test fallará, pero el código ya será válido técnicamente.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // 3. Toca el ícono '+' y dispara un frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // 4. Verifica que el contador haya incrementado.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}