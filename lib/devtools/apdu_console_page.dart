import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../utils/hex_utils.dart';
import '../widgets/styled_header_scaffold.dart';
import 'apdu_command.dart';
import 'apdu_script_runner.dart';
import 'decoded_message_view.dart';
import 'dev_tools_target.dart';
import 'es10_registry.dart';

class _Preset {
  const _Preset(this.label, this.target, this.script);

  final String label;
  final ApduTarget target;
  final String script;
}

const List<_Preset> _presets = [
  _Preset('EID', ApduTarget.isdr, 'BF3E035C015A  # GetEID'),
  _Preset('EuiccInfo2', ApduTarget.isdr, 'BF2200  # GetEuiccInfo2'),
  _Preset('Profiles', ApduTarget.isdr, 'BF2D00  # GetProfilesInfo'),
  _Preset('Notifications', ApduTarget.isdr, 'BF2800  # ListNotification'),
  _Preset('Rules authorisation table', ApduTarget.isdr, 'BF4300  # GetRAT'),
  _Preset(
    'ICCID file',
    ApduTarget.basic,
    '00A40004023F00  # SELECT MF\n'
        '00A40004022FE2  # SELECT EF.ICCID\n'
        '00B000000A  # READ BINARY',
  ),
  _Preset(
    'Applications on the card',
    ApduTarget.basic,
    '00A40004023F00  # SELECT MF\n'
        '00A40004022F00  # SELECT EF.DIR\n'
        '00B2010400  # READ RECORD 1',
  ),
];

class ApduConsolePage extends StatefulWidget {
  const ApduConsolePage({super.key, required this.target});

  final DevToolsTarget target;

  @override
  State<ApduConsolePage> createState() => _ApduConsolePageState();
}

class _ApduConsolePageState extends State<ApduConsolePage> {
  /// Scripts run since the app started. They can hold keys and PINs, so they
  /// are not stored.
  static final List<String> _history = [];

  final TextEditingController _script = TextEditingController();
  final TextEditingController _aid = TextEditingController();
  final List<ApduResult> _results = [];
  ApduTarget _target = ApduTarget.isdr;
  bool _stopOnError = true;
  bool _running = false;
  bool _cancelled = false;
  String? _scriptError;
  String? _aidError;

  bool get _hasBasicChannel => widget.target.reader.source.supportsRawApdu;

  @override
  void dispose() {
    _cancelled = true;
    _script.dispose();
    _aid.dispose();
    super.dispose();
  }

  Future<void> _run() async {
    final aid = _aid.text.replaceAll(RegExp(r'\s'), '').toUpperCase();
    if (_target == ApduTarget.customAid &&
        !RegExp(r'^([0-9A-F]{2}){5,16}$').hasMatch(aid)) {
      setState(() => _aidError = '5 to 16 bytes of hex');
      return;
    }
    final List<ApduCommand> commands;
    try {
      commands = parseApduScript(_script.text, target: _target);
    } on ApduScriptException catch (e) {
      setState(() => _scriptError = '$e');
      return;
    }
    setState(() {
      _scriptError = null;
      _aidError = null;
    });
    final effects = classifyApduScript(commands, target: _target);
    final changes = effects.any((effect) => effect != CardEffect.read);
    if (changes && !await _confirm(commands, effects)) return;
    if (!mounted) return;

    FocusScope.of(context).unfocus();
    _history
      ..remove(_script.text)
      ..insert(0, _script.text);
    if (_history.length > 20) _history.removeLast();
    setState(() {
      _running = true;
      _cancelled = false;
      _results.clear();
    });
    try {
      await runApduScript(
        widget.target,
        commands,
        target: _target,
        aid: aid,
        stopOnError: _stopOnError,
        isCancelled: () => _cancelled,
        onResult: (result) {
          if (mounted) setState(() => _results.add(result));
        },
      );
    } catch (e) {
      if (mounted) setState(() => _scriptError = '$e');
    } finally {
      if (changes) widget.target.onCardChanged();
      if (mounted) setState(() => _running = false);
    }
  }

  Future<bool> _confirm(
    List<ApduCommand> commands,
    List<CardEffect> effects,
  ) async {
    final erases = effects.contains(CardEffect.erase);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        final scheme = Theme.of(context).colorScheme;
        return AlertDialog(
          title: Text(
            erases ? 'Erase from the card?' : 'This may change the card',
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  erases
                      ? 'These commands delete profiles. Deleted profiles '
                            'usually cannot be downloaded again.'
                      : 'These commands are not known to only read. A wrong '
                            'one can lock a PIN or leave the card unusable.',
                ),
                const SizedBox(height: 12),
                for (var i = 0; i < commands.length; i++)
                  if (effects[i] != CardEffect.read)
                    Text(
                      'Line ${commands[i].line}: ${commands[i].name}',
                      style: effects[i] == CardEffect.erase
                          ? TextStyle(color: scheme.error)
                          : null,
                    ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: erases
                  ? FilledButton.styleFrom(
                      backgroundColor: scheme.error,
                      foregroundColor: scheme.onError,
                    )
                  : null,
              onPressed: () => Navigator.pop(context, true),
              child: Text(erases ? 'Erase' : 'Send'),
            ),
          ],
        );
      },
    );
    return confirmed ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return StyledHeaderScaffold(
      title: 'APDU console',
      subtitle: widget.target.reader.name,
      actions: [
        PopupMenuButton<_Preset>(
          icon: const Icon(Icons.playlist_add),
          tooltip: 'Insert an example',
          enabled: !_running,
          onSelected: (preset) => setState(() {
            _target = preset.target;
            _script.text = preset.script;
            _scriptError = null;
          }),
          itemBuilder: (_) => [
            for (final preset in _presets)
              if (preset.target != ApduTarget.basic || _hasBasicChannel)
                PopupMenuItem(value: preset, child: Text(preset.label)),
          ],
        ),
        PopupMenuButton<String>(
          icon: const Icon(Icons.history),
          tooltip: 'Recent scripts',
          enabled: !_running && _history.isNotEmpty,
          onSelected: (script) => setState(() => _script.text = script),
          itemBuilder: (_) => [
            for (final script in _history)
              PopupMenuItem(
                value: script,
                child: Text(
                  script,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.mono(const TextStyle(fontSize: 12)),
                ),
              ),
          ],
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
          Wrap(
            spacing: 8,
            children: [
              for (final (value, label) in [
                (ApduTarget.isdr, 'ISD-R'),
                (ApduTarget.customAid, 'Other AID'),
                if (_hasBasicChannel) (ApduTarget.basic, 'Basic channel'),
              ])
                ChoiceChip(
                  label: Text(label),
                  selected: _target == value,
                  onSelected: _running
                      ? null
                      : (_) => setState(() => _target = value),
                ),
            ],
          ),
          if (_target == ApduTarget.customAid) ...[
            const SizedBox(height: 12),
            TextField(
              controller: _aid,
              enabled: !_running,
              autocorrect: false,
              style: AppTheme.mono(const TextStyle(fontSize: 13)),
              decoration: InputDecoration(
                labelText: 'AID to select',
                border: const OutlineInputBorder(),
                errorText: _aidError,
              ),
            ),
          ],
          const SizedBox(height: 12),
          TextField(
            controller: _script,
            enabled: !_running,
            minLines: 4,
            maxLines: 12,
            autocorrect: false,
            enableSuggestions: false,
            style: AppTheme.mono(const TextStyle(fontSize: 13, height: 1.4)),
            decoration: InputDecoration(
              labelText: 'Commands, one per line',
              alignLabelWithHint: true,
              helperText: _target == ApduTarget.isdr
                  ? 'An APDU, or an ES10 request such as BF2000. # starts a '
                        'comment.'
                  : 'The channel is set in CLA for you. # starts a comment.',
              helperMaxLines: 2,
              errorText: _scriptError,
              errorMaxLines: 6,
              border: const OutlineInputBorder(),
            ),
          ),
          Row(
            children: [
              Expanded(
                child: CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text('Stop at the first error'),
                  value: _stopOnError,
                  onChanged: _running
                      ? null
                      : (value) => setState(() => _stopOnError = value!),
                ),
              ),
              if (_running)
                OutlinedButton.icon(
                  icon: const Icon(Icons.stop),
                  label: const Text('Stop'),
                  onPressed: () => setState(() => _cancelled = true),
                )
              else
                FilledButton.icon(
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Send'),
                  onPressed: _run,
                ),
            ],
          ),
          if (_running) const LinearProgressIndicator(),
          if (_results.isNotEmpty) ...[
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Responses',
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.copy, size: 18),
                  tooltip: 'Copy all responses',
                  onPressed: () => copyWithNotice(
                    context,
                    _results.map((r) => r.toText()).join('\n\n'),
                    'Copied, including any identifiers',
                  ),
                ),
              ],
            ),
            for (final result in _results) _buildResult(result),
          ],
        ],
      ),
    );
  }

  Widget _buildResult(ApduResult result) {
    final scheme = Theme.of(context).colorScheme;
    final sw = result.sw;
    final status = result.error != null
        ? '${result.error}'
        : sw == null
        ? 'No status word'
        : '${hexStatusWord(sw)}  ${describeStatusWord(sw)}';
    return Card(
      margin: const EdgeInsets.only(top: 8),
      child: ExpansionTile(
        key: ObjectKey(result),
        shape: const Border(),
        initiallyExpanded: _results.length == 1 && result.data.isNotEmpty,
        title: Text(result.command.name),
        subtitle: Text(
          '$status  ${result.elapsed.inMilliseconds} ms',
          style: TextStyle(color: result.ok ? null : scheme.error),
        ),
        childrenPadding: const EdgeInsetsDirectional.fromSTEB(16, 0, 8, 12),
        expandedCrossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SelectableText(
            result.command.header +
                (result.command.data == null
                    ? ''
                    : ' ${HexUtils.bytesToHex(result.command.data!).toUpperCase()}'),
            style: AppTheme.mono(
              TextStyle(fontSize: 12, color: scheme.onSurfaceVariant),
            ),
          ),
          const SizedBox(height: 8),
          DecodedMessageView(data: result.data, isResponse: true),
        ],
      ),
    );
  }
}
