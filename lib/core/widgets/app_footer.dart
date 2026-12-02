import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';

@immutable
class FooterLink {
  const FooterLink({required this.label, required this.uri});

  final String label;
  final Uri uri;
}

class AppFooter extends StatelessWidget {
  const AppFooter({
    required this.brand,
    required this.copyright,
    required this.builtWith,
    this.links = const [],
    super.key,
  });

  final String brand;
  final String copyright;
  final String builtWith;
  final List<FooterLink> links;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.gutterMobile,
        vertical: AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(top: BorderSide(color: theme.colorScheme.outline)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSpacing.contentMaxWidth),
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: AppSpacing.lg,
            runSpacing: AppSpacing.md,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(brand, style: theme.textTheme.labelLarge),
                  const SizedBox(height: AppSpacing.xs),
                  Text(copyright, style: theme.textTheme.labelSmall),
                ],
              ),
              Wrap(
                spacing: AppSpacing.xs,
                children: [
                  for (final link in links)
                    TextButton(
                      onPressed: () => launchUrl(
                        link.uri,
                        mode: LaunchMode.externalApplication,
                      ),
                      style: TextButton.styleFrom(
                        shape: RoundedRectangleBorder(borderRadius: AppRadii.microBorder),
                      ),
                      child: Text(link.label),
                    ),
                ],
              ),
              Text(builtWith, style: theme.textTheme.labelSmall),
            ],
          ),
        ),
      ),
    );
  }
}
