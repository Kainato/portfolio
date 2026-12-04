import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';

/// Available tabs/sections in the Aincrad HUD portfolio.
enum HudSection { profile, quests, projects, skills }

const _selectedSectionKey = 'selected_section';

class SelectedSectionNotifier extends Notifier<HudSection> {
  @override
  HudSection build() {
    final saved = ref
        .read(sharedPreferencesProvider)
        .getString(_selectedSectionKey);
    return HudSection.values.firstWhere(
      (section) => section.name == saved,
      orElse: () => HudSection.profile,
    );
  }

  void select(HudSection section) {
    state = section;
    ref
        .read(sharedPreferencesProvider)
        .setString(_selectedSectionKey, section.name);
  }
}

final selectedSectionProvider =
    NotifierProvider<SelectedSectionNotifier, HudSection>(
      SelectedSectionNotifier.new,
    );
