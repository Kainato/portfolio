import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kainato_portfolio/core/external_links/external_links.dart';
import 'package:kainato_portfolio/core/external_links/launch_feedback.dart';
import 'package:kainato_portfolio/features/legal/legal_documents.dart';
import 'package:kainato_portfolio/features/legal/presentation/legal_page.dart';
import 'package:kainato_portfolio/features/portfolio/domain/entities/cv_profile.dart';
import 'package:kainato_portfolio/features/portfolio/presentation/providers/preferences_providers.dart';
import 'package:kainato_portfolio/l10n/generated/app_localizations.dart';

class LegalFooter extends ConsumerWidget {
  const LegalFooter({super.key, required this.profile});

  final CvProfile profile;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Column(
      children: [
        Text(
          '${profile.fullName} · ${profile.contact.location}',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodySmall,
        ),
        Wrap(
          alignment: WrapAlignment.center,
          children: [
            TextButton(
              onPressed: () => launchWithFeedback(
                context,
                () => launchMail(profile.contact.email),
              ),
              child: Text(profile.contact.email),
            ),
            if (profile.contact.phone.trim().isNotEmpty)
              TextButton(
                onPressed: () => launchWithFeedback(
                  context,
                  () => launchPhone(profile.contact.phone),
                ),
                child: Text(profile.contact.phone),
              ),
            TextButton(
              onPressed: () => _open(context, LegalDocuments.privacy(locale)),
              child: Text(l10n.legalPrivacyLink),
            ),
            TextButton(
              onPressed: () => _open(context, LegalDocuments.terms(locale)),
              child: Text(l10n.legalTermsLink),
            ),
            TextButton(
              onPressed: () => showLicensePage(
                context: context,
                applicationName: profile.shortName,
              ),
              child: Text(l10n.legalLicensesLink),
            ),
          ],
        ),
      ],
    );
  }

  void _open(BuildContext context, LegalDocument document) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => LegalPage(document: document)),
    );
  }
}
