import 'package:flutter/material.dart';

import '../../l10n/app_localizations.dart';
import '../../services/profile_download_history.dart';
import '../../settings/app_settings.dart';
import '../../theme/app_theme.dart';
import '../../utils/bidi.dart';
import '../common/loading_spinner.dart';

/// Local download history underneath the card-supplied profile details.
class ProfileDownloadSection extends StatelessWidget {
  const ProfileDownloadSection({
    super.key,
    required this.iccid,
    required this.history,
  });

  final String iccid;
  final ProfileDownloadHistory history;

  @override
  Widget build(BuildContext context) {
    final settings = AppSettings();
    return ListenableBuilder(
      listenable: settings,
      builder: (context, child) =>
          settings.fullHideSensitiveData ? const SizedBox.shrink() : child!,
      child: Material(
        type: MaterialType.transparency,
        child: _DownloadList(
          key: ValueKey(iccid),
          iccid: iccid,
          history: history,
        ),
      ),
    );
  }
}

class _DownloadList extends StatefulWidget {
  const _DownloadList({super.key, required this.iccid, required this.history});

  final String iccid;
  final ProfileDownloadHistory history;

  @override
  State<_DownloadList> createState() => _DownloadListState();
}

class _DownloadListState extends State<_DownloadList> {
  late final _downloads = widget.history.forIccid(widget.iccid);
  late final AppLifecycleListener _lifecycle;
  SavedDownload? _revealed;
  Future<DownloadCodes?>? _codes;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onHide: () => _reveal(null));
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  void _reveal(SavedDownload? download) {
    setState(() {
      _revealed = download;
      _codes = download?.readCodes();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return FutureBuilder<List<SavedDownload>>(
      future: _downloads,
      builder: (context, snapshot) {
        if (snapshot.hasError) return Text(l10n.downloadCodesUnavailable);
        final downloads = snapshot.data;
        if (downloads == null || downloads.isEmpty) {
          return const SizedBox.shrink();
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 20),
            Text(
              l10n.profileDownloadHistory,
              style: theme.textTheme.titleSmall,
            ),
            for (final download in downloads) ...[
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(
                  _timestamp(context, download.downloadedAt),
                  style: theme.textTheme.bodyMedium,
                ),
                subtitle: Text(
                  download == _revealed
                      ? l10n.hideDownloadCodes
                      : l10n.showDownloadCodes,
                ),
                trailing: Icon(
                  download == _revealed
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
                onTap: () => _reveal(download == _revealed ? null : download),
              ),
              if (download == _revealed)
                FutureBuilder<DownloadCodes?>(
                  key: ObjectKey(download),
                  future: _codes,
                  builder: _buildCodes,
                ),
            ],
          ],
        );
      },
    );
  }

  String _timestamp(BuildContext context, DateTime date) {
    final material = MaterialLocalizations.of(context);
    final time = material.formatTimeOfDay(
      TimeOfDay.fromDateTime(date),
      alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
    );
    return '${material.formatShortDate(date)} · $time';
  }

  Widget _buildCodes(
    BuildContext context,
    AsyncSnapshot<DownloadCodes?> snapshot,
  ) {
    if (snapshot.connectionState != ConnectionState.done) {
      return const Center(child: LoadingSpinner(size: 20, strokeWidth: 2));
    }
    final l10n = AppLocalizations.of(context)!;
    final codes = snapshot.data;
    if (codes == null) return Text(l10n.downloadCodesUnavailable);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _field(context, l10n.matchingIdLabel, codes.matchingId),
          const SizedBox(height: 12),
          _field(context, l10n.confirmationCodeLabel, codes.confirmationCode),
        ],
      ),
    );
  }

  Widget _field(BuildContext context, String label, String? value) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(label, style: theme.textTheme.labelMedium),
        if (value == null || value.isEmpty)
          Text(AppLocalizations.of(context)!.downloadCodeNotUsed)
        else
          SelectableText(
            value,
            textDirection: TextDirection.ltr,
            textAlign: ambientStartAlign(context),
            style: AppTheme.mono(theme.textTheme.bodyMedium!),
          ),
      ],
    );
  }
}
