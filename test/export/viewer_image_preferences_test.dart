import 'dart:convert';

import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  const jpeg = ExportOptions(
    format: ExportFormat.jpg,
    resolution: ExportResolution.custom,
    customWidth: 900,
    customHeight: 600,
    quality: 85,
    embedMetadata: false,
    addWatermark: true,
    watermarkText: '@FractalForge',
  );
  test(
    'first run, separate link switch and only reusable fields survive restart',
    () async {
      SharedPreferences.setMockInitialValues({});
      final settings = await RendererSettingsService.create();
      expect(settings.imageOptions, const ExportOptions());
      expect(settings.includeInteractiveLink, isTrue);
      await settings.setIncludeInteractiveLink(false);
      await settings.rememberImageOptions(
        jpeg.copyWith(
          quoteText: 'private',
          quoteSize: QuoteSize.large,
          metadata: ExportMetadata(
            createdAt: DateTime.now(),
            fractalType: 'mandelbrot',
            parameters: {'secret': 42},
          ),
        ),
      );
      expect(settings.imageOptions, jpeg);
      final restarted = await RendererSettingsService.create();
      expect(restarted.imageOptions, jpeg);
      expect(restarted.includeInteractiveLink, isFalse);
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString('viewer_image_options')!;
      expect(raw, isNot(contains('private')));
      expect(raw, isNot(contains('secret')));
      for (final change in [
        {'width': 0},
        {'height': -1},
        {'width': 1000000},
        {'format': 'webp'},
        {'quality': 101},
        {'transparent': true},
        {'resolution': 'bad'},
      ]) {
        await prefs.setString(
          'viewer_image_options',
          jsonEncode({...jsonDecode(raw) as Map, ...change}),
        );
        expect(
          (await RendererSettingsService.create()).imageOptions,
          const ExportOptions(),
          reason: '$change',
        );
      }
    },
  );
  test('invalid data falls back safely; transparent PNG round trips', () async {
    for (final corrupt in [false, 'broken', '{}']) {
      SharedPreferences.setMockInitialValues({'viewer_image_options': corrupt});
      final settings = await RendererSettingsService.create();
      expect(settings.imageOptions, const ExportOptions());
      expect(
        await settings.rememberImageOptions(jpeg.copyWith(quality: 1)),
        isFalse,
      );
      const png = ExportOptions(transparentBackground: true);
      await settings.rememberImageOptions(png);
      expect((await RendererSettingsService.create()).imageOptions, png);
    }
  });
}
