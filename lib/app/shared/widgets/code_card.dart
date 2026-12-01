import 'package:flutter/material.dart';
import 'package:kainato_portfolio/core/theme/app_theme.dart';

/// Code window with lightweight Dart syntax highlighting and line numbers.
class CodeCard extends StatelessWidget {
  const CodeCard({
    super.key,
    required this.code,
    this.title = 'snippet.dart',
    this.padding = const EdgeInsets.all(16),
  });

  final String code;
  final String title;
  final EdgeInsetsGeometry padding;

  static const _keywords = {
    'abstract',
    'as',
    'assert',
    'async',
    'await',
    'break',
    'case',
    'catch',
    'class',
    'const',
    'continue',
    'covariant',
    'default',
    'deferred',
    'do',
    'dynamic',
    'else',
    'enum',
    'export',
    'extends',
    'extension',
    'external',
    'factory',
    'false',
    'final',
    'finally',
    'for',
    'Function',
    'get',
    'hide',
    'if',
    'implements',
    'import',
    'in',
    'interface',
    'is',
    'late',
    'library',
    'mixin',
    'new',
    'null',
    'of',
    'on',
    'operator',
    'part',
    'required',
    'rethrow',
    'return',
    'set',
    'show',
    'static',
    'super',
    'switch',
    'sync',
    'this',
    'throw',
    'true',
    'try',
    'typedef',
    'var',
    'void',
    'while',
    'with',
    'yield',
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.extension<AppThemeTokens>();
    final colors = theme.colorScheme;
    final style = tokens?.codeSmall ?? theme.textTheme.bodySmall!;
    final lineCount = '\n'.allMatches(code).length + 1;

    return Container(
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(tokens?.radiusMd ?? 12),
        border: Border.all(
          color: tokens?.structuralBorder ?? colors.outlineVariant,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _CodeWindowHeader(title: title),
          Padding(
            padding: padding,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      for (var line = 1; line <= lineCount; line++)
                        Text(
                          '$line',
                          style: style.copyWith(
                            color: colors.onSurfaceVariant.withValues(
                              alpha: .55,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 14),
                  SelectableText.rich(
                    TextSpan(children: _highlight(code, style, colors)),
                    style: style,
                    maxLines: lineCount,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<InlineSpan> _highlight(
    String source,
    TextStyle base,
    ColorScheme colors,
  ) {
    final isDark = colors.brightness == Brightness.dark;
    final pattern = RegExp(
      r"""//[^\n]*|"(?:\\.|[^"\\])*"|'(?:\\.|[^'\\])*'|\b\d+(?:\.\d+)?\b|[A-Za-z_$][\w$]*|.""",
      multiLine: true,
    );
    final spans = <InlineSpan>[];
    for (final match in pattern.allMatches(source)) {
      final token = match.group(0)!;
      var color = base.color ?? colors.onSurface;
      if (token.startsWith('//')) {
        color = colors.onSurfaceVariant;
      } else if (token.startsWith('"') || token.startsWith("'")) {
        color = isDark ? const Color(0xFFA3E635) : const Color(0xFF4D7C0F);
      } else if (double.tryParse(token) != null) {
        color = isDark ? const Color(0xFFFBBF24) : const Color(0xFFB45309);
      } else if (_keywords.contains(token)) {
        color = colors.primary;
      }
      spans.add(
        TextSpan(
          text: token,
          style: base.copyWith(color: color),
        ),
      );
    }
    return spans;
  }
}

class _CodeWindowHeader extends StatelessWidget {
  const _CodeWindowHeader({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = theme.extension<AppThemeTokens>();
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          bottom: BorderSide(
            color: tokens?.structuralBorder ?? colors.outlineVariant,
          ),
        ),
      ),
      child: Row(
        children: [
          for (final color in const [
            Color(0xFFFF8A80),
            Color(0xFFFFD180),
            Color(0xFFA3E635),
          ]) ...[
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(tokens?.radiusFull ?? 9999),
              ),
            ),
            const SizedBox(width: 5),
          ],
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              title,
              overflow: TextOverflow.ellipsis,
              style: (tokens?.labelCode ?? theme.textTheme.labelMedium)
                  ?.copyWith(color: colors.onSurfaceVariant),
            ),
          ),
        ],
      ),
    );
  }
}
