import 'dart:convert';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:flutter_fractals/core/models/deep_point.dart';
import 'package:flutter_test/flutter_test.dart';

import 'deep_zoom_oracle.dart';

const _bits = 256;
const _size = 128;
const _iterations = 1500;

void main() {
  test('128px deep views agree with direct BigInt iteration', () {
    final clock = Stopwatch()..start();
    final mandelbrot = DeepPoint.parse('0', '1', bits: _bits);
    final juliaC = DeepPoint.parse('-0.8', '0.156', bits: _bits);
    final juliaCenter = juliaBoundary(_bits);
    final paletteBytes = Uint8List.fromList([
      for (var i = 0; i < 256; i++) ...[i, (i * 3) % 256, 255 - i, 255],
    ]);
    for (final (center, zoom, formula, constant, palette) in [
      (
        mandelbrot,
        1e20,
        DeepOracleFormula.mandelbrot,
        null,
        const DeepOraclePalette.scheme0(),
      ),
      (
        mandelbrot,
        1e29,
        DeepOracleFormula.mandelbrot,
        null,
        const DeepOraclePalette.scheme0(),
      ),
      (
        juliaCenter,
        1e20,
        DeepOracleFormula.julia,
        juliaC,
        DeepOraclePalette.texture(paletteBytes),
      ),
    ]) {
      final rgba = renderDeepOracle(
        center: center,
        zoom: zoom,
        size: _size,
        iterations: _iterations,
        formula: formula,
        juliaC: constant,
        palette: palette,
      );
      final oracle = DeepOracle(
        center: center,
        zoom: zoom,
        size: _size,
        iterations: _iterations,
        formula: formula,
        juliaC: constant,
      );
      final random = math.Random(546);
      final pixels = <int>{};
      while (pixels.length < 48) {
        pixels.add(random.nextInt(_size * _size));
      }
      for (final pixel in pixels) {
        final x = pixel % _size, y = pixel ~/ _size;
        final point = center
            .translate(
              (x + 0.5 - _size / 2) / _size / zoom,
              (y + 0.5 - _size / 2) / _size / zoom,
            )
            .withBits(_bits);
        final expected = _directEscape(
          constant ?? point,
          constant == null ? null : point,
          _iterations,
        );
        expect(
          oracle.escapeAt(x, y)?.iteration,
          expected,
          reason: '${formula.name} at $zoom, pixel ($x, $y)',
        );
      }
      expect(rgba, hasLength(_size * _size * 4));
      final columns = _countColumns(rgba);
      expect(columns, greaterThanOrEqualTo(32));
      // Keep a compact numerical receipt with the test run.
      // ignore: avoid_print
      print(
        '${formula.name} at $zoom: 48 exact escape checks, $columns distinct columns',
      );
    }
    clock.stop();
    // ignore: avoid_print
    print('Deep zoom oracle: ${clock.elapsedMilliseconds} ms');
    expect(clock.elapsed, lessThan(const Duration(seconds: 60)));
  }, timeout: const Timeout(Duration(seconds: 60)));

  for (final entry in juliaBoundaries.entries) {
    test(
      '${entry.key} periodic orbit agrees with direct 448-bit iteration',
      () {
        final fixture = entry.value;
        final center = fixture.center;
        final c = DeepPoint.fromDouble(fixture.real, fixture.imaginary, 448);
        for (final zoom in juliaPresetZooms) {
          expect(
            center.bits,
            greaterThanOrEqualTo(DeepPoint.bitsForZoom(zoom)),
          );
          for (final (x, y) in [
            (0, 0),
            (127, 5),
            (63, 64),
            (64, 63),
            (39, 98),
          ]) {
            final point = center
                .withBits(448)
                .translate((x - 63.5) / 128 / zoom, (y - 63.5) / 128 / zoom);
            expect(
              fixture.pixel(x, y, zoom).escape,
              _directEscape(c, point, fixture.iterations(zoom)),
              reason: '$zoom ($x,$y)',
            );
          }
        }
      },
    );
  }

  for (final entry in multibrotBoundaries.entries) {
    test('${entry.key} analytic fixed point vs 448-bit direct iteration', () {
      final fixture = entry.value;
      final center = DeepPoint.parse(fixture.x, fixture.y, bits: 448);
      for (final zoom in familyZooms) {
        expect(
          fixture.center.bits,
          greaterThanOrEqualTo(DeepPoint.bitsForZoom(zoom)),
        );
        for (final (x, y) in [
          (0, 0), (127, 5), (63, 64), (64, 63), (39, 98),
          // Near-critical returns: losing z^p here changes the escape count.
          if (fixture.degree == 19 && zoom == 1e20) (8, 65),
          if (fixture.degree == 20 && zoom == 1e30) (7, 18),
        ]) {
          final point = center.translate(
            (x - 63.5) / 128 / zoom,
            (y - 63.5) / 128 / zoom,
          );
          expect(
            fixture.pixel(x, y, zoom, 240).escape,
            _directEscape(point, null, 240, power: fixture.degree),
            reason: '$zoom ($x,$y)',
          );
        }
      }
    });
  }

  for (final fixture in [...familyBoundaries, buffaloFold]) {
    test('${fixture.id} boundary and controls agree on a 448-bit grid', () {
      const fine = 448;
      for (final zoom in familyZooms) {
        final iterations = fixture.iterations(zoom);
        final c = fixture.constant(fine);
        for (final center in [
          fixture.center(fine),
          DeepPoint.parse('0', '0', bits: fine),
          DeepPoint.parse('3', '0', bits: fine),
        ]) {
          final oracle = DeepOracle(
            center: center.withBits(320),
            zoom: zoom,
            size: _size,
            iterations: iterations,
            formula: fixture.formula,
            juliaC: c?.withBits(320),
            phoenixP: fixture.memory,
          );
          for (final (x, y) in [
            (0, 0),
            (127, 5),
            (63, 64),
            (64, 63),
            (39, 98),
          ]) {
            final point = center.translate(
              (x - 63.5) / _size / zoom,
              (y - 63.5) / _size / zoom,
            );
            final expected = _directEscape(
              c ?? point,
              c == null ? null : point,
              iterations,
              formula: fixture.formula,
              phoenixP: fixture.memory,
            );
            expect(
              oracle.escapeAt(x, y)?.iteration,
              expected,
              reason: '${fixture.id} $center $zoom ($x,$y)',
            );
          }
        }
      }
    });
  }

  for (final zoom in scaledZooms) {
    test('scaled boundary and control samples at $zoom on a finer grid', () {
      const bits = 320, fine = bits + 128;
      expect(bits, greaterThanOrEqualTo(DeepPoint.bitsForZoom(zoom)));
      for (final (formula, center) in [
        (DeepOracleFormula.mandelbrot, DeepPoint.parse('0', '1', bits: bits)),
        (DeepOracleFormula.burningShip, shipBoundary(bits)),
        (DeepOracleFormula.julia, juliaBoundary(bits)),
        (DeepOracleFormula.mandelbrot, DeepPoint.parse('0', '0', bits: bits)),
        (DeepOracleFormula.mandelbrot, DeepPoint.parse('2', '0', bits: bits)),
      ]) {
        final julia = formula == DeepOracleFormula.julia;
        final iterations = julia ? juliaBoundaryIterations(zoom) : 512;
        final c = julia ? DeepPoint.parse('-0.8', '0.156', bits: fine) : null;
        final oracle = DeepOracle(
          center: center,
          zoom: zoom,
          size: _size,
          iterations: iterations,
          formula: formula,
          juliaC: c?.withBits(bits),
        );
        for (final (x, y) in [(0, 0), (127, 5), (63, 64), (64, 63), (39, 98)]) {
          final point = center
              .withBits(fine)
              .translate((x - 63.5) / _size / zoom, (y - 63.5) / _size / zoom);
          final direct = _directEscape(
            c ?? point,
            julia ? point : null,
            iterations,
            formula: formula,
          );
          expect(
            oracle.escapeAt(x, y)?.iteration,
            direct,
            reason: '${formula.name} $zoom ($x,$y)',
          );
        }
      }
    });
  }

  for (final formula in [
    DeepOracleFormula.burningShip,
    DeepOracleFormula.buffalo,
    DeepOracleFormula.celtic,
  ]) {
    test('${formula.name} folds agree with direct BigInt iteration', () {
      // Binary-exact offsets on both sides of the centre exercise changes
      // of sign in the folded terms and include escaping pixels.
      final center = DeepPoint.parse('-0.75', '0.5', bits: _bits);
      const zoom = 2.0, size = 4, iterations = 12;
      final oracle = DeepOracle(
        center: center,
        zoom: zoom,
        size: size,
        iterations: iterations,
        formula: formula,
      );
      for (var y = 0; y < size; y++) {
        for (var x = 0; x < size; x++) {
          final point = center.translate((x - 1.5) / 8, (y - 1.5) / 8);
          expect(
            oracle.escapeAt(x, y)?.iteration,
            _directEscape(point, null, iterations, formula: formula),
            reason: '${formula.name} pixel ($x, $y)',
          );
        }
      }
    });
  }

  test(
    'Julia continues on the critical orbit when its centre reference ends',
    () {
      final c = DeepPoint.parse('0', '0', bits: _bits);
      final center = DeepPoint.parse('3', '0', bits: _bits);
      // Centre orbit is 3, 9 and stops. The middle-left pixel starts at
      // 1.75 + 0i and escapes on step two, after the centre orbit runs out.
      final oracle = DeepOracle(
        center: center,
        zoom: 4 / 15,
        size: 3,
        iterations: 5,
        formula: DeepOracleFormula.julia,
        juliaC: c,
      );
      expect(oracle.escapeAt(0, 1)?.iteration, 2);
      expect(oracle.escapeAt(2, 1)?.iteration, 1);
    },
  );

  test(
    'palette sampling follows the shader mapping and interior stays black',
    () {
      final c = DeepPoint.parse('0', '0', bits: _bits);
      final palette = DeepOraclePalette.texture(
        Uint8List.fromList([
          // At step one, z=8² -> t=(4-log2(log2(4096)))/64 < 1/4.
          128, 0, 255, 255, 0, 255, 0, 255, 255, 0, 0, 255, 0, 0, 255, 255,
        ]),
      );
      Uint8List render(String x) => renderDeepOracle(
        center: DeepPoint.parse(x, '0', bits: _bits),
        zoom: 1e20,
        size: 1,
        iterations: 5,
        formula: DeepOracleFormula.julia,
        juliaC: c,
        palette: palette,
      );
      expect(render('8'), [188, 0, 255, 255]);
      expect(render('0'), [0, 0, 0, 255]);
    },
  );
}

int? _directEscape(
  DeepPoint c,
  DeepPoint? z0,
  int iterations, {
  DeepOracleFormula formula = DeepOracleFormula.mandelbrot,
  double phoenixP = 0,
  int? power,
}) {
  final grid = BigInt.two.pow(c.bits);
  final p = DeepPoint.parse('$phoenixP', '0', bits: c.bits).mx;
  var px = BigInt.zero, py = BigInt.zero;
  final degree =
      power ??
      switch (formula) {
        DeepOracleFormula.multibrot3 => 3,
        DeepOracleFormula.multibrot4 => 4,
        DeepOracleFormula.multibrot5 => 5,
        _ => 2,
      };
  final divisor = grid.pow(degree - 1);
  final limit = BigInt.from(16) * grid * grid;
  // Independent flooring via Euclidean remainder, not arithmetic shifts.
  BigInt onGrid(BigInt numerator) =>
      (numerator - numerator % divisor) ~/ divisor;
  var x = z0?.mx ?? BigInt.zero, y = z0?.my ?? BigInt.zero;
  for (var step = 1; step <= iterations; step++) {
    var (re, im) = switch (formula) {
      DeepOracleFormula.tricorn => (x * x - y * y, -BigInt.two * x * y),
      DeepOracleFormula.phoenix => (
        x * x - y * y + p * px,
        BigInt.two * x * y + p * py,
      ),
      DeepOracleFormula.burningShip => (
        x.pow(2) - y.pow(2),
        BigInt.two * x.abs() * y.abs(),
      ),
      DeepOracleFormula.buffalo => (
        (x.pow(2) - y.pow(2)).abs(),
        (BigInt.two * x * y).abs(),
      ),
      DeepOracleFormula.celtic => (
        (x.pow(2) - y.pow(2)).abs(),
        BigInt.two * x * y,
      ),
      _ => (x.pow(2) - y.pow(2), BigInt.two * x * y),
    };
    for (var i = 2; i < degree; i++) {
      (re, im) = (re * x - im * y, re * y + im * x);
    }
    (px, py) = (x, y);
    (x, y) = (onGrid(re) + c.mx, onGrid(im) + c.my);
    if (x.pow(2) + y.pow(2) > limit) return step;
  }
  return null;
}

int _countColumns(Uint8List rgba) {
  final signatures = <String>{};
  final column = Uint8List(_size * 4);
  for (var x = 0; x < _size; x++) {
    for (var y = 0; y < _size; y++) {
      column.setRange(y * 4, y * 4 + 4, rgba, (y * _size + x) * 4);
    }
    signatures.add(base64Encode(column));
  }
  return signatures.length;
}
