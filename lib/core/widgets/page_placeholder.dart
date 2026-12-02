import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/generated/app_localizations.dart';
import '../l10n/locale_provider.dart';

class PagePlaceholder extends ConsumerWidget {
  const PagePlaceholder({required this.title, super.key});

  final String title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final localizations = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          TextButton(
            onPressed: ref.read(localeProvider.notifier).toggleLocale,
            child: Text(localizations.currentLanguage),
          ),
        ],
      ),
      body: Center(
        child: SelectionArea(child: Text(title, style: Theme.of(context).textTheme.headlineMedium)),
      ),
    );
  }
}
