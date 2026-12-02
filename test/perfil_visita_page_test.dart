import 'package:deubanda_app/views/perfil_visita_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('artist list accommodates large text scaling', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler: const TextScaler.linear(2),
            ),
            child: const PerfilVisitaPage(
              musico: {
                'artistas_referencia': [
                  {'name': 'Artista de referência'},
                ],
              },
            ),
          ),
        ),
      ),
    );

    expect(tester.takeException(), isNull);
  });
}
