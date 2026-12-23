import 'dart:async';
import 'package:flutter_fractals/core/models/export_options.dart';

import 'package:image/image.dart' as img;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/features/export/export_options_sheet.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

final fullLink = Uri.parse(
  'https://example.test/view?type=mandelbrot&defaults=true&state=${List.filled(150, 'aBc012_-').join()}#palette=0&zoom=1',
);

Future<void> pumpLink(
  WidgetTester tester, {
  String locale = 'en',
  double scale = 1,
  Uint8List? preview,
  bool insets = false,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      locale: Locale(locale),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(scale),
          viewPadding: EdgeInsets.only(bottom: insets ? 32 : 0),
          systemGestureInsets: EdgeInsets.only(bottom: insets ? 48 : 0),
          viewInsets: EdgeInsets.only(
            bottom: insets &&
                    MediaQuery.sizeOf(context).width >
                        MediaQuery.sizeOf(context).height
                ? 80
                : 0,
          ),
        ),
        child: child!,
      ),
      home: Scaffold(
        body: Builder(
          builder: (context) => TextButton(
            onPressed: () => showModalBottomSheet<void>(
              context: context,
              isScrollControlled: true,
              builder: (_) => ExportOptionsSheet(
                uri: fullLink,
                fractalName: 'Mandelbrot',
                initialOptions: const ExportOptions(),
                fractalType: 'mandelbrot',
                capturePreview: preview == null ? null : () async => preview,
              ),
            ),
            child: const Text('Open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('Open'));
  await tester.pumpAndSettle();
}

void main() {
  final png = Uint8List.fromList(img.encodePng(img.Image(width: 4, height: 3)));
  for (final locale in ['en', 'es']) {
    for (final size in [
      const Size(320, 568),
      const Size(360, 640),
      const Size(390, 720),
      const Size(640, 360),
    ]) {
      for (final scale in [1.0, 2.0, 3.0]) {
        for (final preview in [null, png]) {
          testWidgets(
            '$locale $size ${scale}x preview=${preview != null}: reachable Share actions',
            (tester) async {
              await tester.binding.setSurfaceSize(size);
              addTearDown(() => tester.binding.setSurfaceSize(null));
              await pumpLink(
                tester,
                locale: locale,
                scale: scale,
                preview: preview,
                insets: true,
              );
              final l10n = AppLocalizations.of(
                tester.element(find.byType(ExportOptionsSheet)),
              )!;
              expect(find.text(fullLink.toString()), findsNothing);
              if (preview == null) {
                expect(find.byType(Image), findsNothing);
                expect(
                  find.text(l10n.shareViewLinkPreviewUnavailable),
                  findsOneWidget,
                );
              } else {
                expect(
                  (tester.widget<Image>(find.byType(Image)).image
                          as MemoryImage)
                      .bytes,
                  same(preview),
                );
                expect(
                  find.text(l10n.shareViewLinkPreviewUnavailable),
                  findsNothing,
                );
              }
              final copy = find.widgetWithText(
                OutlinedButton,
                l10n.shareViewLinkCopy,
              );
              final share = find.widgetWithText(
                OutlinedButton,
                l10n.actionShare,
              );
              expect(tester.getSize(share).height, greaterThanOrEqualTo(48));
              expect(tester.getSize(copy).height, greaterThanOrEqualTo(48));
              for (final action in [copy, share]) {
                await tester.ensureVisible(action);
                await tester.pumpAndSettle();
                expect(action.hitTestable(), findsOneWidget);
                expect(
                  tester.getRect(action).bottom,
                  lessThanOrEqualTo(
                    size.height - (size.width > size.height ? 80 : 48),
                  ),
                );
              }
              expect(tester.takeException(), isNull);
            },
          );
        }
      }
    }
  }

  for (final locale in ['en', 'es']) {
    testWidgets(
      '$locale: clipboard failures remain visible and do not dismiss the sheet',
      (tester) async {
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          (call) async {
            if (call.method == 'Clipboard.setData')
              throw PlatformException(code: 'clipboard unavailable');
            return null;
          },
        );
        addTearDown(
          () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
            SystemChannels.platform,
            null,
          ),
        );
        final l10n = lookupAppLocalizations(Locale(locale));
        await pumpLink(tester, locale: locale);
        await tester.ensureVisible(find.text(l10n.shareViewLinkCopy));
        await tester.tap(find.text(l10n.shareViewLinkCopy));
        await tester.pumpAndSettle();
        expect(find.textContaining('clipboard unavailable'), findsNothing);
        final message = l10n.shareViewLinkFailed(
          l10n.shareViewLinkCopy,
          l10n.failureRetry,
        );
        expect(
          find.text(message).hitTestable(),
          findsOneWidget,
          reason: 'Failure feedback must be inside the modal, not behind it.',
        );
        expect(find.byType(ExportOptionsSheet), findsOneWidget);
        expect(tester.takeException(), isNull);
      },
    );
  }

  testWidgets('double Share submits one image, not a separate text share', (
    tester,
  ) async {
    await pumpLink(tester);
    final button = tester.widget<OutlinedButton>(
      find.byKey(const ValueKey('exportShareButton')),
    );
    button.onPressed!();
    button.onPressed!();
    await tester.pumpAndSettle();
    expect(find.text('Open'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  for (final dismiss in [true, false]) {
    testWidgets(
      'Copy retains full URL and never pops another route, dismiss=$dismiss',
      (tester) async {
        final writes = <String>[];
        final pending = Completer<void>();
        tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
          SystemChannels.platform,
          (call) async {
            if (call.method == 'Clipboard.setData') {
              writes.add((call.arguments as Map)['text'] as String);
              await pending.future;
            }
            return null;
          },
        );
        addTearDown(
          () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
            SystemChannels.platform,
            null,
          ),
        );
        await pumpLink(tester);
        expect(find.text('Mandelbrot'), findsOneWidget);
        final copy = tester.widget<OutlinedButton>(
          find.byKey(const ValueKey('viewerShareLinkAction')),
        );
        copy.onPressed!();
        copy.onPressed!();
        if (dismiss) await tester.tap(find.byTooltip('Close'));
        await tester.pump();
        pending.complete();
        await tester.pumpAndSettle();
        expect(writes, [fullLink.toString()]);
        expect(find.text('Open'), findsOneWidget);
        if (!dismiss) expect(find.byType(SnackBar), findsOneWidget);
      },
    );
  }
}
