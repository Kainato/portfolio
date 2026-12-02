import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/app.dart';

void main() {
  testWidgets('home page renders and language can be changed', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: PortfolioApp()));
    await tester.pumpAndSettle();

    expect(find.text('Início'), findsNWidgets(2));

    await tester.tap(find.text('Português'));
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsNWidgets(2));
  });
}
