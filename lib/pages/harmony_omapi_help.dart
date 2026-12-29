import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../widgets/styled_header_scaffold.dart';
import 'harmony_privacy.dart';

class HarmonyOmapiHelp extends StatelessWidget {
  const HarmonyOmapiHelp({super.key});

  static void open(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const HarmonyOmapiHelp()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return StyledHeaderScaffold(
      title: l10n.omapiReaderTitle,
      subtitle: 'HarmonyOS NEXT',
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(l10n.troubleshooting, style: theme.textTheme.titleLarge),
          for (final item in [
            (Icons.sim_card_outlined, l10n.harmonyAramCheck),
            (Icons.settings_outlined, l10n.harmonyAramSettings),
          ])
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(item.$1, color: theme.colorScheme.primary),
                  const SizedBox(width: 12),
                  Expanded(child: Text(item.$2)),
                ],
              ),
            ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            onPressed: () => showCustomerSupport(context),
            icon: const Icon(Icons.support_agent),
            label: Text(l10n.customerSupport),
          ),
        ],
      ),
    );
  }
}
