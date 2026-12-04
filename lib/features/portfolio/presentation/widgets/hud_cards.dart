import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/external_links/external_links.dart';
import 'package:kainato_portfolio/core/localization/app_locale.dart';
import 'package:kainato_portfolio/core/theme/hud_theme.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/portfolio_providers.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:url_launcher/link.dart';

class HudPill extends StatelessWidget {
  const HudPill({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final typography = context.hudText;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: HudTokens.gutterSm,
        vertical: HudTokens.gutterXs,
      ),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(HudTokens.radiusSm),
      ),
      child: Text(
        text,
        style: typography.monoSm.copyWith(color: colors.onPrimaryContainer),
      ),
    );
  }
}

class DesktopSectionBlock extends StatelessWidget {
  const DesktopSectionBlock({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: child,
    );
  }
}

class HeroDossierCard extends ConsumerWidget {
  const HeroDossierCard({super.key, required this.profile});

  final CvProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(
      ref.watch(localeProvider),
      ref.watch(cvEnTranslationsProvider),
    );

    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ExcludeSemantics(
                child: CircleAvatar(
                  radius: 34,
                  backgroundImage: AssetImage('assets/home/caio_portrait.jpg'),
                ),
              ),
              const SizedBox(width: HudTokens.gutterMd),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      profile.fullName,
                      style: text.headlineMd.copyWith(color: colors.onSurface),
                    ),
                    const SizedBox(height: HudTokens.gutterXs),
                    Text(
                      strings.heroSubtitle,
                      style: text.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: HudTokens.gutterSm),
                    HudPill(text: strings.availabilityBadge),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: HudTokens.gutterMd),
          Text(
            strings.translateCvText(profile.summary),
            style: text.bodyMd.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: HudTokens.gutterMd),
          Text(
            strings.quickLinksTitle,
            style: text.titleMd.copyWith(color: colors.primary),
          ),
          const SizedBox(height: HudTokens.gutterSm),
          Wrap(
            spacing: HudTokens.gutterSm,
            runSpacing: HudTokens.gutterSm,
            children: [
              QuickLinkButton(
                label: 'LinkedIn',
                icon: Icons.badge_outlined,
                uri: externalUri(profile.contact.linkedInUrl),
              ),
              QuickLinkButton(
                label: 'GitHub',
                icon: Icons.code,
                uri: externalUri(profile.contact.githubUrl),
              ),
              QuickLinkButton(
                label: strings.portfolioLinkLabel,
                icon: Icons.public,
                uri: externalUri(profile.contact.portfolioUrl),
              ),
              QuickLinkButton(
                label: strings.phoneLinkLabel,
                icon: Icons.phone,
                uri: phoneUri(profile.contact.phone),
              ),
              QuickLinkButton(
                label: 'E-mail',
                icon: Icons.mail_outline,
                uri: mailUri(profile.contact.email),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class StatusDossierCard extends ConsumerWidget {
  const StatusDossierCard({
    super.key,
    required this.profile,
    required this.coreStack,
    required this.isMobile,
  });

  final CvProfile profile;
  final String coreStack;
  final bool isMobile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(
      ref.watch(localeProvider),
      ref.watch(cvEnTranslationsProvider),
    );

    final stats = [
      (strings.statYearsLabel, profile.metrics.yearsExperience),
      (strings.statDownloadsLabel, profile.metrics.playStoreDownloads),
      (strings.statClinicsLabel, profile.metrics.activeClinics),
      (strings.statProfilesLabel, profile.metrics.activeProfiles),
      ('CORE STACK', coreStack),
    ];

    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.playerStatsTitle,
            style: text.titleLg.copyWith(color: colors.primary),
          ),
          const SizedBox(height: HudTokens.gutterSm),
          ...stats.map((item) {
            final isCore = item.$1 == 'CORE STACK';
            return Padding(
              padding: const EdgeInsets.only(bottom: HudTokens.gutterSm),
              child: Container(
                padding: const EdgeInsets.all(HudTokens.gutterSm),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(HudTokens.radiusSm),
                ),
                child: Row(
                  crossAxisAlignment: isCore
                      ? CrossAxisAlignment.start
                      : CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        item.$1,
                        style: text.monoSm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                    const SizedBox(width: HudTokens.gutterSm),
                    Expanded(
                      flex: isCore ? 5 : 3,
                      child: Text(
                        item.$2,
                        style: (isCore ? text.bodySm : text.titleMd).copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class QuickLinkButton extends StatelessWidget {
  const QuickLinkButton({
    super.key,
    required this.label,
    required this.icon,
    required this.uri,
  });

  final String label;
  final IconData icon;
  final Uri? uri;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;

    return Link(
      uri: uri,
      target: linkTargetFor(uri),
      builder: (context, followLink) => InkWell(
        onTap: followLink,
        borderRadius: BorderRadius.circular(HudTokens.radiusSm),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: HudTokens.gutterSm,
            vertical: HudTokens.gutterSm,
          ),
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(HudTokens.radiusSm),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 15, color: colors.primary),
              const SizedBox(width: HudTokens.gutterXs),
              Text(
                label,
                style: text.labelMd.copyWith(color: colors.onSurface),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class QuestLogCard extends ConsumerWidget {
  const QuestLogCard({
    super.key,
    required this.order,
    required this.isActive,
    required this.title,
    required this.period,
    required this.tags,
    required this.bullets,
    required this.maxBullets,
  });

  final int order;
  final bool isActive;
  final String title;
  final String period;
  final List<String> tags;
  final List<String> bullets;
  final int maxBullets;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(
      ref.watch(localeProvider),
      ref.watch(cvEnTranslationsProvider),
    );

    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: isActive
            ? colors.surfaceContainerHigh
            : colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(
          color: isActive ? colors.primary : colors.outlineVariant,
          width: isActive ? 1.4 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              HudPill(
                text: isActive
                    ? strings.activeQuestLabel
                    : strings.questClearedLabel,
              ),
              const SizedBox(width: HudTokens.gutterSm),
              Text(
                '#$order',
                style: text.monoSm.copyWith(color: colors.primary),
              ),
            ],
          ),
          const SizedBox(height: HudTokens.gutterSm),
          Text(title, style: text.titleMd.copyWith(color: colors.onSurface)),
          const SizedBox(height: HudTokens.gutterXs),
          Text(
            period,
            style: text.monoSm.copyWith(color: colors.onSurfaceVariant),
          ),
          if (tags.isNotEmpty) ...[
            const SizedBox(height: HudTokens.gutterSm),
            Wrap(
              spacing: HudTokens.gutterXs,
              runSpacing: HudTokens.gutterXs,
              children: tags
                  .map(
                    (tag) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: HudTokens.gutterSm,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHighest,
                        borderRadius: BorderRadius.circular(HudTokens.radiusSm),
                      ),
                      child: Text(
                        tag,
                        style: text.monoSm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
          const SizedBox(height: HudTokens.gutterSm),
          ...bullets
              .take(maxBullets)
              .map(
                (bullet) => Padding(
                  padding: const EdgeInsets.only(bottom: HudTokens.gutterXs),
                  child: Text(
                    '• $bullet',
                    style: text.bodySm.copyWith(color: colors.onSurfaceVariant),
                  ),
                ),
              ),
        ],
      ),
    );
  }
}

class InventoryCard extends StatelessWidget {
  const InventoryCard({
    super.key,
    required this.title,
    required this.stack,
    required this.summary,
    required this.bullets,
    required this.actionLabel,
    required this.uri,
  });

  final String title;
  final String stack;
  final String summary;
  final List<String> bullets;
  final String actionLabel;
  final Uri? uri;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;

    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: text.titleMd.copyWith(color: colors.onSurface),
          ),
          const SizedBox(height: HudTokens.gutterXs),
          Text(stack, style: text.monoSm.copyWith(color: colors.primary)),
          const SizedBox(height: HudTokens.gutterSm),
          Text(
            summary,
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: text.bodySm.copyWith(color: colors.onSurfaceVariant),
          ),
          if (bullets.isNotEmpty) ...[
            const SizedBox(height: HudTokens.gutterSm),
            ...bullets.map(
              (bullet) => Padding(
                padding: const EdgeInsets.only(bottom: HudTokens.gutterXs),
                child: Text(
                  '• $bullet',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.bodySm.copyWith(color: colors.onSurfaceVariant),
                ),
              ),
            ),
          ],
          const SizedBox(height: HudTokens.gutterSm),
          if (uri != null)
            Align(
              alignment: Alignment.bottomRight,
              child: Link(
                uri: uri,
                target: linkTargetFor(uri),
                builder: (context, followLink) => OutlinedButton.icon(
                  onPressed: followLink,
                  icon: const Icon(Icons.open_in_new, size: 16),
                  label: Text(actionLabel),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class InfoCard extends StatelessWidget {
  const InfoCard({super.key, required this.title, required this.body});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: text.titleMd.copyWith(color: colors.onSurface)),
          const SizedBox(height: HudTokens.gutterSm),
          Text(
            body,
            style: text.bodyMd.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class StatTile extends StatelessWidget {
  const StatTile({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;
    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterSm),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(value, style: text.titleLg.copyWith(color: colors.onSurface)),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.bodySm.copyWith(color: colors.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class MobilePlayerCard extends ConsumerWidget {
  const MobilePlayerCard({super.key, required this.profile});

  final CvProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final colors = context.hudColors;
    final text = context.hudText;
    final strings = HudStrings(
      ref.watch(localeProvider),
      ref.watch(cvEnTranslationsProvider),
    );

    return Container(
      padding: const EdgeInsets.all(HudTokens.gutterMd),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLowest,
        borderRadius: BorderRadius.circular(HudTokens.radiusMd),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        children: [
          Row(
            children: [
              ExcludeSemantics(
                child: CircleAvatar(
                  radius: 22,
                  backgroundImage: AssetImage('assets/home/caio_portrait.jpg'),
                ),
              ),
              const SizedBox(width: HudTokens.gutterSm),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'CAIO CALADO',
                      style: text.titleLg.copyWith(color: colors.onSurface),
                    ),
                    Text(
                      profile.metrics.levelBadge,
                      style: text.monoSm.copyWith(color: colors.primary),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: HudTokens.gutterSm),
          Row(
            children: [
              Expanded(
                child: StatTile(
                  label: strings.statYearsLabel,
                  value: profile.metrics.yearsExperience,
                ),
              ),
              const SizedBox(width: HudTokens.gutterXs),
              Expanded(
                child: StatTile(
                  label: strings.statDownloadsLabel,
                  value: profile.metrics.playStoreDownloads,
                ),
              ),
              const SizedBox(width: HudTokens.gutterXs),
              Expanded(
                child: StatTile(
                  label: strings.clinicsShortLabel,
                  value: profile.metrics.activeClinics,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class MobilePortalTile extends StatelessWidget {
  const MobilePortalTile({super.key, required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.hudColors;
    final text = context.hudText;

    final control = InkWell(
      key: ValueKey('mobile-portal-$label'),
      borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
      onTap: onTap,
      mouseCursor: SystemMouseCursors.click,
      hoverColor: colors.primary.withValues(alpha: 0.08),
      focusColor: colors.primary.withValues(alpha: 0.14),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: HudTokens.gutterMd,
          vertical: HudTokens.gutterMd,
        ),
        decoration: BoxDecoration(
          color: colors.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(HudTokens.radiusDefault),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: text.labelLg.copyWith(color: colors.onSurface),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: colors.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
    return Semantics(button: true, child: control);
  }
}
