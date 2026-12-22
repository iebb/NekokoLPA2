import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/hex_utils.dart';
import '../widgets/styled_header_scaffold.dart';
import 'decoded_message_view.dart';

/// Reads hex or, failing that, Base64 as used in ES9+ bodies. Returns null for
/// anything else.
Uint8List? parseBinaryText(String text) {
  final compact = text.replaceAll(RegExp(r'[\s:]|0x'), '');
  if (compact.isEmpty) return null;
  if (RegExp(r'^[0-9a-fA-F]+$').hasMatch(compact) && compact.length.isEven) {
    return HexUtils.hexToBytes(compact);
  }
  try {
    final bytes = base64Decode(
      base64.normalize(text.replaceAll(RegExp(r'\s'), '')),
    );
    return bytes.isEmpty ? null : bytes;
  } on FormatException {
    return null;
  }
}

/// Decodes a pasted message. Nothing is sent anywhere.
class TlvDecoderPage extends StatefulWidget {
  const TlvDecoderPage({super.key});

  @override
  State<TlvDecoderPage> createState() => _TlvDecoderPageState();
}

class _TlvDecoderPageState extends State<TlvDecoderPage> {
  final TextEditingController _input = TextEditingController();
  bool _isResponse = true;

  @override
  void dispose() {
    _input.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final data = parseBinaryText(_input.text);
    final invalid = data == null && _input.text.trim().isNotEmpty;
    return StyledHeaderScaffold(
      title: 'TLV decoder',
      subtitle: 'BER-TLV and SGP.22 messages',
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          16 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          TextField(
            controller: _input,
            minLines: 3,
            maxLines: 8,
            autocorrect: false,
            enableSuggestions: false,
            style: AppTheme.mono(const TextStyle(fontSize: 13)),
            decoration: InputDecoration(
              labelText: 'Hex or Base64',
              border: const OutlineInputBorder(),
              errorText: invalid ? 'Neither hex nor Base64' : null,
              suffixIcon: _input.text.isEmpty
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      tooltip: 'Clear',
                      onPressed: () => setState(_input.clear),
                    ),
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('Request')),
              ButtonSegment(value: true, label: Text('Response')),
            ],
            selected: {_isResponse},
            onSelectionChanged: (value) =>
                setState(() => _isResponse = value.single),
          ),
          const SizedBox(height: 16),
          if (data != null)
            DecodedMessageView(data: data, isResponse: _isResponse),
        ],
      ),
    );
  }
}
