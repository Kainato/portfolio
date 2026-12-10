import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/l10n/generated/app_localizations.dart';

class FluxoServicesPanel extends StatefulWidget {
  const FluxoServicesPanel({super.key});

  @override
  State<FluxoServicesPanel> createState() => _FluxoServicesPanelState();
}

class _FluxoServicesPanelState extends State<FluxoServicesPanel> {
  int? _selectedIndex;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = context.hudColors;
    final text = context.hudText;

    final services = <({String label, String description})>[
      (
        label: l10n.servicesWebsiteDesign,
        description: l10n.servicesWebsiteDesignDescription,
      ),
      (
        label: l10n.servicesInterfaces,
        description: l10n.servicesInterfacesDescription,
      ),
      (
        label: l10n.services3dScenes,
        description: l10n.services3dScenesDescription,
      ),
      (
        label: l10n.servicesPrototypes,
        description: l10n.servicesPrototypesDescription,
      ),
      (
        label: l10n.servicesInteractiveSites,
        description: l10n.servicesInteractiveSitesDescription,
      ),
      (
        label: l10n.servicesShaders,
        description: l10n.servicesShadersDescription,
      ),
      (
        label: l10n.servicesAnimation,
        description: l10n.servicesAnimationDescription,
      ),
      (
        label: l10n.servicesContentIntegration,
        description: l10n.servicesContentIntegrationDescription,
      ),
      (
        label: l10n.servicesOptimization,
        description: l10n.servicesOptimizationDescription,
      ),
    ];

    final detail = _selectedIndex == null
        ? l10n.servicesInitialPrompt
        : services[_selectedIndex!].description;

    Widget chip(int index) {
      final selected = _selectedIndex == index;
      return Semantics(
        button: true,
        selected: selected,
        label: services[index].label,
        child: ChoiceChip(
          key: ValueKey('service-chip-$index'),
          label: Text(services[index].label),
          selected: selected,
          onSelected: (_) => setState(() => _selectedIndex = index),
          selectedColor: colors.primaryContainer,
          backgroundColor: colors.surfaceContainerLow,
          side: BorderSide(
            color: selected ? colors.primary : colors.outlineVariant,
          ),
          labelStyle: text.labelMd.copyWith(
            color: selected ? colors.onPrimaryContainer : colors.onSurface,
          ),
          showCheckmark: false,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(HudTokens.radiusMd),
          ),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < HudTokens.tabletBreakpoint;

        final content = Align(
          alignment: compact ? Alignment.topLeft : Alignment.topRight,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: compact ? double.infinity : 520,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.servicesDesignCategory,
                  style: text.titleLg.copyWith(color: colors.onSurface),
                ),
                const SizedBox(height: HudTokens.gutterSm),
                Wrap(
                  spacing: HudTokens.gutterSm,
                  runSpacing: HudTokens.gutterXs,
                  children: [for (var i = 0; i < 4; i++) chip(i)],
                ),
                const SizedBox(height: HudTokens.gutterLg),
                Text(
                  l10n.servicesDevelopmentCategory,
                  style: text.titleLg.copyWith(color: colors.onSurface),
                ),
                const SizedBox(height: HudTokens.gutterSm),
                Wrap(
                  spacing: HudTokens.gutterSm,
                  runSpacing: HudTokens.gutterXs,
                  children: [for (var i = 4; i < 9; i++) chip(i)],
                ),
                const SizedBox(height: HudTokens.gutterLg),
                AnimatedSwitcher(
                  duration: MediaQuery.disableAnimationsOf(context)
                      ? Duration.zero
                      : HudTokens.surfaceEnterDuration,
                  child: Semantics(
                    key: ValueKey(
                      'service-detail-${_selectedIndex ?? 'initial'}',
                    ),
                    liveRegion: true,
                    label: detail,
                    child: Container(
                      key: ValueKey(
                        'service-detail-box-${_selectedIndex ?? 'initial'}',
                      ),
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 76),
                      padding: const EdgeInsets.symmetric(
                        horizontal: HudTokens.gutterMd,
                        vertical: HudTokens.gutterSm,
                      ),
                      decoration: BoxDecoration(
                        color: colors.primaryContainer.withValues(alpha: 0.12),
                        border: Border(
                          top: BorderSide(color: colors.outlineVariant),
                        ),
                      ),
                      child: Text(
                        detail,
                        style: text.bodyMd.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );

        if (compact) return content;

        return ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 520),
          child: Stack(
            children: [
              Positioned.fill(
                left: 0,
                child: IgnorePointer(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: const Alignment(-0.9, 0.15),
                        radius: 1,
                        colors: [
                          colors.primaryContainer.withValues(alpha: 0.38),
                          colors.background,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HudTokens.gutterLg,
                  ),
                  child: content,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
