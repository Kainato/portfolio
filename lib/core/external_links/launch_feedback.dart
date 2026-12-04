import 'package:material_ui/material_ui.dart';
import 'package:kainato_portfolio/l10n/generated/app_localizations.dart';

/// Runs [launch] and shows a SnackBar when the link could not be opened.
Future<void> launchWithFeedback(
  BuildContext context,
  Future<bool> Function() launch,
) async {
  final messenger = ScaffoldMessenger.of(context);
  final message = AppLocalizations.of(context)!.linkOpenFailed;
  final opened = await launch();
  if (!opened && context.mounted) {
    messenger.showSnackBar(SnackBar(content: Text(message)));
  }
}
