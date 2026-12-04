import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/navigation_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<ProviderContainer> _container(SharedPreferences prefs) async {
  final container = ProviderContainer(
    overrides: [sharedPreferencesProvider.overrideWithValue(prefs)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test('persists theme and locale across containers', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final first = await _container(prefs);
    first.read(themeModeProvider.notifier).setMode(ThemeMode.dark);
    first.read(localeProvider.notifier).setLocale(AppLocale.en);

    final second = await _container(prefs);
    expect(second.read(themeModeProvider), ThemeMode.dark);
    expect(second.read(localeProvider), AppLocale.en);
  });

  test('persists the selected section across containers', () async {
    SharedPreferences.setMockInitialValues({});
    final prefs = await SharedPreferences.getInstance();

    final first = await _container(prefs);
    first.read(selectedSectionProvider.notifier).select(HudSection.projects);

    final second = await _container(prefs);
    expect(second.read(selectedSectionProvider), HudSection.projects);
  });
}
