import 'dart:async';

import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/core/widgets/kainato_brand_mark.dart';
import 'package:kainato_portfolio/features/legal/presentation/legal_footer.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/l10n/generated/app_localizations.dart';

enum ShellDestination { inicio, projetos, servicos }

class FluxoDestinationNav extends StatelessWidget {
  const FluxoDestinationNav({
    super.key,
    required this.active,
    required this.onSelected,
    this.compact = false,
  });

  final ShellDestination active;
  final ValueChanged<ShellDestination> onSelected;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;
    final l10n = AppLocalizations.of(context)!;

    Widget item(ShellDestination destination, String label) {
      final selected = active == destination;
      return Semantics(
        button: true,
        selected: selected,
        label: label,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            key: ValueKey('shell-nav-${destination.name}'),
            onTap: () => onSelected(destination),
            borderRadius: BorderRadius.circular(HudTokens.radiusMd),
            child: AnimatedContainer(
              duration: MediaQuery.disableAnimationsOf(context)
                  ? Duration.zero
                  : HudTokens.stateChangeDuration,
              curve: HudTokens.stateChangeCurve,
              padding: EdgeInsets.symmetric(
                horizontal: compact ? HudTokens.gutterSm : HudTokens.gutterMd,
                vertical: HudTokens.gutterXs,
              ),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: selected ? colors.primary : Colors.transparent,
                    width: 2,
                  ),
                ),
              ),
              child: Text(
                label,
                style: text.labelMd.copyWith(
                  color: selected ? colors.onSurface : colors.onSurfaceVariant,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Wrap(
      spacing: compact ? HudTokens.gutterXs : HudTokens.gutterMd,
      runSpacing: HudTokens.gutterXs,
      children: [
        item(ShellDestination.inicio, l10n.navInicio),
        item(ShellDestination.projetos, l10n.navProjetos),
        item(ShellDestination.servicos, l10n.navServicos),
      ],
    );
  }
}

class FluxoShellFooter extends StatefulWidget {
  const FluxoShellFooter({
    super.key,
    required this.profile,
    this.compact = false,
  });

  final CvProfile profile;
  final bool compact;

  @override
  State<FluxoShellFooter> createState() => _FluxoShellFooterState();
}

class _FluxoShellFooterState extends State<FluxoShellFooter> {
  late Timer _timer;
  late DateTime _now;

  @override
  void initState() {
    super.initState();
    _now = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() => _now = DateTime.now());
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;
    final l10n = AppLocalizations.of(context)!;
    final brasilia = _now.toUtc().subtract(const Duration(hours: 3));
    final time =
        'BRT ${brasilia.hour.toString().padLeft(2, '0')}:${brasilia.minute.toString().padLeft(2, '0')}';

    final clock = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.localTimeLabel,
          style: text.monoSm.copyWith(color: colors.onSurfaceVariant),
        ),
        Text(time, style: text.labelMd.copyWith(color: colors.onSurface)),
      ],
    );

    final legal = LegalFooter(profile: widget.profile);

    final signature = Text(
      '© 2026\nFLUXO DIGITAL',
      textAlign: TextAlign.right,
      style: text.labelSm.copyWith(color: colors.onSurface),
    );

    if (widget.compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: clock),
              Expanded(child: signature),
            ],
          ),
          const SizedBox(height: HudTokens.gutterXs),
          legal,
        ],
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(vertical: HudTokens.gutterMd),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.outlineVariant)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(child: clock),
          Expanded(child: legal),
          Expanded(child: signature),
        ],
      ),
    );
  }
}

class FluxoBrandHeader extends StatelessWidget {
  const FluxoBrandHeader({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final text = context.hudText;
    final colors = context.hudColors;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        KainatoBrandMark(
          size: compact ? 44 : 58,
          glowStrength: compact ? 0.42 : 0.55,
          semanticLabel: 'Marca Kainato — início',
        ),
        const SizedBox(width: HudTokens.gutterSm),
        Text(
          'CAIO\nCALADO',
          style: text.titleLg.copyWith(
            height: 0.95,
            color: colors.onSurface,
            letterSpacing: 0.8,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
