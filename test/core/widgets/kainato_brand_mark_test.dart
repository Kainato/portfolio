import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/core/widgets/kainato_brand_mark.dart';

void main() {
  testWidgets('brand mark has configured size and semantic label', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: KainatoBrandMark(
              size: 120,
              glowStrength: 0.8,
              semanticLabel: 'Marca Kainato de Caio',
            ),
          ),
        ),
      ),
    );

    expect(find.byType(KainatoBrandMark), findsOneWidget);
    expect(find.byType(Semantics), findsWidgets);
    expect(tester.getSize(find.byType(KainatoBrandMark)), const Size(120, 120));
  });
}
