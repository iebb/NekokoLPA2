import 'package:flutter/material.dart';

import '../pages/app_logs_page.dart';
import '../widgets/styled_header_scaffold.dart';
import 'apdu_console_page.dart';
import 'card_report_page.dart';
import 'dev_tools_target.dart';
import 'protocol_trace_page.dart';
import 'tlv_decoder_page.dart';

/// The developer tools, reached from Settings and from the eUICC menu.
///
/// Their text is English only, like the other developer items, so translators
/// are not asked for terms that only appear in the specifications.
class DevToolsPage extends StatelessWidget {
  const DevToolsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final target = DevToolsTarget.current;
    void open(Widget page) =>
        Navigator.push(context, MaterialPageRoute<void>(builder: (_) => page));
    return StyledHeaderScaffold(
      title: 'Developer tools',
      subtitle: target?.reader.name ?? 'No reader selected',
      body: ListView(
        padding: EdgeInsets.fromLTRB(
          8,
          8,
          8,
          16 + MediaQuery.paddingOf(context).bottom,
        ),
        children: [
          if (target == null)
            const ListTile(
              leading: Icon(Icons.info_outline),
              title: Text(
                'Select a reader on the main screen to use the card tools. '
                'They are also unavailable during Wi-Fi calling.',
              ),
            ),
          ListTile(
            enabled: target != null,
            leading: const Icon(Icons.fact_check_outlined),
            title: const Text('Card report'),
            subtitle: const Text(
              'Capabilities, policy rules, addresses, profiles and speed',
            ),
            onTap: target == null
                ? null
                : () => open(CardReportPage(target: target)),
          ),
          ListTile(
            enabled: target != null,
            leading: const Icon(Icons.terminal),
            title: const Text('APDU console'),
            subtitle: const Text('Send commands and ES10 requests to the card'),
            onTap: target == null
                ? null
                : () => open(ApduConsolePage(target: target)),
          ),
          ListTile(
            leading: const Icon(Icons.swap_vert),
            title: const Text('Protocol trace'),
            subtitle: const Text('Messages to the card and to the SM-DP+'),
            onTap: () => open(const ProtocolTracePage()),
          ),
          ListTile(
            leading: const Icon(Icons.account_tree_outlined),
            title: const Text('TLV decoder'),
            subtitle: const Text('Read pasted hex or Base64'),
            onTap: () => open(const TlvDecoderPage()),
          ),
          ListTile(
            leading: const Icon(Icons.receipt_long),
            title: const Text('App logs'),
            onTap: () => open(const AppLogsPage()),
          ),
        ],
      ),
    );
  }
}
