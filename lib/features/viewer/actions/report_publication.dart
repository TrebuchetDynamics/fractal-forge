import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

/// Start one independent job after its report is safely on disk. Keep only
/// the messenger and saved file so navigation cannot change a pending report.
void publishReportInBackground({
  required ScaffoldMessengerState messenger,
  required AppLocalizations l10n,
  required String moduleName,
  required File file,
  required Future<String> Function(File) publish,
}) {
  Future<void> submit() async {
    final String url;
    try {
      url = await publish(file);
    } on Exception {
      if (!messenger.mounted) return;
      messenger.showSnackBar(
        SnackBar(
          content: Text('$moduleName\n${l10n.reportPublicationUnconfirmed}'),
          duration: const Duration(seconds: 10),
          persist: false,
          action: SnackBarAction(
            label: l10n.actionRetry,
            // Reuse the exact payload, timestamp and duplicate-check receipt.
            onPressed: () => unawaited(submit()),
          ),
        ),
      );
      return;
    }
    if (!messenger.mounted) return;
    messenger.showSnackBar(
      SnackBar(
        content: Text('$moduleName\n$url', textDirection: TextDirection.ltr),
        duration: const Duration(seconds: 8),
        persist: false,
        action: SnackBarAction(
          label: l10n.actionCopy,
          onPressed: () => Clipboard.setData(ClipboardData(text: url)),
        ),
      ),
    );
  }

  if (messenger.mounted) {
    messenger.showSnackBar(
      SnackBar(
        content: Text('$moduleName\n${l10n.reportPublishing}'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
  unawaited(submit());
}
