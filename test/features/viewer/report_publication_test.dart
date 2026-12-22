import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_fractals/features/viewer/actions/report_publication.dart';
import 'package:flutter_fractals/l10n/app_localizations_en.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('reports can finish in reverse order and retry their own file', (
    tester,
  ) async {
    final key = GlobalKey<ScaffoldMessengerState>();
    await tester.pumpWidget(
      MaterialApp(scaffoldMessengerKey: key, home: const Scaffold()),
    );
    final messenger = key.currentState!;
    final l10n = AppLocalizationsEn();
    final calls = <File>[];
    final jobs = <Completer<String>>[];
    void submit(String name, File file) => publishReportInBackground(
      messenger: messenger,
      l10n: l10n,
      moduleName: name,
      file: file,
      publish: (saved) {
        calls.add(saved);
        jobs.add(Completer<String>());
        return jobs.last.future;
      },
    );

    final first = File('mandelbrot.json');
    final second = File('julia.json');
    submit('Mandelbrot', first);
    submit('Julia', second);
    expect(calls, [first, second]);
    await tester.pumpAndSettle();
    expect(find.text('Mandelbrot\n${l10n.reportPublishing}'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Julia\n${l10n.reportPublishing}'), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    jobs[1].complete('https://example.org/2');
    await tester.pumpAndSettle();
    expect(find.text('Julia\nhttps://example.org/2'), findsOneWidget);
    jobs[0].completeError(const FormatException());
    await tester.pump(const Duration(seconds: 8));
    await tester.pumpAndSettle();
    expect(
      find.text('Mandelbrot\n${l10n.reportPublicationUnconfirmed}'),
      findsOneWidget,
    );
    await tester.tap(find.text(l10n.actionRetry));
    await tester.pumpAndSettle();
    expect(calls, [first, second, first]);

    // Leaving the viewer while a retry finishes must be safe.
    await tester.pumpWidget(const SizedBox.shrink());
    jobs.last.complete('https://example.org/1');
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
