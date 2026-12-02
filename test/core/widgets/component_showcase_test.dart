import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/app.dart';
import 'package:kainato_portfolio/core/router/app_router.dart';
import 'package:kainato_portfolio/core/theme/app_theme.dart';
import 'package:kainato_portfolio/core/widgets/app_buttons.dart';
import 'package:kainato_portfolio/core/widgets/app_footer.dart';
import 'package:kainato_portfolio/core/widgets/app_top_bar.dart';
import 'package:kainato_portfolio/core/widgets/browser_window.dart';
import 'package:kainato_portfolio/core/widgets/code_card.dart';
import 'package:kainato_portfolio/core/widgets/metric_card.dart';
import 'package:kainato_portfolio/core/widgets/phone_frame.dart';
import 'package:kainato_portfolio/core/widgets/project_card.dart';
import 'package:kainato_portfolio/core/widgets/section_title.dart';
import 'package:kainato_portfolio/core/widgets/technology_chip.dart';
import 'package:kainato_portfolio/core/widgets/technical_background.dart';
import 'package:kainato_portfolio/core/widgets/timeline_item.dart';

void main() {
  testWidgets('component route renders the shared design system', (tester) async {
    tester.view.physicalSize = const Size(1280, 1800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    appRouter.go('/');
    await tester.pumpWidget(const ProviderScope(child: PortfolioApp()));
    appRouter.go('/dev/components');
    await tester.pumpAndSettle();

    expect(find.text('Laboratório de componentes'), findsOneWidget);
    expect(find.byType(AppTopBar), findsOneWidget);
    expect(find.byType(SectionTitle), findsNWidgets(7));
    expect(find.byType(MetricCard), findsNWidgets(7));
    expect(find.byType(TechnologyChip), findsNWidgets(10));
    expect(find.byType(ProjectCard), findsOneWidget);
    expect(find.byType(PhoneFrame), findsOneWidget);
    expect(find.byType(BrowserWindow), findsNWidgets(2));
    expect(find.byType(CodeCard), findsOneWidget);
    expect(find.byType(TimelineItem), findsOneWidget);
    expect(find.byType(PrimaryButton), findsOneWidget);
    expect(find.byType(SecondaryButton), findsNWidgets(2));
    expect(find.byType(AppFooter), findsOneWidget);
    expect(find.byType(TechnicalBackground), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('mobile top bar opens navigation and reports selection', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    AppNavItem? selectedItem;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: Scaffold(
          body: AppTopBar(
            brand: 'Kainato',
            selectedPath: '/',
            menuTooltip: 'Open menu',
            items: const [
              AppNavItem(label: 'Home', path: '/'),
              AppNavItem(label: 'Experience', path: '/experience'),
            ],
            onNavigate: (item) => selectedItem = item,
          ),
        ),
      ),
    );

    expect(find.text('Experience'), findsNothing);
    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    expect(find.text('Experience'), findsOneWidget);
    await tester.tap(find.text('Experience'));
    await tester.pumpAndSettle();

    expect(selectedItem?.path, '/experience');
  });
}
