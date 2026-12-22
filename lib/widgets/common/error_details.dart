import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../l10n/app_localizations.dart';
import '../../theme/app_theme.dart';
import '../../settings/app_settings.dart';

/// The original error text, folded away under a plain message.
class ErrorDetails extends StatelessWidget {
  const ErrorDetails(this.details, {super.key});

  final String details;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 600),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: Material(
          type: MaterialType.transparency,
          child: ExpansionTile(
            initiallyExpanded: AppSettings().developerModeEnabled,
            title: Text(
              l10n.technicalDetails,
              style: TextStyle(
                fontSize: 13,
                color: AppTheme.onSurfaceSubtle(context),
              ),
            ),
            childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            expandedCrossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SelectableText(
                details,
                style: AppTheme.mono(
                  TextStyle(
                    fontSize: 12,
                    color: AppTheme.onSurfaceSubtle(context),
                  ),
                ),
              ),
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: TextButton.icon(
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: details));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text(l10n.copiedToClipboardShort)),
                    );
                  },
                  icon: const Icon(Icons.copy_rounded, size: 16),
                  label: Text(l10n.copyDetails),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
