import 'package:asn1_codegen/runtime.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_theme.dart';
import '../utils/hex_utils.dart';
import 'es10_registry.dart';

void copyWithNotice(BuildContext context, String text, String notice) {
  Clipboard.setData(ClipboardData(text: text));
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(notice), duration: const Duration(seconds: 2)),
    );
}

/// Asks which form of an export to copy, then copies it.
Future<void> copyExport(
  BuildContext context,
  String Function({required bool shareable}) export,
) async {
  final shareable = await showDialog<bool>(
    context: context,
    builder: (context) => SimpleDialog(
      title: const Text('Copy as text'),
      children: [
        ListTile(
          leading: const Icon(Icons.shield_outlined),
          title: const Text('For sharing'),
          subtitle: const Text(
            'Structure, status and timing. EIDs, ICCIDs, activation codes and '
            'signatures are left out.',
          ),
          onTap: () => Navigator.pop(context, true),
        ),
        ListTile(
          leading: const Icon(Icons.lock_open_outlined),
          title: const Text('Complete'),
          subtitle: const Text(
            'Every byte, including identifiers. Keep it to yourself.',
          ),
          onTap: () => Navigator.pop(context, false),
        ),
      ],
    ),
  );
  if (shareable == null || !context.mounted) return;
  copyWithNotice(
    context,
    export(shareable: shareable),
    shareable ? 'Copied without identifiers' : 'Copied complete',
  );
}

/// A BER message as a tree, as its SGP.22 type and as hex.
class DecodedMessageView extends StatefulWidget {
  const DecodedMessageView({
    super.key,
    required this.data,
    required this.isResponse,
  });

  final Uint8List data;
  final bool isResponse;

  @override
  State<DecodedMessageView> createState() => _DecodedMessageViewState();
}

enum _View { tree, typed, hex }

class _DecodedMessageViewState extends State<DecodedMessageView> {
  _View _view = _View.tree;

  /// Rows beyond this are left to the hex view and the copy button.
  static const int _maxRows = 400;

  @override
  Widget build(BuildContext context) {
    if (widget.data.isEmpty) return const Text('No data');
    final typed = decodeEs10(widget.data, isResponse: widget.isResponse);
    final nodes = tryParseTlv(widget.data);
    final view = switch (_view) {
      _View.tree when nodes == null => _View.hex,
      _View.typed when typed == null => nodes == null ? _View.hex : _View.tree,
      final chosen => chosen,
    };
    final hex = HexUtils.bytesToHex(widget.data).toUpperCase();
    final text = switch (view) {
      _View.tree => outlineTlv(widget.data, values: true),
      _View.typed => typed!,
      _View.hex => hex,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Wrap(
                spacing: 6,
                children: [
                  if (nodes != null) _chip('Tree', _View.tree, view),
                  if (typed != null) _chip('Typed', _View.typed, view),
                  _chip('Hex', _View.hex, view),
                ],
              ),
            ),
            IconButton(
              icon: const Icon(Icons.copy, size: 18),
              tooltip: 'Copy this view',
              onPressed: () => copyWithNotice(context, text, 'Copied'),
            ),
          ],
        ),
        const SizedBox(height: 4),
        if (view == _View.tree)
          _buildTree(context, nodes!)
        else
          SelectableText(
            text,
            style: AppTheme.mono(const TextStyle(fontSize: 12, height: 1.45)),
          ),
      ],
    );
  }

  Widget _chip(String label, _View value, _View shown) => ChoiceChip(
    label: Text(label),
    selected: shown == value,
    visualDensity: VisualDensity.compact,
    onSelected: (_) => setState(() => _view = value),
  );

  Widget _buildTree(BuildContext context, List<Asn1Node> nodes) {
    final scheme = Theme.of(context).colorScheme;
    final rows = <Widget>[];
    var hidden = 0;

    void add(Asn1Node node, int depth, {bool root = false}) {
      if (rows.length >= _maxRows) {
        hidden++;
        return;
      }
      final children = tlvChildren(node);
      final description = children == null ? describeTlvValue(node) : null;
      final function = root ? es10Functions[node.tag]?.name : null;
      rows.add(
        Padding(
          // Deep trees must not push the values off a phone's screen.
          padding: EdgeInsets.only(left: depth.clamp(0, 8) * 12.0, bottom: 3),
          child: SelectableText.rich(
            TextSpan(
              style: AppTheme.mono(
                TextStyle(fontSize: 12, height: 1.4, color: scheme.onSurface),
              ),
              children: [
                TextSpan(
                  text: hexTag(node.tag),
                  style: TextStyle(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                TextSpan(
                  text: ' [${node.value.length}]',
                  style: TextStyle(color: scheme.onSurfaceVariant),
                ),
                if (function != null) TextSpan(text: ' $function'),
                if (children == null && node.value.isNotEmpty)
                  TextSpan(
                    text: ' ${HexUtils.bytesToHex(node.value).toUpperCase()}',
                  ),
                if (description != null)
                  TextSpan(
                    text: '  $description',
                    style: TextStyle(color: scheme.tertiary),
                  ),
              ],
            ),
          ),
        ),
      );
      for (final child in children ?? const <Asn1Node>[]) {
        add(child, depth + 1);
      }
    }

    for (final node in nodes) {
      add(node, 0, root: true);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...rows,
        if (hidden > 0)
          const Text('The rest is in the hex view and in the copied text.'),
      ],
    );
  }
}
