import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';

void main() {
  test('resolves PT labels from the ARB template', () {
    final strings = HudStrings(AppLocale.pt, const {});
    expect(strings.tabProjects, 'Projetos');
    expect(strings.missionsCleared(3), '3 MISSIONS CLEARED');
  });

  test('resolves EN labels from the ARB template', () {
    final strings = HudStrings(AppLocale.en, const {});
    expect(strings.tabProjects, 'Projects');
    expect(strings.equippedItems(2), '2 EQUIPPED ITEMS');
  });

  test('translates CV text to EN only from the injected map', () {
    const cvEn = {'Testes': 'Testing'};
    final en = HudStrings(AppLocale.en, cvEn);
    expect(en.translateCvText('Testes'), 'Testing');
    expect(en.translateCvText('Desconhecido'), 'Desconhecido');

    final pt = HudStrings(AppLocale.pt, cvEn);
    expect(pt.translateCvText('Testes'), 'Testes');
  });

  test('maps project actions by URL and title', () {
    final strings = HudStrings(AppLocale.en, const {});
    expect(
      strings.projectActionLabel('https://github.com/Kainato/x', 'X'),
      'GitHub',
    );
    expect(
      strings.projectActionLabel('https://x.vercel.app', 'Bibliotech'),
      'Visit',
    );
    expect(
      strings.projectActionLabel('https://x.dev', 'Anti-UX Quest'),
      'Play',
    );
    expect(strings.projectActionLabel('https://x.dev', 'Other'), 'Open');
  });
}
