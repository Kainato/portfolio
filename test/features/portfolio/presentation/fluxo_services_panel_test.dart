import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/fluxo_services_panel.dart';
import 'package:kainato_portfolio/l10n/generated/app_localizations.dart';

Widget _servicesApp() => MaterialApp(
  theme: ThemeData.dark(useMaterial3: true),
  locale: const Locale('en'),
  supportedLocales: const [Locale('en')],
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  home: const Scaffold(
    body: SingleChildScrollView(child: FluxoServicesPanel()),
  ),
);

void main() {
  testWidgets('shows initial prompt and selects a service chip', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_servicesApp());

    expect(find.text('Select a service to view details.'), findsOneWidget);
    expect(find.byKey(const ValueKey('service-chip-0')), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('service-chip-0')));
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('service-detail-box-0')), findsOneWidget);
    expect(
      find.text(
        'Visual direction and page structure for clear, coherent digital experiences.',
      ),
      findsOneWidget,
    );
  });

  testWidgets('renders all nine chips without overflow on narrow layout', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_servicesApp());

    for (var i = 0; i < 9; i++) {
      expect(find.byKey(ValueKey('service-chip-$i')), findsOneWidget);
    }
    expect(tester.takeException(), isNull);
  });
}
