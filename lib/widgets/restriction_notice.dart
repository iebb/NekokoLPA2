import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../logic/download_checks.dart';

/// Says in plain words what a profile's policy rules take away, and takes the
/// user's consent.
class RestrictionNotice extends StatelessWidget {
  const RestrictionNotice({
    super.key,
    required this.restrictions,
    required this.accepted,
    required this.onChanged,
  });

  final ProfileRestrictions restrictions;
  final bool accepted;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    Widget limit(String text) => Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.block_rounded, size: 18, color: colors.error),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(height: 1.4))),
        ],
      ),
    );
    return Material(
      color: colors.errorContainer.withValues(alpha: 0.3),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: colors.error.withValues(alpha: 0.3)),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  l10n.restrictionsTitle,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (restrictions.cannotDisable)
                  limit(l10n.restrictionCannotDisable),
                if (restrictions.cannotDelete)
                  limit(l10n.restrictionCannotDelete),
              ],
            ),
          ),
          CheckboxListTile(
            value: accepted,
            onChanged: (value) => onChanged(value ?? false),
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(l10n.restrictionsAccept),
          ),
        ],
      ),
    );
  }
}

/// Asks for consent in a dialog, for downloads without a preview page.
Future<bool> confirmRestrictions(
  BuildContext context,
  ProfileRestrictions restrictions, {
  String? profileName,
}) async {
  var accepted = false;
  final result = await showDialog<bool>(
    context: context,
    barrierDismissible: false,
    builder: (context) {
      final l10n = AppLocalizations.of(context)!;
      return StatefulBuilder(
        builder: (context, setState) => AlertDialog(
          title: profileName == null ? null : Text(profileName),
          content: SingleChildScrollView(
            child: RestrictionNotice(
              restrictions: restrictions,
              accepted: accepted,
              onChanged: (value) => setState(() => accepted = value),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: accepted ? () => Navigator.pop(context, true) : null,
              child: Text(l10n.continueButton),
            ),
          ],
        ),
      );
    },
  );
  return result ?? false;
}
