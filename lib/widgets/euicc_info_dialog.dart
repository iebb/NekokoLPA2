import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/asn1/rsp_definitions.g.dart';
import '../theme/app_theme.dart';
import '../utils/hex_utils.dart';
import '../l10n/app_localizations.dart';

class EuiccInfoDialog {
  /// [configured] is the ES10a GetEuiccConfiguredAddresses response. It is
  /// optional: not every caller has one, and a card need not answer it.
  static void show(
    BuildContext context,
    EUICCInfo2 info2, {
    EuiccConfiguredDataResponse? configured,
  }) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: AppLocalizations.of(context)!.dismiss,
      barrierColor: Colors.black.withValues(alpha: 0.5),
      transitionDuration: const Duration(milliseconds: 300),
      pageBuilder: (context, anim1, anim2) {
        final theme = Theme.of(context);
        final l10n = AppLocalizations.of(context)!;

        String? formatVer(Uint8List? data) {
          if (data == null || data.isEmpty) return null;
          return data.map((b) => b.toString()).join('.');
        }

        String formatCiList(List<SubjectKeyIdentifier>? list) {
          if (list == null || list.isEmpty) return l10n.unavailable;
          return l10n.keysCount(list.length);
        }

        Widget row(String label, String? value, {bool isMono = true}) {
          final style = TextStyle(
            color: theme.colorScheme.onSurface,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          );
          return Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: TextStyle(
                    color: AppTheme.onSurfaceSubtle(context),
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _InfoValue(
                  value: value,
                  style: isMono
                      ? AppTheme.mono(style.copyWith(letterSpacing: 0.5))
                      : style,
                ),
              ),
            ],
          );
        }

        final svn = info2.highestSvn ?? info2.lowestSvn;

        return Center(
          child: ScaleTransition(
            scale: anim1,
            child: Container(
              width: 380,
              constraints: BoxConstraints(
                maxHeight: MediaQuery.of(context).size.height * 0.8,
              ),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.3),
                    blurRadius: 40,
                    offset: const Offset(0, 15),
                  ),
                ],
                border: Border.all(color: theme.dividerColor),
              ),
              child: Material(
                color: Colors.transparent,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Fixed Header
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: theme.colorScheme.primary.withValues(
                              alpha: 0.1,
                            ),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Icon(
                            Icons.info_rounded,
                            color: theme.colorScheme.primary,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            l10n.euiccInfo,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              letterSpacing: -0.5,
                            ),
                          ),
                        ),
                        IconButton(
                          tooltip: l10n.close,
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close),
                          iconSize: 20,
                          padding: EdgeInsets.zero,
                          constraints: const BoxConstraints(),
                          color: Colors.grey[500],
                        ),
                      ],
                    ),
                    const SizedBox(height: 24),

                    // Scrollable Content
                    Flexible(
                      child: SingleChildScrollView(
                        padding: const EdgeInsetsDirectional.only(
                          end: 8,
                        ), // Prevent scrollbar overlap
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.euiccSpecifications,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.2,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            row(
                              l10n.sasAccreditation,
                              info2.sasAcreditationNumber,
                              isMono: false,
                            ),
                            row(
                              l10n.firmwareVersion,
                              formatVer(info2.euiccFirmwareVersion),
                            ),

                            const SizedBox(height: 8),
                            Divider(color: theme.dividerColor),
                            const SizedBox(height: 8),

                            Text(
                              l10n.platformSupport,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.2,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            row(l10n.rspVersion, formatVer(svn)),
                            row(
                              l10n.bppVersion,
                              formatVer(info2.baseProfilePackageVersion),
                            ),
                            row(
                              l10n.gpVersion,
                              formatVer(info2.globalplatformVersion),
                            ),
                            row(
                              "ETSI TS 102 241",
                              formatVer(info2.ts102241Version),
                            ),

                            const SizedBox(height: 8),
                            Divider(color: theme.dividerColor),
                            const SizedBox(height: 8),

                            Text(
                              l10n.certInfrastructure,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 1.2,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                            const SizedBox(height: 8),
                            _CiExpandableRow(
                              label: l10n.euiccSignCi,
                              items: info2.euiccCiPKIdListForSigning,
                              countValue: formatCiList(
                                info2.euiccCiPKIdListForSigning,
                              ),
                            ),
                            _CiExpandableRow(
                              label: l10n.euiccVerifyCi,
                              items: info2.euiccCiPKIdListForVerification,
                              countValue: formatCiList(
                                info2.euiccCiPKIdListForVerification,
                              ),
                            ),

                            if (configured != null) ...[
                              const SizedBox(height: 8),
                              Divider(color: theme.dividerColor),
                              const SizedBox(height: 8),
                              Text(
                                l10n.configuredAddresses,
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w900,
                                  letterSpacing: 1.2,
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                              const SizedBox(height: 8),
                              // defaultDpAddress is OPTIONAL in SGP.22; only
                              // rootDsAddress is guaranteed.
                              _AddressRow(
                                label: l10n.defaultSmdpAddress,
                                value: configured.defaultDpAddress,
                              ),
                              _AddressRow(
                                label: l10n.rootDsAddress,
                                value: configured.rootDsAddress,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),

                    // Fixed Footer
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: TextButton(
                        onPressed: () => Navigator.pop(context),
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: theme.colorScheme.primary,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          l10n.done,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Short values share a trailing edge. Addresses and key IDs keep their
/// selectable, full-width layout so a substring can still be selected.
class _InfoValue extends StatefulWidget {
  const _InfoValue({
    required this.value,
    required this.style,
    this.selectable = false,
  });

  final String? value;
  final TextStyle style;
  final bool selectable;

  @override
  State<_InfoValue> createState() => _InfoValueState();
}

class _InfoValueState extends State<_InfoValue> {
  Timer? _reset;
  bool? _copied;

  Future<void> _copy(String value) async {
    bool success;
    try {
      await Clipboard.setData(ClipboardData(text: value));
      success = true;
    } on PlatformException {
      success = false;
    }
    if (!mounted) return;
    _reset?.cancel();
    setState(() => _copied = success);
    _reset = Timer(const Duration(seconds: 2), () {
      setState(() => _copied = null);
    });
  }

  @override
  void dispose() {
    _reset?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final value = widget.value?.trim() ?? '';
    final l10n = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final padding = EdgeInsets.symmetric(vertical: widget.selectable ? 6 : 10);
    if (value.isEmpty) {
      return Padding(
        padding: padding.add(const EdgeInsetsDirectional.only(end: 26)),
        child: Text(
          l10n.unavailable,
          textAlign: widget.selectable ? TextAlign.start : TextAlign.end,
          style: widget.style,
        ),
      );
    }

    void copy() => _copy(value);
    final (icon, color, message) = switch (_copied) {
      true => (Icons.check_rounded, colors.primary, l10n.voWifiCopied),
      false => (Icons.error_outline, colors.error, l10n.failed),
      null => (
        Icons.copy_rounded,
        AppTheme.onSurfaceSubtle(context),
        MaterialLocalizations.of(context).copyButtonLabel,
      ),
    };
    return Tooltip(
      message: message,
      child: InkWell(
        onTap: copy,
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: padding,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              if (widget.selectable)
                Expanded(
                  child: SelectableText(
                    value,
                    style: widget.style,
                    onTap: copy,
                  ),
                )
              else
                Flexible(
                  child: Text(
                    value,
                    textAlign: TextAlign.end,
                    style: widget.style,
                  ),
                ),
              const SizedBox(width: 8),
              Icon(icon, size: 18, color: color),
            ],
          ),
        ),
      ),
    );
  }
}

/// Addresses can span several lines below the label on narrow screens.
class _AddressRow extends StatelessWidget {
  const _AddressRow({required this.label, required this.value});

  final String label;
  final String? value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: AppTheme.onSurfaceSubtle(context),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          _InfoValue(
            value: value,
            selectable: true,
            style: AppTheme.mono(
              TextStyle(
                color: theme.colorScheme.onSurface,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CiExpandableRow extends StatefulWidget {
  final String label;
  final List<Uint8List>? items;
  final String countValue;

  const _CiExpandableRow({
    required this.label,
    required this.items,
    required this.countValue,
  });

  @override
  State<_CiExpandableRow> createState() => _CiExpandableRowState();
}

class _CiExpandableRowState extends State<_CiExpandableRow> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final hasItems = widget.items != null && widget.items!.isNotEmpty;

    return Column(
      children: [
        InkWell(
          onTap: hasItems ? () => setState(() => _expanded = !_expanded) : null,
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    widget.label,
                    style: TextStyle(
                      color: AppTheme.onSurfaceSubtle(context),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    widget.countValue,
                    textAlign: TextAlign.end,
                    style: TextStyle(
                      color: theme.colorScheme.onSurface,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                if (hasItems)
                  Icon(
                    _expanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    size: 18,
                    color: theme.colorScheme.primary.withValues(alpha: 0.7),
                  )
                else
                  const SizedBox(width: 18),
              ],
            ),
          ),
        ),
        if (_expanded && hasItems)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest.withValues(
                alpha: 0.3,
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: theme.colorScheme.primary.withValues(alpha: 0.1),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: widget.items!.map((ski) {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      Icon(
                        Icons.key_outlined,
                        size: 12,
                        color: theme.colorScheme.primary.withValues(alpha: 0.4),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _InfoValue(
                          value: HexUtils.bytesToHex(ski).toUpperCase(),
                          selectable: true,
                          style: AppTheme.mono(
                            TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: theme.colorScheme.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }
}
