import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final localeProvider = NotifierProvider<LocaleController, Locale>(
  LocaleController.new,
);

class LocaleController extends Notifier<Locale> {
  @override
  Locale build() => const Locale('pt');

  void setLocale(Locale locale) {
    if (locale.languageCode == 'pt' || locale.languageCode == 'en') {
      state = locale;
    }
  }

  void toggleLocale() {
    state = state.languageCode == 'pt' ? const Locale('en') : const Locale('pt');
  }
}
