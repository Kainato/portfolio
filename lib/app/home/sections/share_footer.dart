import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:kainato_portfolio/core/data/contact_link.dart';
import 'package:kainato_portfolio/core/data/portfolio_data.dart';
import 'package:kainato_portfolio/core/utils/kp_launcher.dart';
import 'package:kainato_portfolio/widgets/base/profile_card.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../../core/localization/app_language.dart';

class ShareFooter extends StatelessWidget {
  const ShareFooter({super.key});

  @override
  Widget build(BuildContext context) => ProfileCard(
    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
    child: LayoutBuilder(
      builder: (context, constraints) {
        final isNarrow = constraints.maxWidth < 480;
        final url = Semantics(
          link: true,
          label: PortfolioData.profile.website,
          child: InkWell(
            onTap: () =>
                openExternalUrl(context, PortfolioData.profile.website),
            child: Text(
              PortfolioData.profile.website.replaceFirst('https://', ''),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        );
        final actions = Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextButton.icon(
              onPressed: () => _showShareSheet(context),
              icon: const Icon(Icons.share_outlined, size: 18),
              label: Text(tr('Compartilhar')),
            ),
            _socialButton(
              context,
              ContactLink.contactLinks.firstWhere(
                (link) => link.type == ContactLinkType.github,
              ),
            ),
            _socialButton(
              context,
              ContactLink.contactLinks.firstWhere(
                (link) => link.type == ContactLinkType.linkedin,
              ),
            ),
          ],
        );
        return isNarrow
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  url,
                  Align(alignment: Alignment.centerRight, child: actions),
                ],
              )
            : Row(
                children: [
                  Expanded(child: url),
                  actions,
                ],
              );
      },
    ),
  );

  Widget _socialButton(BuildContext context, ContactLink link) => Semantics(
    button: true,
    label: '${tr('Abrir ')}${link.label}',
    child: IconButton(
      tooltip: link.label,
      onPressed: () => openExternalUrl(context, link.url),
      icon: FaIcon(
        link.type == ContactLinkType.github
            ? FontAwesomeIcons.github
            : FontAwesomeIcons.linkedinIn,
        size: 18,
      ),
    ),
  );
}

Future<void> _showShareSheet(BuildContext context) async {
  final url = PortfolioData.profile.website;
  final shareText = tr(PortfolioData.profile.shareTitle);
  final encodedUrl = Uri.encodeComponent(url);
  final encodedText = Uri.encodeComponent('$shareText $url');
  final shares = [
    _ShareTarget(
      label: 'WhatsApp',
      icon: FontAwesomeIcons.whatsapp,
      url: 'https://wa.me/?text=$encodedText',
    ),
    _ShareTarget(
      label: 'LinkedIn',
      icon: FontAwesomeIcons.linkedinIn,
      url: 'https://www.linkedin.com/sharing/share-offsite/?url=$encodedUrl',
    ),
    _ShareTarget(
      label: 'Telegram',
      icon: FontAwesomeIcons.telegram,
      url:
          'https://t.me/share/url?url=$encodedUrl&text=${Uri.encodeComponent(shareText)}',
    ),
    _ShareTarget(
      label: tr('E-mail'),
      icon: FontAwesomeIcons.envelope,
      url: Uri(
        scheme: 'mailto',
        queryParameters: {'subject': shareText, 'body': '$shareText\n$url'},
      ).toString(),
    ),
  ];

  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (sheetContext) {
      final colors = Theme.of(sheetContext).colorScheme;
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 8, 24, 28),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 540),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    tr('Compartilhar perfil'),
                    style: Theme.of(sheetContext).textTheme.titleLarge
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 16),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: colors.surfaceContainerLow,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(child: SelectableText(url)),
                        TextButton.icon(
                          onPressed: () async {
                            await Clipboard.setData(ClipboardData(text: url));
                            if (sheetContext.mounted) {
                              Navigator.of(sheetContext).pop();
                            }
                            if (context.mounted) {
                              ScaffoldMessenger.of(context)
                                ..hideCurrentSnackBar()
                                ..showSnackBar(
                                  SnackBar(content: Text(tr('Link copiado'))),
                                );
                            }
                          },
                          icon: const Icon(Icons.copy_outlined),
                          label: Text(tr('Copiar link')),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      for (final target in shares)
                        Semantics(
                          button: true,
                          label: '${tr('Compartilhar por')} ${target.label}',
                          child: OutlinedButton.icon(
                            onPressed: () =>
                                openExternalUrl(sheetContext, target.url),
                            icon: FaIcon(target.icon, size: 17),
                            label: Text(target.label),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: QrImageView(
                      data: url,
                      version: QrVersions.auto,
                      size: 160,
                      semanticsLabel: tr('QR code do portfólio'),
                    ),
                  ),
                  const SizedBox(height: 8),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 330),
                    child: Text(
                      tr(
                        'Aponte a câmera do celular para abrir o perfil. Bom para imprimir ou mostrar numa conversa.',
                      ),
                      textAlign: TextAlign.center,
                      style: Theme.of(sheetContext).textTheme.bodySmall
                          ?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

class _ShareTarget {
  const _ShareTarget({
    required this.label,
    required this.icon,
    required this.url,
  });
  final String label;
  final FaIconData icon;
  final String url;
}
