import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/data/portfolio_data.dart';
import 'package:kainato_portfolio/core/data/contact_link.dart';
import 'package:kainato_portfolio/app/shared/widgets/metric_card.dart';
import 'package:kainato_portfolio/core/utils/kp_launcher.dart';
import 'package:kainato_portfolio/widgets/base/profile_card.dart';

import '../../../core/localization/app_language.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.onContactTap});

  final VoidCallback onContactTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isNarrow = MediaQuery.sizeOf(context).width < 740;
    final identity = Column(
      crossAxisAlignment: isNarrow
          ? CrossAxisAlignment.center
          : CrossAxisAlignment.start,
      children: [
        Text(
          tr(PortfolioData.profile.name),
          textAlign: isNarrow ? TextAlign.center : TextAlign.start,
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
            fontSize: 30,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          tr(PortfolioData.profile.role),
          style: Theme.of(
            context,
          ).textTheme.bodyLarge?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        Wrap(
          alignment: isNarrow ? WrapAlignment.center : WrapAlignment.start,
          spacing: 7,
          runSpacing: 7,
          children: [
            _ProfileChip(
              icon: Icons.location_on_outlined,
              label: tr(PortfolioData.profile.location),
              onTap: () => openExternalUrl(
                context,
                'https://maps.google.com/?q=${Uri.encodeComponent(PortfolioData.profile.location)}',
              ),
            ),
            _ProfileChip(
              icon: Icons.verified_outlined,
              label: tr(PortfolioData.profile.availability),
              highlighted: true,
              onTap: onContactTap,
            ),
            _ProfileChip(
              icon: Icons.home_work_outlined,
              label: tr(PortfolioData.profile.workPreference),
              onTap: onContactTap,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Wrap(
          alignment: isNarrow ? WrapAlignment.center : WrapAlignment.start,
          spacing: 7,
          runSpacing: 7,
          children: [
            for (final link in ContactLink.contactLinks)
              _ProfileChip(
                icon: link.icon,
                label:
                    '${tr(link.type == ContactLinkType.phone ? 'WhatsApp' : link.label)}: ${link.value}',
                onTap: () => openExternalUrl(context, link.url),
              ),
            _ProfileChip(
              icon: Icons.language,
              label: '${tr('Portfólio')}: kainato.github.io/portfolio',
              onTap: () =>
                  openExternalUrl(context, PortfolioData.profile.website),
            ),
          ],
        ),
      ],
    );
    return ProfileCard(
      padding: EdgeInsets.all(isNarrow ? 18 : 24),
      child: Column(
        children: [
          Flex(
            direction: isNarrow ? Axis.vertical : Axis.horizontal,
            crossAxisAlignment: isNarrow
                ? CrossAxisAlignment.center
                : CrossAxisAlignment.start,
            children: [
              Semantics(
                image: true,
                label: tr('Foto de Caio Calado de Araújo'),
                child: CircleAvatar(
                  radius: 43,
                  backgroundColor: colors.primaryContainer,
                  backgroundImage: const AssetImage(
                    'assets/home/caio_portrait.jpg',
                  ),
                ),
              ),
              SizedBox(width: isNarrow ? 0 : 18, height: isNarrow ? 14 : 0),
              if (isNarrow) identity else Expanded(child: identity),
              if (!isNarrow) ...[
                const SizedBox(width: 18),
                _ProfileActions(onContactTap: onContactTap),
              ],
            ],
          ),
          if (isNarrow) ...[
            const SizedBox(height: 18),
            _ProfileActions(onContactTap: onContactTap, horizontal: true),
          ],
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              const spacing = 8.0;
              final columns = constraints.maxWidth >= 760 ? 5 : 2;
              final cardWidth =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;
              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (final metric in PortfolioData.topMetrics)
                    SizedBox(
                      width: cardWidth,
                      child: MetricCard(
                        value: tr(metric.value),
                        label: tr(metric.label),
                      ),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _ProfileChip extends StatelessWidget {
  const _ProfileChip({
    required this.icon,
    required this.label,
    this.highlighted = false,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final bool highlighted;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: highlighted ? colors.primary : colors.surfaceContainerHighest,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 13,
              color: highlighted ? colors.onPrimary : colors.onSurfaceVariant,
            ),
            const SizedBox(width: 4),
            Text(
              label,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: highlighted ? colors.onPrimary : colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ProfileActions extends StatelessWidget {
  const _ProfileActions({required this.onContactTap, this.horizontal = false});

  final VoidCallback onContactTap;
  final bool horizontal;

  @override
  Widget build(BuildContext context) {
    final profile = PortfolioData.profile;
    final resumeUrl = Uri.base
        .resolve('assets/${profile.resumeAsset}')
        .toString();
    final buttons = [
      FilledButton.icon(
        onPressed: onContactTap,
        icon: const Icon(Icons.chat_bubble_outline, size: 18),
        label: Text(tr('Falar comigo')),
        style: FilledButton.styleFrom(
          minimumSize: const Size(0, 40),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          textStyle: Theme.of(
            context,
          ).textTheme.labelLarge?.copyWith(fontSize: 12),
        ),
      ),
      OutlinedButton.icon(
        onPressed: () => openExternalUrl(context, resumeUrl),
        icon: const Icon(Icons.download_outlined, size: 18),
        label: Text(tr('Currículo')),
        style: OutlinedButton.styleFrom(
          minimumSize: const Size(0, 40),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          textStyle: Theme.of(
            context,
          ).textTheme.labelLarge?.copyWith(fontSize: 12),
        ),
      ),
    ];
    return horizontal
        ? Row(
            children: [
              Expanded(child: buttons[0]),
              const SizedBox(width: 10),
              Expanded(child: buttons[1]),
            ],
          )
        : SizedBox(
            width: 176,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [buttons[0], const SizedBox(height: 7), buttons[1]],
            ),
          );
  }
}
