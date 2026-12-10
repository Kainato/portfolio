import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/features/legal/legal_documents.dart';

void main() {
  test('privacy and terms exist in both locales with sections', () {
    for (final locale in AppLocale.values) {
      final privacy = LegalDocuments.privacy(locale);
      final terms = LegalDocuments.terms(locale);

      expect(privacy.sections, isNotEmpty);
      expect(terms.sections, isNotEmpty);
      expect(privacy.title, isNotEmpty);
      expect(terms.title, isNotEmpty);
    }
  });

  test('privacy policy states that no tracking scripts are loaded', () {
    final pt = LegalDocuments.privacy(
      AppLocale.pt,
    ).sections.map((s) => s.paragraphs.join(' '));
    final en = LegalDocuments.privacy(
      AppLocale.en,
    ).sections.map((s) => s.paragraphs.join(' '));

    expect(pt.join(' '), contains('Nenhum script de rastreamento'));
    expect(en.join(' '), contains('No tracking script'));
  });

  test('privacy policy distinguishes local preferences and provider logs', () {
    final pt = LegalDocuments.privacy(AppLocale.pt);
    final en = LegalDocuments.privacy(AppLocale.en);

    expect(pt.updatedLabel, 'Última atualização: 2026-12-10');
    expect(en.updatedLabel, 'Last updated: 2026-12-10');

    final ptText = pt.sections.map((s) => s.paragraphs.join(' ')).join(' ');
    final enText = en.sections.map((s) => s.paragraphs.join(' ')).join(' ');

    expect(ptText, contains('armazenamento local'));
    expect(ptText, contains('registros do provedor'));
    expect(ptText, contains('serviços ou aplicativos de terceiros'));
    expect(enText, contains('browser local storage'));
    expect(enText, contains('provider logs'));
    expect(enText, contains('third-party services or applications'));
  });
}
