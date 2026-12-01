import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/app/shared/widgets/shared_widgets.dart';
import 'package:kainato_portfolio/core/theme/app_theme.dart';

Widget _testApp(Widget child) => MaterialApp(
  theme: AppTheme.dark,
  home: Scaffold(body: child),
);

void main() {
  testWidgets('AppTopBar switches to a working compact navigation menu', (
    tester,
  ) async {
    var selectedIndex = -1;
    await tester.pumpWidget(
      _testApp(
        SizedBox(
          width: 390,
          child: AppTopBar(
            brand: const Text('brand'),
            destinations: const [
              AppTopBarDestination(label: 'Projects'),
              AppTopBarDestination(label: 'About'),
            ],
            selectedIndex: 0,
            onDestinationSelected: (index) => selectedIndex = index,
          ),
        ),
      ),
    );

    await tester.tap(find.byTooltip('Abrir navegação'));
    await tester.pumpAndSettle();
    expect(find.text('Projects'), findsOneWidget);
    await tester.tap(find.text('About'));
    await tester.pumpAndSettle();
    expect(selectedIndex, 1);
  });

  testWidgets('AppTopBar keeps destinations inline on wide layouts', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(
        SizedBox(
          width: 1024,
          child: AppTopBar(
            brand: const Text('brand'),
            destinations: const [
              AppTopBarDestination(label: 'Projects'),
              AppTopBarDestination(label: 'About'),
            ],
            selectedIndex: 0,
            onDestinationSelected: (_) {},
          ),
        ),
      ),
    );

    expect(find.text('Projects'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
    expect(find.byTooltip('Abrir navegação'), findsNothing);
  });

  testWidgets('SectionCodeTitle renders the code-style section marker', (
    tester,
  ) async {
    await tester.pumpWidget(
      _testApp(const SectionCodeTitle(label: 'projects', title: 'Portfolio')),
    );

    expect(find.text('// projects'), findsOneWidget);
    expect(find.text('Portfolio'), findsOneWidget);
  });

  testWidgets('MetricCard shows the supplied value and labels', (tester) async {
    await tester.pumpWidget(
      _testApp(
        const MetricCard(
          value: 'Sample value',
          label: 'Sample label',
          detail: 'Sample detail',
        ),
      ),
    );

    expect(find.text('Sample value'), findsOneWidget);
    expect(find.text('Sample label'), findsOneWidget);
    expect(find.text('Sample detail'), findsOneWidget);
  });

  testWidgets('TechnologyChip displays its label', (tester) async {
    await tester.pumpWidget(_testApp(const TechnologyChip(label: 'Dart')));
    expect(find.text('Dart'), findsOneWidget);
  });

  testWidgets('PrimaryActionButton invokes its callback', (tester) async {
    var pressed = false;
    await tester.pumpWidget(
      _testApp(
        PrimaryActionButton(
          label: 'Primary action',
          onPressed: () => pressed = true,
        ),
      ),
    );

    await tester.tap(find.text('Primary action'));
    expect(pressed, isTrue);
  });

  testWidgets('SecondaryActionButton invokes its callback', (tester) async {
    var pressed = false;
    await tester.pumpWidget(
      _testApp(
        SecondaryActionButton(
          label: 'Secondary action',
          onPressed: () => pressed = true,
        ),
      ),
    );

    await tester.tap(find.text('Secondary action'));
    expect(pressed, isTrue);
  });

  testWidgets('PhoneFrame lays out its supplied content', (tester) async {
    await tester.pumpWidget(
      _testApp(const PhoneFrame(child: Text('Phone content'))),
    );

    expect(find.byType(PhoneFrame), findsOneWidget);
    expect(find.text('Phone content'), findsOneWidget);
  });

  testWidgets('CodeCard displays title, source and highlighted keywords', (
    tester,
  ) async {
    const code = '''void setMode(ThemeMode mode) {
  if (_mode == mode) return;
  _mode = mode;
  notifyListeners();
}''';
    await tester.pumpWidget(
      _testApp(const CodeCard(title: 'theme_mode_controller.dart', code: code)),
    );

    expect(find.text('theme_mode_controller.dart'), findsOneWidget);
    expect(find.textContaining('notifyListeners'), findsOneWidget);
    final richText = tester.widget<SelectableText>(find.byType(SelectableText));
    final spans = richText.textSpan!.children!;
    expect(
      spans.whereType<TextSpan>().any(
        (span) =>
            span.text == 'void' && span.style?.color == AppTheme.electricCyan,
      ),
      isTrue,
    );
  });

  testWidgets('GridBackground paints behind its child', (tester) async {
    await tester.pumpWidget(
      _testApp(
        SizedBox(
          width: 160,
          height: 160,
          child: GridBackground(child: const Text('Grid content')),
        ),
      ),
    );

    final gridPaint = tester.widget<CustomPaint>(
      find.descendant(
        of: find.byType(GridBackground),
        matching: find.byType(CustomPaint),
      ),
    );
    expect(gridPaint.painter, isNotNull);
    expect(find.text('Grid content'), findsOneWidget);
  });
}
