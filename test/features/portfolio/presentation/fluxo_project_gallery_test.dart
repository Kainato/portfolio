import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart' as fl;
import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/fluxo_project_gallery.dart';
import 'package:kainato_portfolio/l10n/generated/app_localizations.dart';
import 'package:material_ui/material_ui.dart' as mui;

Widget _gallery(Size size) => mui.MaterialApp(
  theme: HudTheme.dark,
  localizationsDelegates: [
    AppLocalizations.delegate,
    fl.GlobalMaterialLocalizations.delegate,
    fl.GlobalWidgetsLocalizations.delegate,
    fl.GlobalCupertinoLocalizations.delegate,
  ],
  locale: const Locale('en'),
  supportedLocales: const [Locale('en')],
  home: mui.MediaQuery(
    data: MediaQueryData(size: size),
    child: mui.Scaffold(
      body: const SingleChildScrollView(
        child: FluxoProjectGallery(isEnglish: false),
      ),
    ),
  ),
);

void main() {
  testWidgets('shows first, middle and last visual studies', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_gallery(const Size(1280, 900)));

    expect(find.text('Casa Pátio'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('study-dot-2')));
    await tester.pumpAndSettle();
    expect(find.text('Relevo Vivo'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('study-dot-3')));
    await tester.pumpAndSettle();
    expect(find.text('Orvalho Óptico'), findsOneWidget);
  });

  testWidgets('opens and closes accessible image modal', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 900));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(_gallery(const Size(1280, 900)));

    await tester.tap(find.text('Explorar cena'));
    await tester.pumpAndSettle();

    expect(find.byType(mui.InteractiveViewer), findsOneWidget);
    expect(find.byIcon(mui.Icons.close), findsOneWidget);
    await tester.tap(find.byIcon(mui.Icons.close));
    await tester.pumpAndSettle();
    expect(find.byType(mui.Dialog), findsNothing);
  });
}
