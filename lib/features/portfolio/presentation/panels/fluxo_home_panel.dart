import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/external_links/external_links.dart';
import 'package:kainato_portfolio/core/external_links/launch_feedback.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/widgets/iridescent_sphere.dart';
import 'package:kainato_portfolio/l10n/generated/app_localizations.dart';

class FluxoHomePanel extends ConsumerWidget {
  const FluxoHomePanel({
    super.key,
    required this.profile,
    required this.onViewProjects,
  });

  final CvProfile profile;
  final VoidCallback onViewProjects;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = HudStrings(
      ref.watch(localeProvider),
      ref.watch(cvEnTranslationsProvider),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < HudTokens.tabletBreakpoint;
        final summary = strings.translateCvText(profile.summary);

        if (compact) {
          return SizedBox(
            height: 620,
            child: Stack(
              children: [
                Positioned.fill(
                  top: 40,
                  bottom: 220,
                  child: const IridescentSphere(compact: true),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  top: 8,
                  child: _EditorialTitle(compact: true),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: _HomeSummary(
                    summary: summary,
                    availability: strings.availabilityBadge,
                    email: profile.contact.email,
                    compact: true,
                    onViewProjects: onViewProjects,
                    onEmail: () => launchWithFeedback(
                      context,
                      () => launchMail(profile.contact.email),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return SizedBox(
          height: 620,
          child: Stack(
            fit: StackFit.expand,
            children: [
              const Positioned.fill(child: IridescentSphere()),
              Positioned.fill(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: HudTokens.gutterLg,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 44,
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: _EditorialTitle(compact: false),
                        ),
                      ),
                      const Spacer(flex: 18),
                      Expanded(
                        flex: 38,
                        child: Align(
                          alignment: Alignment.centerRight,
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 360),
                            child: _HomeSummary(
                              summary: summary,
                              availability: strings.availabilityBadge,
                              email: profile.contact.email,
                              compact: false,
                              onViewProjects: onViewProjects,
                              onEmail: () => launchWithFeedback(
                                context,
                                () => launchMail(profile.contact.email),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _EditorialTitle extends StatelessWidget {
  const _EditorialTitle({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;
    final l10n = AppLocalizations.of(context)!;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.heroCodeWord,
          style: compact
              ? text.displayLgMobile.copyWith(
                  fontFamily: 'Inter',
                  fontStyle: FontStyle.italic,
                  height: 0.92,
                  color: colors.onSurface,
                  fontWeight: FontWeight.w400,
                )
              : text.displayLg.copyWith(
                  fontFamily: 'Inter',
                  fontSize: 72,
                  fontStyle: FontStyle.italic,
                  height: 0.92,
                  color: colors.onSurface,
                  fontWeight: FontWeight.w400,
                ),
        ),
        Text(
          l10n.heroCreativeWord,
          style: compact
              ? text.displayLgMobile.copyWith(
                  fontFamily: 'Rajdhani',
                  height: 0.96,
                  letterSpacing: 0.8,
                  color: colors.onSurface,
                )
              : text.displayLg.copyWith(
                  fontFamily: 'Rajdhani',
                  fontSize: 96,
                  height: 0.96,
                  letterSpacing: 1.2,
                  color: colors.onSurface,
                ),
        ),
      ],
    );
  }
}

class _HomeSummary extends StatelessWidget {
  const _HomeSummary({
    required this.summary,
    required this.availability,
    required this.email,
    required this.compact,
    required this.onViewProjects,
    required this.onEmail,
  });

  final String summary;
  final String availability;
  final String email;
  final bool compact;
  final VoidCallback onViewProjects;
  final VoidCallback onEmail;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;

    return Container(
      padding: compact
          ? EdgeInsets.zero
          : const EdgeInsets.all(HudTokens.gutterLg),
      decoration: compact
          ? null
          : BoxDecoration(
              color: colors.surfaceContainerLowest.withValues(alpha: 0.82),
              borderRadius: BorderRadius.circular(HudTokens.radiusMd),
              border: Border.all(color: colors.outlineVariant),
            ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            availability,
            style: text.labelSm.copyWith(color: colors.primary),
          ),
          const SizedBox(height: HudTokens.gutterXs),
          TextButton(
            onPressed: onEmail,
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              email,
              style: text.labelMd.copyWith(color: colors.onSurface),
            ),
          ),
          const SizedBox(height: HudTokens.gutterSm),
          Text(
            summary,
            style: text.bodyLg.copyWith(
              color: colors.onSurfaceVariant,
              height: 1.55,
            ),
          ),
          const SizedBox(height: HudTokens.gutterLg),
          FilledButton.icon(
            onPressed: onViewProjects,
            icon: const Icon(Icons.arrow_forward, size: 18),
            label: Text(AppLocalizations.of(context)!.heroViewProjects),
          ),
        ],
      ),
    );
  }
}
