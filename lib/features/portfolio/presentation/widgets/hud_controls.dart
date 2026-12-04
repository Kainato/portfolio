import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/navigation_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';

class ThemeToggle extends ConsumerWidget {
  const ThemeToggle({super.key, required this.mode, this.compact = false});

  final ThemeMode mode;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _SegmentedFrame(
      children: [
        _SegmentButton(
          key: const ValueKey('theme-light'),
          label: 'LIGHT',
          icon: compact ? Icons.light_mode : null,
          selected: mode == ThemeMode.light,
          onTap: () =>
              ref.read(themeModeProvider.notifier).setMode(ThemeMode.light),
        ),
        _SegmentButton(
          key: const ValueKey('theme-dark'),
          label: 'DARK',
          icon: compact ? Icons.dark_mode : null,
          selected: mode == ThemeMode.dark,
          onTap: () =>
              ref.read(themeModeProvider.notifier).setMode(ThemeMode.dark),
        ),
        _SegmentButton(
          key: const ValueKey('theme-system'),
          label: 'SYSTEM',
          icon: compact ? Icons.brightness_auto : null,
          selected: mode == ThemeMode.system,
          onTap: () =>
              ref.read(themeModeProvider.notifier).setMode(ThemeMode.system),
        ),
      ],
    );
  }
}

class LanguageToggle extends ConsumerWidget {
  const LanguageToggle({super.key, required this.locale});

  final AppLocale locale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return _SegmentedFrame(
      children: [
        _SegmentButton(
          key: const ValueKey('lang-pt'),
          label: 'PT',
          selected: locale == AppLocale.pt,
          onTap: () =>
              ref.read(localeProvider.notifier).setLocale(AppLocale.pt),
        ),
        _SegmentButton(
          key: const ValueKey('lang-en'),
          label: 'EN',
          selected: locale == AppLocale.en,
          onTap: () =>
              ref.read(localeProvider.notifier).setLocale(AppLocale.en),
        ),
      ],
    );
  }
}

class DesktopTabButton extends ConsumerWidget {
  const DesktopTabButton({
    super.key,
    required this.section,
    required this.selected,
    required this.label,
    required this.onTap,
  });

  final HudSection section;
  final bool selected;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;

    final control = InkWell(
      key: ValueKey('desktop-tab-${section.name}'),
      borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
      onTap: onTap,
      mouseCursor: SystemMouseCursors.click,
      hoverColor: colors.primary.withValues(alpha: 0.08),
      focusColor: colors.primary.withValues(alpha: 0.14),
      child: AnimatedContainer(
        duration: HudTokens.stateChangeDuration,
        curve: HudTokens.stateChangeCurve,
        padding: const EdgeInsets.symmetric(
          horizontal: HudTokens.gutterMd,
          vertical: HudTokens.gutterSm,
        ),
        decoration: BoxDecoration(
          color: selected ? colors.primary : colors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
          border: Border.all(
            color: selected ? colors.primary : colors.outlineVariant,
          ),
        ),
        child: Text(
          label,
          style: text.labelLg.copyWith(
            color: selected ? colors.onPrimary : colors.onSurfaceVariant,
          ),
        ),
      ),
    );
    return Semantics(button: true, selected: selected, child: control);
  }
}

class CompactIconButton extends StatelessWidget {
  const CompactIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final control = InkWell(
      borderRadius: BorderRadius.circular(HudTokens.radiusSm),
      onTap: onPressed,
      mouseCursor: SystemMouseCursors.click,
      hoverColor: colors.primary.withValues(alpha: 0.08),
      focusColor: colors.primary.withValues(alpha: 0.14),
      child: Container(
        padding: const EdgeInsets.all(HudTokens.gutterXs),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(HudTokens.radiusSm),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Icon(icon, size: 18),
      ),
    );
    final button = Semantics(button: true, label: tooltip, child: control);
    if (tooltip == null) return button;
    return Tooltip(message: tooltip!, child: button);
  }
}

class CompactLocaleButton extends ConsumerWidget {
  const CompactLocaleButton({super.key, required this.locale});

  final AppLocale locale;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;

    final control = InkWell(
      key: const ValueKey('mobile-locale-toggle'),
      onTap: () {
        final next = locale == AppLocale.pt ? AppLocale.en : AppLocale.pt;
        ref.read(localeProvider.notifier).setLocale(next);
      },
      borderRadius: BorderRadius.circular(HudTokens.radiusSm),
      mouseCursor: SystemMouseCursors.click,
      hoverColor: colors.primary.withValues(alpha: 0.08),
      focusColor: colors.primary.withValues(alpha: 0.14),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HudTokens.gutterSm,
          vertical: HudTokens.gutterXs,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(HudTokens.radiusSm),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Text(
          locale.code,
          style: text.monoSm.copyWith(color: colors.onSurface),
        ),
      ),
    );
    return Semantics(button: true, child: control);
  }
}

class _SegmentedFrame extends StatelessWidget {
  const _SegmentedFrame({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    return Container(
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: colors.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(HudTokens.radiusSm),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: children),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;
    final control = InkWell(
      borderRadius: BorderRadius.circular(HudTokens.radiusSm),
      onTap: onTap,
      mouseCursor: SystemMouseCursors.click,
      hoverColor: colors.primary.withValues(alpha: 0.08),
      focusColor: colors.primary.withValues(alpha: 0.14),
      child: AnimatedContainer(
        duration: HudTokens.stateChangeDuration,
        curve: HudTokens.stateChangeCurve,
        padding: const EdgeInsets.symmetric(
          horizontal: HudTokens.gutterSm,
          vertical: HudTokens.gutterXs,
        ),
        decoration: BoxDecoration(
          color: selected ? colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(HudTokens.radiusSm),
        ),
        child: icon == null
            ? Text(
                label,
                style: text.monoSm.copyWith(
                  color: selected ? colors.onPrimary : colors.onSurfaceVariant,
                ),
              )
            : Icon(
                icon,
                size: 16,
                color: selected ? colors.onPrimary : colors.onSurfaceVariant,
              ),
      ),
    );
    final button = Semantics(button: true, selected: selected, child: control);
    if (icon == null) return button;
    return Tooltip(message: label, child: button);
  }
}
