import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/hex_utils.dart';
import '../widgets/styled_header_scaffold.dart';
import 'decoded_message_view.dart';
import 'es10_registry.dart';
import 'protocol_trace.dart';

enum _Filter { all, card, server, failed }

/// What went over the card and to the SM-DP+, message by message.
class ProtocolTracePage extends StatefulWidget {
  const ProtocolTracePage({super.key, this.trace});

  final ProtocolTrace? trace;

  @override
  State<ProtocolTracePage> createState() => _ProtocolTracePageState();
}

class _ProtocolTracePageState extends State<ProtocolTracePage> {
  late final ProtocolTrace _trace = widget.trace ?? ProtocolTrace.instance;
  late List<TraceMessage> _messages = groupTrace(_trace.entries);
  Timer? _refresh;
  _Filter _filter = _Filter.all;
  String _search = '';

  @override
  void initState() {
    super.initState();
    _trace.addListener(_onTrace);
  }

  /// A profile download adds hundreds of entries, so they are shown in batches.
  void _onTrace() {
    _refresh ??= Timer(const Duration(milliseconds: 200), () {
      _refresh = null;
      if (mounted) setState(() => _messages = groupTrace(_trace.entries));
    });
  }

  @override
  void dispose() {
    _trace.removeListener(_onTrace);
    _refresh?.cancel();
    super.dispose();
  }

  List<TraceMessage> get _visible {
    final needle = _search.trim().toLowerCase();
    return _messages.where((message) {
      final matches = switch (_filter) {
        _Filter.all => true,
        _Filter.card => message.http == null,
        _Filter.server => message.http != null,
        _Filter.failed => message.failed,
      };
      if (!matches || needle.isEmpty) return matches;
      if (message.name.toLowerCase().contains(needle)) return true;
      final http = message.http;
      if (http != null) {
        return '${http.url}\n${http.requestBody}\n${http.responseBody ?? ''}'
            .toLowerCase()
            .contains(needle);
      }
      final hex = needle.replaceAll(' ', '');
      return HexUtils.bytesToHex(message.requestData).contains(hex) ||
          HexUtils.bytesToHex(message.responseData).contains(hex);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final visible = _visible;
    return StyledHeaderScaffold(
      title: 'Protocol trace',
      subtitle: _trace.paused
          ? 'Paused'
          : 'Recording in memory, ${_messages.length} messages',
      actions: [
        IconButton(
          icon: Icon(_trace.paused ? Icons.play_arrow : Icons.pause),
          tooltip: _trace.paused ? 'Resume recording' : 'Pause recording',
          onPressed: () => setState(() => _trace.paused = !_trace.paused),
        ),
        IconButton(
          icon: const Icon(Icons.copy, size: 20),
          tooltip: 'Copy shown messages',
          onPressed: visible.isEmpty
              ? null
              : () => copyExport(
                  context,
                  ({required shareable}) =>
                      exportTrace(visible, shareable: shareable),
                ),
        ),
        IconButton(
          icon: const Icon(Icons.delete_outline),
          tooltip: 'Clear trace',
          onPressed: _messages.isEmpty
              ? null
              : () {
                  _trace.clear();
                  setState(() => _messages = const []);
                },
        ),
      ],
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search names, hex or server data',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                isDense: true,
              ),
              autocorrect: false,
              onChanged: (value) => setState(() => _search = value),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                for (final (filter, label) in const [
                  (_Filter.all, 'All'),
                  (_Filter.card, 'Card'),
                  (_Filter.server, 'Server'),
                  (_Filter.failed, 'Failed'),
                ])
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: ChoiceChip(
                      label: Text(label),
                      selected: _filter == filter,
                      onSelected: (_) => setState(() => _filter = filter),
                    ),
                  ),
              ],
            ),
          ),
          Expanded(
            child: visible.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Text(
                        _messages.isEmpty
                            ? 'Nothing recorded yet. Use a card or download a '
                                  'profile and its messages appear here.'
                            : 'Nothing matches.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: EdgeInsets.only(
                      bottom: MediaQuery.paddingOf(context).bottom,
                    ),
                    itemCount: visible.length,
                    separatorBuilder: (_, _) => const Divider(height: 1),
                    // Newest first: the last thing that happened is usually
                    // the one being looked for.
                    itemBuilder: (context, index) =>
                        _buildTile(visible[visible.length - 1 - index]),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildTile(TraceMessage message) {
    final scheme = Theme.of(context).colorScheme;
    return ListTile(
      key: ObjectKey(message.first),
      dense: true,
      leading: Icon(
        message.http == null ? Icons.sim_card_outlined : Icons.cloud_outlined,
        color: message.failed ? scheme.error : scheme.primary,
      ),
      title: Text(message.name, maxLines: 1, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        _subtitle(message),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text('${message.elapsed.inMilliseconds} ms'),
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute<void>(
          builder: (_) => TraceMessagePage(message: message),
        ),
      ),
    );
  }
}

String _clock(DateTime time) {
  String two(int value) => value.toString().padLeft(2, '0');
  return '${two(time.hour)}:${two(time.minute)}:${two(time.second)}.'
      '${time.millisecond.toString().padLeft(3, '0')}';
}

String _subtitle(TraceMessage message) {
  final time = _clock(message.first.time);
  final http = message.http;
  if (http != null) {
    return '$time  ${http.status == null ? 'no answer' : 'HTTP ${http.status}'}'
        '  ${http.url.host}';
  }
  final sw = message.sw;
  return '$time  ${sw == null ? 'no answer' : hexStatusWord(sw)}'
      '  ${message.requestData.length} > ${message.responseData.length} bytes'
      '  ch ${message.apdus.first.channel}';
}

class TraceMessagePage extends StatelessWidget {
  const TraceMessagePage({super.key, required this.message});

  final TraceMessage message;

  @override
  Widget build(BuildContext context) {
    final http = message.http;
    final sw = message.sw;
    return StyledHeaderScaffold(
      title: message.name,
      subtitle: _subtitle(message),
      actions: [
        IconButton(
          icon: const Icon(Icons.copy, size: 20),
          tooltip: 'Copy message',
          onPressed: () => copyExport(
            context,
            ({required shareable}) =>
                exportTrace([message], shareable: shareable),
          ),
        ),
      ],
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          16 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          if (sw != null)
            Text('${hexStatusWord(sw)}  ${describeStatusWord(sw)}'),
          if (message.error != null)
            SelectableText(
              '${message.error}',
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          if (http != null) ...[
            _heading(context, 'URL'),
            SelectableText('${http.url}'),
            _heading(context, 'Request'),
            _JsonBody(body: http.requestBody),
            _heading(context, 'Response'),
            _JsonBody(body: http.responseBody ?? ''),
          ] else ...[
            _heading(context, 'Request'),
            DecodedMessageView(data: message.requestData, isResponse: false),
            _heading(context, 'Response'),
            DecodedMessageView(data: message.responseData, isResponse: true),
            _heading(context, 'APDUs'),
            for (final apdu in message.apdus)
              SelectableText(
                '>> ${HexUtils.bytesToHex(apdu.command).toUpperCase()}\n'
                '<< ${apdu.response == null ? '-' : HexUtils.bytesToHex(apdu.response!).toUpperCase()}'
                '  (${apdu.elapsed.inMilliseconds} ms)\n',
                style: AppTheme.mono(const TextStyle(fontSize: 12)),
              ),
          ],
        ],
      ),
    );
  }

  Widget _heading(BuildContext context, String text) => Padding(
    padding: const EdgeInsets.only(top: 20, bottom: 6),
    child: Text(text, style: Theme.of(context).textTheme.titleSmall),
  );
}

/// ES9+ JSON. Its Base64 fields open in the decoder view.
class _JsonBody extends StatelessWidget {
  const _JsonBody({required this.body});

  final String body;

  @override
  Widget build(BuildContext context) {
    if (body.isEmpty) return const Text('No data');
    Object? json;
    try {
      json = jsonDecode(body);
    } on FormatException {
      json = null;
    }
    if (json is! Map<String, dynamic>) return SelectableText(body);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final entry in json.entries) _buildField(entry.key, entry.value),
      ],
    );
  }

  Widget _buildField(String key, Object? value) {
    // transactionId is hexadecimal, not Base64.
    final data = value is String && value.length > 24 && key != 'transactionId'
        ? _tryBase64(value)
        : null;
    final style = AppTheme.mono(const TextStyle(fontSize: 12));
    if (data != null && tryParseTlv(data) != null) {
      return ExpansionTile(
        tilePadding: EdgeInsets.zero,
        childrenPadding: const EdgeInsets.only(bottom: 12),
        title: Text(key),
        subtitle: Text('${data.length} bytes'),
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: DecodedMessageView(data: data, isResponse: true),
          ),
        ],
      );
    }
    final text = value is String
        ? value
        : const JsonEncoder.withIndent('  ').convert(value);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: SelectableText('$key: $text', style: style),
    );
  }

  static Uint8List? _tryBase64(String value) {
    try {
      return base64Decode(value);
    } on FormatException {
      return null;
    }
  }
}
