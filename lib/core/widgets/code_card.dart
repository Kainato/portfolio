import 'package:flutter/material.dart';

import '../theme/app_radii.dart';
import '../theme/app_spacing.dart';
import '../theme/app_shadows.dart';
import '../theme/app_theme_tokens.dart';

class CodeCard extends StatelessWidget {
  const CodeCard({
    required this.fileName,
    required this.code,
    this.language = 'Dart',
    super.key,
  });

  final String fileName;
  final String code;
  final String language;

  static final _tokenPattern = RegExp(
    r'''(//[^\n]*|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|\b(?:abstract|as|async|await|class|const|final|import|late|return|static|void|var)\b|\b\d+\b|\b[A-Za-z_]\w*\b|[{}().=<>:;,])''',
  );

  static const _keywords = {
    'abstract',
    'as',
    'async',
    'await',
    'class',
    'const',
    'final',
    'import',
    'late',
    'return',
    'static',
    'void',
    'var',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.extension<PortfolioThemeTokens>()!;
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: AppRadii.cardBorder,
        border: Border.all(color: theme.colorScheme.outline),
        boxShadow: AppShadows.none,
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              children: [
                Icon(Icons.code, size: 16, color: theme.colorScheme.primary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: Text(fileName, style: theme.textTheme.labelLarge)),
                Text(language, style: theme.textTheme.labelSmall),
              ],
            ),
          ),
          Divider(height: 1, color: theme.colorScheme.outline),
          Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SelectionArea(
                child: RichText(
                  text: TextSpan(
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: theme.textTheme.bodyMedium?.color,
                    ),
                    children: _highlight(code, tokens),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<InlineSpan> _highlight(String source, PortfolioThemeTokens tokens) {
    final spans = <InlineSpan>[];
    var cursor = 0;
    for (final match in _tokenPattern.allMatches(source)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: source.substring(cursor, match.start)));
      }
      final token = match.group(0)!;
      final color = token.startsWith('//')
          ? tokens.codeComment
          : token.startsWith('"') || token.startsWith("'")
              ? tokens.codeString
              : _keywords.contains(token)
                  ? tokens.codeKeyword
                  : RegExp(r'^\d+$').hasMatch(token)
                      ? tokens.codeNumber
                      : token.startsWith(RegExp(r'[A-Z]'))
                          ? tokens.codeIdentifier
                          : null;
      spans.add(TextSpan(text: token, style: TextStyle(color: color)));
      cursor = match.end;
    }
    if (cursor < source.length) spans.add(TextSpan(text: source.substring(cursor)));
    return spans;
  }
}
