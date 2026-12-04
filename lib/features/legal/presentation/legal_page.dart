import 'package:material_ui/material_ui.dart';
import 'package:kainato_portfolio/core/theme/hud_tokens.dart';
import 'package:kainato_portfolio/features/legal/legal_documents.dart';

class LegalPage extends StatelessWidget {
  const LegalPage({super.key, required this.document});

  final LegalDocument document;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(document.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(HudTokens.gutterLg),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: HudTokens.maxContentWidth,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(document.updatedLabel, style: theme.textTheme.bodySmall),
                const SizedBox(height: HudTokens.gutterLg),
                for (final section in document.sections) ...[
                  Text(
                    section.heading,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: HudTokens.gutterXs),
                  for (final paragraph in section.paragraphs)
                    Padding(
                      padding: const EdgeInsets.only(
                        bottom: HudTokens.gutterSm,
                      ),
                      child: Text(paragraph, style: theme.textTheme.bodyMedium),
                    ),
                  const SizedBox(height: HudTokens.gutterMd),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
