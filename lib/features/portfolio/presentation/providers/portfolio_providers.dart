import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/localization/app_locale.dart';
import '../../data/cv_repository.dart';
import '../../domain/entities/cv_profile.dart';

/// Available tabs/sections in the Aincrad HUD portfolio.
enum HudSection { profile, quests, projects, skills }

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.light;

  void toggle() {
    state = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
  }

  void setMode(ThemeMode mode) {
    state = mode;
  }
}

class LocaleNotifier extends Notifier<AppLocale> {
  @override
  AppLocale build() {
    final locales = PlatformDispatcher.instance.locales;
    final locale = locales.isNotEmpty ? locales.first : null;
    if (locale == null) return AppLocale.pt;
    if (locale.languageCode.toLowerCase() == 'en') return AppLocale.en;
    return AppLocale.pt;
  }

  void setLocale(AppLocale locale) {
    state = locale;
  }
}

class SelectedSectionNotifier extends Notifier<HudSection> {
  @override
  HudSection build() => HudSection.profile;

  void select(HudSection section) {
    state = section;
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);

final localeProvider = NotifierProvider<LocaleNotifier, AppLocale>(
  LocaleNotifier.new,
);

final selectedSectionProvider =
    NotifierProvider<SelectedSectionNotifier, HudSection>(
      SelectedSectionNotifier.new,
    );

final cvRepositoryProvider = Provider<CvRepository>((ref) {
  return CvRepository();
});

final cvProfileProvider = FutureProvider<CvProfile>((ref) async {
  return ref.read(cvRepositoryProvider).loadProfile();
});
