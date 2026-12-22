import 'package:flutter/material.dart';

import '../widgets/styled_header_scaffold.dart';
import 'card_report.dart';
import 'decoded_message_view.dart';
import 'dev_tools_target.dart';

/// Everything the card says about itself, read with one tap.
class CardReportPage extends StatefulWidget {
  const CardReportPage({super.key, required this.target});

  final DevToolsTarget target;

  @override
  State<CardReportPage> createState() => _CardReportPageState();
}

class _CardReportPageState extends State<CardReportPage> {
  final List<CardAnswer> _answers = [];
  CardReport? _report;
  Object? _error;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _read();
  }

  Future<void> _read() async {
    setState(() {
      _busy = true;
      _error = null;
      _report = null;
      _answers.clear();
    });
    try {
      final report = await readCardReport(
        widget.target,
        onAnswer: (answer) {
          if (mounted) setState(() => _answers.add(answer));
        },
      );
      if (mounted) setState(() => _report = report);
    } catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _editDefaultSmdp() async {
    final address = await showDialog<String>(
      context: context,
      builder: (_) => const _DefaultSmdpDialog(),
    );
    if (address == null || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.target.withCard(
        () => widget.target.manager.setDefaultSmdpAddress(address),
      );
      widget.target.onCardChanged();
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e;
          _busy = false;
        });
      }
      return;
    }
    if (mounted) await _read();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final report = _report;
    return StyledHeaderScaffold(
      title: 'Card report',
      subtitle: widget.target.reader.name,
      actions: [
        IconButton(
          icon: const Icon(Icons.copy, size: 20),
          tooltip: 'Copy report',
          onPressed: report == null
              ? null
              : () => copyExport(context, report.toText),
        ),
        IconButton(
          icon: const Icon(Icons.refresh),
          tooltip: 'Read again',
          onPressed: _busy ? null : _read,
        ),
      ],
      body: Column(
        children: [
          if (_busy) const LinearProgressIndicator(),
          Expanded(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                8,
                8,
                8,
                16 + MediaQuery.paddingOf(context).bottom,
              ),
              children: [
                if (_error != null)
                  ListTile(
                    leading: Icon(
                      Icons.error_outline,
                      color: theme.colorScheme.error,
                    ),
                    title: SelectableText('$_error'),
                  ),
                if (report != null)
                  ListTile(
                    title: const Text('Connection'),
                    subtitle: SelectableText(
                      [
                        '${report.adapterType}, channel ${report.channel}',
                        'AID ${report.aid ?? '-'}',
                        'ATR ${report.atr ?? '-'}',
                        if (report.roundTrips.isNotEmpty)
                          'Round trip ${report.describeRoundTrips()}',
                      ].join('\n'),
                    ),
                  ),
                for (final answer in _answers) _buildAnswer(answer, theme),
                if (report != null)
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.dns_outlined),
                      label: const Text('Set default SM-DP+'),
                      onPressed: _busy ? null : _editDefaultSmdp,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnswer(CardAnswer answer, ThemeData theme) {
    final summary = answer.summary.join('\n');
    if (answer.error != null) {
      return ListTile(
        title: Text(answer.query.title),
        subtitle: Text(
          summary,
          style: TextStyle(color: theme.colorScheme.error),
        ),
      );
    }
    return ExpansionTile(
      title: Text(answer.query.title),
      subtitle: Text(summary),
      shape: const Border(),
      childrenPadding: const EdgeInsetsDirectional.fromSTEB(16, 0, 8, 12),
      children: [
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: DecodedMessageView(data: answer.response!, isResponse: true),
        ),
      ],
    );
  }
}

class _DefaultSmdpDialog extends StatefulWidget {
  const _DefaultSmdpDialog();

  @override
  State<_DefaultSmdpDialog> createState() => _DefaultSmdpDialogState();
}

class _DefaultSmdpDialogState extends State<_DefaultSmdpDialog> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final address = _controller.text.trim();
    final valid = isValidSmdpAddress(address);
    return AlertDialog(
      title: const Text('Default SM-DP+'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Written to the card, replacing the current address. Leave it '
            'empty to remove the address.',
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _controller,
            autofocus: true,
            autocorrect: false,
            keyboardType: TextInputType.url,
            decoration: InputDecoration(
              labelText: 'Server address',
              hintText: 'smdp.example.com',
              border: const OutlineInputBorder(),
              errorText: valid ? null : 'Enter a host name, without https://',
            ),
            onChanged: (_) => setState(() {}),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: valid ? () => Navigator.pop(context, address) : null,
          child: Text(address.isEmpty ? 'Remove address' : 'Write address'),
        ),
      ],
    );
  }
}
