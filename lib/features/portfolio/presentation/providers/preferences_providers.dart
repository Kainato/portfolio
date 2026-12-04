import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/localization/app_locale.dart';

/// Must be overridden in the root `ProviderScope` with a loaded instance.
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden');
});

const _themeModeKey = 'theme_mode';
const _localeKey = 'locale';

bool isDarkFor(ThemeMode mode, Brightness platformBrightness) => switch (mode) {
  ThemeMode.dark => true,
  ThemeMode.light => false,
  ThemeMode.system => platformBrightness == Brightness.dark,
};

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    final saved = ref.read(sharedPreferencesProvider).getString(_themeModeKey);
    return ThemeMode.values.firstWhere(
      (mode) => mode.name == saved,
      orElse: () => ThemeMode.light,
    );
  }

  void toggle() {
    final isDark = isDarkFor(
      state,
      PlatformDispatcher.instance.platformBrightness,
    );
    setMode(isDark ? ThemeMode.light : ThemeMode.dark);
  }

  void setMode(ThemeMode mode) {
    state = mode;
    ref.read(sharedPreferencesProvider).setString(_themeModeKey, mode.name);
  }
}

class LocaleNotifier extends Notifier<AppLocale> {
  @override
  AppLocale build() {
    final saved = ref.read(sharedPreferencesProvider).getString(_localeKey);
    final stored = AppLocale.values.where((l) => l.name == saved);
    if (stored.isNotEmpty) return stored.first;

    final locales = PlatformDispatcher.instance.locales;
    final locale = locales.isNotEmpty ? locales.first : null;
    if (locale == null) return AppLocale.pt;
    if (locale.languageCode.toLowerCase() == 'en') return AppLocale.en;
    return AppLocale.pt;
  }

  void setLocale(AppLocale locale) {
    state = locale;
    ref.read(sharedPreferencesProvider).setString(_localeKey, locale.name);
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

final localeProvider = NotifierProvider<LocaleNotifier, AppLocale>(
  LocaleNotifier.new,
);
