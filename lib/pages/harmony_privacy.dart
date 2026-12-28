import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../l10n/app_localizations.dart';

const _policyUrl = 'https://lpa.nekoko.ee/privacy';
const supportAddress = 'kosmo@nekoko.ee';

/// Gate startup, including reader discovery, plugins and background requests.
/// Store a separate decision from the optional installation report setting.
class HarmonyPrivacy {
  static const _acceptedKey = 'harmonyPrivacyAcceptedV1';

  static Future<bool> accepted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_acceptedKey) == true;
  }

  static Future<void> accept({required bool reports}) async {
    final prefs = await SharedPreferences.getInstance();
    if (!await prefs.setBool('enableNekokoStats', reports) ||
        !await prefs.setBool(_acceptedKey, true)) {
      throw StateError('Could not save privacy settings');
    }
  }
}

Future<void> readPrivacyPolicy(BuildContext context) async {
  try {
    if (await launchUrl(
      Uri.parse(_policyUrl),
      mode: LaunchMode.externalApplication,
    )) {
      return;
    }
  } catch (_) {
    // Show a selectable address if there is no browser handler.
  }
  if (!context.mounted) return;
  final l10n = AppLocalizations.of(context)!;
  await showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(l10n.privacyPolicy),
      content: const SelectableText(_policyUrl),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(MaterialLocalizations.of(context).closeButtonLabel),
        ),
      ],
    ),
  );
}

Future<void> showCustomerSupport(BuildContext context) {
  final l10n = AppLocalizations.of(context)!;
  return showDialog<void>(
    context: context,
    builder: (context) => AlertDialog(
      scrollable: true,
      title: Text(l10n.customerSupport),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.supportHint),
          const SizedBox(height: 16),
          const SelectableText(supportAddress),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () async {
            await Clipboard.setData(const ClipboardData(text: supportAddress));
            if (context.mounted) Navigator.pop(context);
          },
          child: Text(MaterialLocalizations.of(context).copyButtonLabel),
        ),
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(MaterialLocalizations.of(context).closeButtonLabel),
        ),
      ],
    ),
  );
}

class HarmonyPrivacyPrompt extends StatefulWidget {
  const HarmonyPrivacyPrompt({
    super.key,
    required this.onAccepted,
    required this.onDeclined,
  });
  final VoidCallback onAccepted;
  final VoidCallback onDeclined;

  @override
  State<HarmonyPrivacyPrompt> createState() => _HarmonyPrivacyPromptState();
}

class _HarmonyPrivacyPromptState extends State<HarmonyPrivacyPrompt> {
  bool _reports = false;
  bool _saving = false;
  bool _failed = false;

  Future<void> _accept() async {
    if (_saving) return;
    setState(() => _saving = true);
    try {
      await HarmonyPrivacy.accept(reports: _reports);
    } catch (_) {
      if (mounted) {
        setState(() {
          _saving = false;
          _failed = true;
        });
      }
      return;
    }
    if (mounted) widget.onAccepted();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: theme.colorScheme.scrim.withValues(alpha: 0.45),
        body: AlertDialog(
          scrollable: true,
          insetPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 24,
          ),
          title: Text(l10n.privacyPolicy),
          content: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l10n.harmonyPrivacyIntro),
              TextButton.icon(
                onPressed: () => readPrivacyPolicy(context),
                icon: const Icon(Icons.open_in_new, size: 18),
                label: Text(l10n.privacyReadPolicy),
              ),
              const Divider(),
              CheckboxListTile(
                contentPadding: EdgeInsets.zero,
                controlAffinity: ListTileControlAffinity.leading,
                value: _reports,
                onChanged: _saving
                    ? null
                    : (v) => setState(() => _reports = v ?? false),
                title: Text(
                  l10n.harmonyPrivacyCloud,
                  style: theme.textTheme.titleSmall,
                ),
              ),
              Text(
                l10n.harmonyPrivacyReports,
                style: theme.textTheme.bodySmall,
              ),
              if (_failed)
                Text(
                  l10n.privacySaveFailed,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: _saving ? null : widget.onDeclined,
              child: Text(l10n.privacyDecline),
            ),
            FilledButton(
              onPressed: _saving ? null : _accept,
              child: Text(l10n.privacyAccept),
            ),
          ],
        ),
      ),
    );
  }
}
