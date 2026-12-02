import 'package:flutter/widgets.dart';

import '../../../../core/l10n/generated/app_localizations.dart';
import '../../../../core/widgets/page_placeholder.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) => PagePlaceholder(
        title: AppLocalizations.of(context)!.homeTitle,
      );
}
