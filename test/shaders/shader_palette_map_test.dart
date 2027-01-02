import 'dart:convert';
import 'dart:io';

// Existing locked test dependency, as in shader_helper_copies_test.dart.
// ignore: depend_on_referenced_packages
import 'package:crypto/crypto.dart' show sha256;
import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_fractals/core/services/rendering/palette/shader_palette.dart';
import 'package:flutter_test/flutter_test.dart';

import 'support/shader_asset_expectations.dart';

// Reviewed against shaders/shared/color.glsl, including all four presets.
// A matching hash generator alone isn't enough (e.g. missing grayscale).
const _reviewed = {
  // canonical palette.
  'a50266420b2d644c8202184189bca29c6d7b5d4496626131522987410083d541':
      ShaderPalette.palette,
  // inline final clamp.
  'c5ab1b8fe5b25f3748143ac83a402147ef048c501a3f0288542c76e06e8afce6':
      ShaderPalette.palette,
  // c_v frequency (Jarratt).
  '003a5daea1766a7bd5e9688fc207838a6c45bd267439bbd4af16eeb9c147c6b2':
      ShaderPalette.palette,
  // c4 frequency.
  '87eea5a1e158b0eaeb36b2d3ad3a9e7bc4b59699cf6978b1f3227dd48896639b':
      ShaderPalette.palette,
  // early returns, c4 frequency.
  '451a57537cf18e66e5dbeb3e1498847d462009d020327fa25826b80c3651e05e':
      ShaderPalette.palette,
  // early returns.
  '778f39b591f72a45304d0d806594d705e393448703fa141cc0ea0d40f0b3dcdd':
      ShaderPalette.palette,
  // rounds the integer scheme, sf local.
  '6088193ebc917cd347cc2f8029beeef7bb1199edc741c2322c54893f6a9e9901':
      ShaderPalette.palette,
  // vectorized phases.
  '106443b78f9d89f87eef7dfefdb711efde91d12db41d2ae29cf6d778ebd8571c':
      ShaderPalette.palette,
  // vectorized phases, else branches.
  '08d4696e2f2abad7711484e05f102c413260b45e9c3bdffca81124e44ac15a31':
      ShaderPalette.palette,
  // short decimal literals.
  '20ad7cf502b2fa5325c6762f1261f81dab6a661f66af97da9f37f266a025d1e9':
      ShaderPalette.palette,
  // TAU constant (6.28318530717959).
  'd4233c38a1e16ef9c86acabd08b23bbb5c9118be22c6077f593389130117b2e6':
      ShaderPalette.palette,
  // Multibrot: floor(s + 0.5*t) preserves integer s for t in [0,1].
  '844ed9a6346a04c66309b838ac53198dc6b74a7320d6d4368913b954b3e0d40a':
      ShaderPalette.palette,
  // same identity in the procedural branch of perturbation.
  '3435f37c22e4ba907fc5b9479480ae9ea7a45dde7eb8d9261fb88001f782e95f':
      ShaderPalette.palette,
  // canonical getPaletteColor.
  'c5ecb89970da8a2c0fc06a4e5284302c94d431d44c38cce4ed06ec5a3afb2f56':
      ShaderPalette.getPaletteColor,
  // inline grayscale and renamed locals.
  'd04a99e99a44163eccad1aace093b02e772d1fec333f3bc2f6b6a109b8c183f1':
      ShaderPalette.getPaletteColor,
};

// Match by body, not helper name (paletteFor and mandelbrotPalette also
// implement the shared cosine function).
Iterable<String> _bodyHashes(String path, String code) sync* {
  final definition = RegExp(r'\bvec3\s+\w+\s*\([^(){};]*\)\s*\{');
  for (final match in definition.allMatches(code)) {
    var depth = 1;
    for (final brace in RegExp(r'[{}]').allMatches(code, match.end)) {
      depth += brace[0] == '{' ? 1 : -1;
      if (depth == 0) {
        final body = code
            .substring(match.end, brace.start)
            .replaceAll(RegExp(r'\s+'), '');
        yield sha256.convert(utf8.encode(body)).toString();
        break;
      }
    }
    if (depth != 0) fail('$path: unterminated function body');
  }
}

void main() {
  test('shared color.glsl presets and Jarratt float32 phase', () {
    for (final (formula, expected) in [
      (ShaderPalette.palette, [0xffbc7dfc, 0xffbc2bbc, 0xffbc46f8, 0xffbcbcbc]),
      (
        ShaderPalette.getPaletteColor,
        [0xffbc46f8, 0xffbc2bbc, 0xffbc8f9f, 0xffbcbcbc],
      ),
    ]) {
      expect([
        for (var i = 0; i < 4; i++)
          shaderPaletteColor(formula, i, 0.25).toARGB32(),
      ], expected);
      expect(shaderPaletteColor(formula, 20, 0.02).toARGB32(), 0xffb08df8);
    }
  });

  test('picker map covers exactly the reviewed shader palettes', () {
    final formulas = <String, ShaderPalette>{};
    final samplers = <String>{};
    final unknown = <String>[];
    final assets = loadDeclaredShaderAssets();
    for (final path in assets) {
      final code = File(path).readAsStringSync().replaceAll(
        RegExp(r'//[^\r\n]*|/\*[\s\S]*?\*/'),
        ' ',
      );
      // A uniform declaration alone doesn't mean the renderer binds stops.
      if (RegExp(r'\btexture\s*\(\s*uPalette\s*,').hasMatch(code)) {
        samplers.add(path);
      }
      final formula = _bodyHashes(
        path,
        code,
      ).map((hash) => _reviewed[hash]).nonNulls.singleOrNull;
      if (formula != null && code.contains('linearToSRGB')) {
        formulas[path] = formula;
      } else if (!samplers.contains(path)) {
        unknown.add(path);
      }
    }
    final registered = ModuleRegistry().modules
        .map((m) => m.shaderAsset)
        .where((path) => path.isNotEmpty)
        .toSet();
    print(
      'Unknown palettes: ${unknown.length}/${assets.length} declared, '
      '${unknown.where(registered.contains).length}/${registered.length} registered module assets:\n${unknown.join('\n')}',
    );
    expect(shaderPaletteFormulas, formulas);
    expect(paletteSamplerAssets, samplers);
  });
}
