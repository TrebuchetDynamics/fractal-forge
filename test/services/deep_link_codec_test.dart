import 'dart:math' as math;

import 'package:flutter_fractals/core/controllers/fractal_controller.dart';
import 'package:flutter_fractals/core/modules/escape_time_perturb_module.dart';
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/models/deep_point.dart';
import 'package:flutter_fractals/core/models/saved_view.dart';
import 'package:flutter_fractals/core/services/diagnostics/app_logger_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_fractals/core/models/fractal_view_state.dart';
import 'package:flutter_fractals/core/services/platform/deep_link_codec.dart'
    as codec;
import 'package:flutter_fractals/core/services/platform/deep_link_service.dart'
    as legacy;
import 'package:vector_math/vector_math_64.dart';

void main() {
  test('a Gyroid Echo Reliquary share link keeps its view and visual state', () {
    // The reported view of issue #1048.
    const link =
        'https://fractal.trebuchetdynamics.com/view'
        '?t=gyroid_echo_reliquary&z=0.9406088&rx=0.07585&ry=-3.546898'
        '&p.colorScheme=1';
    final data = legacy.DeepLinkService.parseIncomingLink(link)!;
    final view = data.toViewState();
    expect(data.type, 'gyroid_echo_reliquary');
    expect(view.zoom, 0.9406088);
    expect(view.pan, Vector2.zero());
    expect(view.rotation, Vector3(0.07585, -3.546898, 0));
    expect(data.toParams()['colorScheme'], 1);

    // Presets and history store the scalar camera separately from link effects.
    final saved = encodeSavedView(view);
    expect(saved, {
      'panX': 0.0,
      'panY': 0.0,
      'zoom': 0.9406088,
      'rotX': 0.07585,
      'rotY': -3.546898,
      'rotZ': 0.0,
    });
    final restored = decodeSavedView(data.type, saved);
    expect(encodeSavedView(restored), saved);

    // Expand the omitted defaults so dropped visual-state fields fail the test.
    Uri rebuild({required bool includeDefaults}) =>
        legacy.DeepLinkService.buildWebUri(
          moduleId: data.type,
          params: data.toParams(),
          view: restored,
          includeDefaults: includeDefaults,
          transparentBackground:
              data.transparentBackground ??
              codec.DeepLinkCodec.defaultTransparentBackground,
          rotationLocked:
              data.rotationLocked ?? codec.DeepLinkCodec.defaultRotationLocked,
          glowEnabled:
              data.glowEnabled ?? codec.DeepLinkCodec.defaultGlowEnabled,
          glowSigma: data.glowSigma ?? codec.DeepLinkCodec.defaultGlowSigma,
          glowIntensity:
              data.glowIntensity ?? codec.DeepLinkCodec.defaultGlowIntensity,
          kaleidoscopeEnabled:
              data.kaleidoscopeEnabled ??
              codec.DeepLinkCodec.defaultKaleidoscopeEnabled,
          kaleidoscopeSectors:
              data.kaleidoscopeSectors ??
              codec.DeepLinkCodec.defaultKaleidoscopeSectors,
          kaleidoscopeMirror:
              data.kaleidoscopeMirror ??
              codec.DeepLinkCodec.defaultKaleidoscopeMirror,
          kaleidoscopeRotation:
              data.kaleidoscopeRotation ??
              codec.DeepLinkCodec.defaultKaleidoscopeRotation,
          kaleidoscopeMirrorMode:
              data.kaleidoscopeMirrorMode ??
              codec.DeepLinkCodec.defaultKaleidoscopeMirrorMode,
        );
    expect(rebuild(includeDefaults: false).toString(), link);
    final again = legacy.DeepLinkService.parseIncomingLink(
      rebuild(includeDefaults: true).toString(),
    )!;
    expect(again.type, data.type);
    expect(again.toParams(), data.toParams());
    expect(encodeSavedView(again.toViewState()), saved);
    expect(again.transparentBackground, isFalse);
    expect(again.rotationLocked, isFalse);
    expect(again.glowEnabled, isFalse);
    expect(again.glowSigma, 1.0);
    expect(again.glowIntensity, 0.35);
    expect(again.kaleidoscopeEnabled, isFalse);
    expect(again.kaleidoscopeSectors, 8);
    expect(again.kaleidoscopeMirror, isTrue);
    expect(again.kaleidoscopeRotation, 0.0);
    expect(again.kaleidoscopeMirrorMode, 0);
  });

  test('full and compact links preserve the exact deep camera', () {
    final anchor = DeepPoint.parse(
      '-1.7490251040983431437590214358213',
      '-0.0000000000000000000001',
      bits: 320,
    );
    final view = FractalViewState(
      deepAnchor: anchor,
      pan: Vector2(1 / (1e60 * 1024), 0),
      zoom: 1e60,
      rotation: Vector3(0.1, 0.2, 0.3),
    );
    final center = anchor.translate(1 / (1e60 * 1024), 0);
    final (x, y) = center.toDouble();
    final (dx, dy) = center.toDecimalStrings();
    for (final (uri, zoomKey) in [
      (
        legacy.DeepLinkService.buildUri(
          moduleId: 'mandelbrot',
          params: {},
          view: view,
        ),
        'zoom',
      ),
      (
        legacy.DeepLinkService.buildWebUri(
          moduleId: 'mandelbrot',
          params: {},
          view: view,
          readable: true,
        ),
        'zoom',
      ),
      (
        legacy.DeepLinkService.buildWebUri(
          moduleId: 'mandelbrot',
          params: {},
          view: view,
        ),
        'z',
      ),
    ]) {
      final query = uri.queryParameters;
      expect(query['dx'], dx);
      expect(query['dy'], dy);
      expect(
        DeepPoint.parse(query['dx']!, query['dy']!, bits: center.bits),
        center,
      );
      expect(double.parse(query[zoomKey]!), 1e15);
      expect(double.parse(query['dz']!), view.zoom);
      // The browser route can turn an escaped plus into a literal '+',
      // which query decoding would interpret as a space on reload.
      expect(query['dz'], isNot(contains('+')));
      expect(double.parse(query['x']!), x);
      expect(double.parse(query['y']!), y);
      final restored = legacy.DeepLinkService.parseIncomingLink(
        uri.toString(),
      )!.toViewState();
      expect(restored.centerAsDouble, Vector2(x, y));
      expect(restored.zoom, view.zoom);
      expect(restored.rotation, view.rotation);
      expect(restored.deepAnchor, center);
    }

    final compact = legacy.DeepLinkService.buildWebUri;
    const fullPrecisionZoom = 1.2345678901234568e29;
    final precise = compact(
      moduleId: 'mandelbrot',
      params: {},
      view: view.copyWith(zoom: fullPrecisionZoom),
    );
    expect(double.parse(precise.queryParameters['dz']!), fullPrecisionZoom);
    final ordinary = compact(
      moduleId: 'mandelbrot',
      params: {},
      view: view.copyWith(zoom: 1e15),
    );
    expect(ordinary.queryParameters['dx'], dx);
    expect(ordinary.queryParameters['dz'], isNull);
  });

  test(
    'restoring a saved centre does not move to the other double at a tie',
    () {
      // At 1e-22 the double spacing is 2^-126. Put each coordinate on a
      // binary64 midpoint where the unconstrained decimal rounds the wrong way.
      final halfUlp = math.pow(2.0, -127).toDouble();
      final anchor = DeepPoint.fromDouble(1e-22, -1e-22, 200);
      final view = FractalViewState(
        deepAnchor: anchor,
        pan: Vector2(7 * halfUlp, -9 * halfUlp),
        zoom: 1e29,
        rotation: Vector3.zero(),
      );
      final center = view.effectiveCenter(0);
      final (x, y) = center.toDouble();
      final uri = legacy.DeepLinkService.buildWebUri(
        moduleId: 'mandelbrot',
        params: {},
        view: view,
      );
      final query = uri.queryParameters;
      expect(DeepPoint.parse(query['dx']!, query['dy']!, bits: 200), center);
      final restored = legacy.DeepLinkService.parseIncomingLink(
        uri.toString(),
      )!.toViewState();
      expect(restored.centerAsDouble, Vector2(x, y));
      expect(restored.deepAnchor, center);
    },
  );

  test('a one-ulp YinFinite edit survives compact deep link reopen', () {
    const seed = 0.25223500000000004;
    final uri = legacy.DeepLinkService.buildWebUri(
      moduleId: 'yinfinite_julia',
      params: const {'juliaCReal': seed, 'juliaCImag': 0.00016983600000000003},
      view: FractalViewState(deepAnchor: DeepPoint.parse('1', '0', bits: 320),
        pan: Vector2.zero(), zoom: 1e60, rotation: Vector3.zero()),
    );
    final link = legacy.DeepLinkService.parseBrowserUri(uri)!;
    expect(link.toParams()['juliaCReal'], seed);
    expect(link.toParams()['juliaCImag'], 0.00016983600000000003);
  });

  test(
    'compact links restore each eligible formula on its widened grid',
    () async {
      final view = FractalViewState(
        deepAnchor: DeepPoint.parse('-0.75', '0', bits: 320),
        pan: Vector2(1 / (1024 * 1e60), 0),
        zoom: 1e60,
        rotation: Vector3.zero(),
      );
      final registry = ModuleRegistry();
      final controller = FractalController(registry);
      addTearDown(controller.dispose);
      controller.deepZoomBackend.value = true;
      for (final id in [
        ...kPerturbableEscapeTimeIds,
        ...kJuliaVariantSpecs.keys,
      ]) {
        final params = {...registry.byId(id).defaultPreset.params};
        if (params.containsKey('juliaCReal')) {
          params['juliaCReal'] = -0.8765432101234567;
          params['juliaCImag'] = 0.1234567890123456;
        }
        if (id == 'phoenix') {
          params['phoenixCReal'] = 0.2345678901234567;
          params['phoenixCImag'] = -0.1456789012345678;
          params['phoenixP'] = -0.567890123456789;
        }
        final uri = legacy.DeepLinkService.buildWebUri(
          moduleId: id,
          params: params,
          view: view,
        );
        final link = legacy.DeepLinkService.parseBrowserUri(uri)!;
        expect(link.type, id);
        expect(
          await controller.loadState(
            moduleId: link.type,
            params: link.toParams(),
            view: link.toViewState(),
          ),
          isTrue,
        );
        expect(
          controller.view.effectiveCenter(0),
          view.effectiveCenter(0),
          reason: id,
        );
        expect(controller.view.zoom, 1e60, reason: id);
        for (final key in [
          'power',
          'juliaCReal',
          'juliaCImag',
          'phoenixCReal',
          'phoenixCImag',
          'phoenixP',
        ]) {
          if (params.containsKey(key))
            expect(controller.params[key], params[key], reason: '$id $key');
        }
        expect(link.toViewState().deepAnchor, view.effectiveCenter(0));
        expect(link.toViewState().zoom, 1e60);
      }
    },
  );

  test('sharing a clamped Multibrot view preserves noninteger powers', () {
    final view = FractalViewState(
      pan: Vector2.zero(),
      zoom: 1e12,
      rotation: Vector3.zero(),
    );
    for (final power in [
      5.999999999999999,
      6.000000000000001,
      7.000000000000001,
    ]) {
      final params = {'power': power};
      for (final uri in [
        legacy.DeepLinkService.buildUri(
          moduleId: 'multibrot6',
          params: params,
          view: view,
        ),
        legacy.DeepLinkService.buildWebUri(
          moduleId: 'multibrot6',
          params: params,
          view: view,
        ),
      ]) {
        final link = legacy.DeepLinkService.parseIncomingLink(uri.toString())!;
        expect(link.toParams()['power'], power, reason: '$uri');
      }
    }
  });

  test('new deep payloads require a valid grid and eligible camera', () {
    const base = 'fractalforge://view?type=mandelbrot&zoom=1e15&dz=1e60'
        '&db=320&dx=-75e-2&dy=0e0';
    final parse = legacy.DeepLinkService.parseIncomingLink;
    expect(parse(base)!.toViewState().zoom, 1e60);
    for (final malformed in [
      base.replaceFirst('320', '64'),
      base.replaceFirst('320', '16385'),
      base.replaceFirst('320', 'bad'),
      base.replaceFirst('-75e-2', '4e0'),
      base.replaceFirst('-75e-2', 'NaN'),
      base.replaceFirst('&dy=0e0', ''),
      base.replaceFirst('1e60', '1e61'),
      base.replaceFirst('1e60', 'NaN'),
      base.replaceFirst('1e60', 'broken'),
      base.replaceFirst('mandelbrot', 'celtic_power4'),
      base.replaceFirst('mandelbrot', 'tricorn&power=3'),
      base.replaceFirst('mandelbrot', 'multibrot5&power=4'),
      base.replaceFirst('mandelbrot', 'multibrot4&power=bad'),
      base.replaceFirst('mandelbrot', 'multibrot6&power=7.05'),
      base.replaceFirst('mandelbrot', 'multibrot6&power=20.000000000000004'),
      base.replaceFirst('mandelbrot', 'burning_ship&power=3'),
      '$base&dx=0e0',
    ]) {
      expect(parse(malformed), isNull, reason: malformed);
    }
  });

  test('inbound extended zoom requires both valid deep coordinates', () {
    const base = 'fractalforge://view?type=mandelbrot&zoom=1e20&x=0.5&y=0.25';
    final parse = legacy.DeepLinkService.parseIncomingLink;
    for (final extras in ['', '&dz=1e29']) {
      final restored = parse('$base$extras')!.toViewState();
      expect(restored.zoom, 1e15);
      expect(restored.pan, Vector2(0.5, 0.25));
    }
    for (final extras in [
      '&dx=broken&dy=1e-22',
      '&dx=-175e-2',
      '&dx=1e400&dy=1e-22',
    ]) {
      final before = AppLogger.instance.length;
      final restored = parse('$base&dz=1e29$extras')!.toViewState();
      expect(restored.zoom, 1e15);
      expect(restored.pan, Vector2(0.5, 0.25));
      expect(restored.deepAnchor, isNull);
      expect(
        AppLogger.instance.entries
            .skip(before)
            .where((e) => e.level == LogLevel.warn)
            .map((e) => e.message),
        ['Ignored invalid saved deep centre; using legacy view'],
      );
    }
    const valid = '$base&dx=-175e-2&dy=1e-22';
    expect(parse('$valid&dz=1e30')!.toViewState().zoom, 1e30);
    expect(parse('$valid&dz=1e31')!.toViewState().zoom, 1e15);
    expect(parse('$valid&dz=NaN')!.toViewState().zoom, 1e15);
    expect(
      parse('$valid&dz=1e30')!.toViewState().centerAsDouble,
      Vector2(-1.75, 1e-22),
    );
    expect(parse(('$valid&padding=').padRight(4097, 'a')), isNull);
  });

  test('stateless codec and legacy facade preserve the same link contract', () {
    // The old import must expose the very same DTO, not a wrapper or copy.
    expect(legacy.DeepLinkData, codec.DeepLinkData);
    for (final row in [
      (
        link: 'fractalforge://view?type=julia&zoom=1e-9'
            '&x=-0.743643887037151&juliaX=-0.7&iterations=120.5',
        expected: codec.DeepLinkData(
          type: 'julia',
          zoom: 1e-9,
          x: -0.743643887037151,
          juliaX: -0.7,
          iterations: 121,
        ),
        browserOnly: false,
      ),
      (
        link: 'https://fractalforge.app/view/?t=julia&z=7'
            '&param.custom=0.125&param.enabled=true&param.label=%22blue%22',
        expected: codec.DeepLinkData(
          type: 'julia',
          zoom: 7,
          extraParams: {'custom': 0.125, 'enabled': true, 'label': 'blue'},
        ),
        browserOnly: false,
      ),
      (
        link: 'http://localhost:8880/?type=julia&zoom=7',
        expected: codec.DeepLinkData(type: 'julia', zoom: 7),
        browserOnly: true,
      ),
      (
        link: 'fractalforge:view?type=julia&zoom=NaN&iterations=99999&p=!',
        expected: codec.DeepLinkData(type: 'julia', iterations: 10000),
        browserOnly: false,
      ),
      (
        link: 'fractalforge://view?type=julia&zoom=5&zoom=abc',
        expected: null,
        browserOnly: false,
      ),
      (
        link: 'fractalforge://view?type=julia&t=julia',
        expected: null,
        browserOnly: false,
      ),
      (
        link: 'fractalforge://view?type=%',
        expected: null,
        browserOnly: false,
      ),
    ]) {
      final uri = Uri.parse(row.link);
      for (final parse in [
        codec.DeepLinkCodec.parseIncomingLink,
        legacy.DeepLinkService.parseIncomingLink,
      ]) {
        _expectData(parse(row.link), row.browserOnly ? null : row.expected);
        expect(parse(row.link, validFractalTypes: ['mandelbrot']), isNull);
        expect(parse(42), isNull);
      }
      for (final parse in [
        codec.DeepLinkCodec.parseUri,
        legacy.DeepLinkService.parseUri,
      ]) {
        _expectData(parse(uri), row.browserOnly ? null : row.expected);
        expect(parse(uri, validFractalTypes: ['mandelbrot']), isNull);
      }
      for (final parse in [
        codec.DeepLinkCodec.parseBrowserUri,
        legacy.DeepLinkService.parseBrowserUri,
      ]) {
        _expectData(parse(uri), row.expected);
      }
    }

    final view = FractalViewState(
      pan: Vector2(-0.743643887037151, 0.13182590420533),
      zoom: 1e9,
      rotation: Vector3.zero(),
    );
    const camera = 'zoom=1000000000&x=-0.743643887037151&y=0.13182590420533';
    const compactCamera = 'z=1e9&x=-0.743643887037151&y=0.13182590420533';
    const params = <String, Object>{
      'custom': 0.125,
      'enabled': true,
      'label': 'blue'
    };
    // Literal JSON {"custom":0.125,"enabled":true,"label":"blue"}, base64url.
    const payload =
        'eyJjdXN0b20iOjAuMTI1LCJlbmFibGVkIjp0cnVlLCJsYWJlbCI6ImJsdWUifQ';
    for (final build in [
      codec.DeepLinkCodec.buildUri,
      legacy.DeepLinkService.buildUri,
    ]) {
      expect(
        build(moduleId: 'julia', params: params, view: view).toString(),
        'fractalforge://view?type=julia&$camera&p=$payload',
      );
    }
    for (final build in [
      codec.DeepLinkCodec.buildWebUri,
      legacy.DeepLinkService.buildWebUri,
    ]) {
      expect(
        build(moduleId: 'julia', params: params, view: view).toString(),
        'https://fractal.trebuchetdynamics.com/view?t=julia&$compactCamera'
        '&p.custom=0.125&p.enabled=true&p.label=%22blue%22',
      );
      expect(
        build(moduleId: 'julia', params: params, view: view, readable: true)
            .toString(),
        'https://fractal.trebuchetdynamics.com/view?type=julia&$camera'
        '&param.custom=0.125&param.enabled=true&param.label=%22blue%22',
      );
      final restored = codec.DeepLinkCodec.parseUri(
        build(
          moduleId: 'julia',
          params: params,
          view: FractalViewState.initial(),
          includeDefaults: true,
        ),
      )!;
      expect(restored.toParams(), params);
      expect(restored.toViewState().zoom, 1);
      expect(restored.transparentBackground, isFalse);
      expect(restored.kaleidoscopeMirror, isTrue);
    }
  });
}

void _expectData(codec.DeepLinkData? actual, codec.DeepLinkData? expected) {
  if (expected == null) {
    expect(actual, isNull);
    return;
  }
  expect(actual, isA<legacy.DeepLinkData>());
  expect(actual.toString(), expected.toString());
  expect(actual!.toParams(), expected.toParams());
  expect(actual.toViewState().zoom, expected.toViewState().zoom);
  expect(actual.toViewState().pan, expected.toViewState().pan);
  expect(actual.toViewState().rotation, expected.toViewState().rotation);
}
