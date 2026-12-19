import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart' show equals;

void _require(String field, Object? actual, Object? expected) {
  if (!equals(expected).matches(actual, {})) {
    throw StateError('$field mismatch: expected $expected, got $actual');
  }
}

/// Both Rust outputs must independently point back to the checked live bytes.
void checkFamilyLinks(Map links, Map report, Map probes, String reportDigest) {
  for (final key in links.keys) {
    _require('report.$key', report[key], links[key]);
    _require('probes.$key', probes[key], links[key]);
  }
  _require('probes.report_sha256', probes['report_sha256'], reportDigest);
}

/// Report groups contain sorted, distinct IDs, not just a cardinality.
void checkFamilyGroups(
  String name,
  Map groups,
  Map<String, Iterable<String>> expected,
) {
  _require(
    '$name groups',
    groups.keys.toList()..sort(),
    expected.keys.toList()..sort(),
  );
  for (final entry in expected.entries) {
    final key = entry.key;
    final ids = entry.value.toList()..sort();
    _require('$name.$key.count', groups[key]['count'], ids.length);
    _require('$name.$key.ids', groups[key]['ids'], ids);
  }
}

// Check the source expectation even for slots that cannot affect these pixels.
// These words are never uploaded: the renderer takes only the Rust packet.
Uint32List _expectedWords(Map input) {
  final camera = input['camera'] as Map;
  final params = input['params'] as Map;
  final alpha = input['transparent'] ? 1 : 0;
  final palette = params['colorScheme'];
  final shortOcean =
      input['module_id'] == 'f0166_chebyshev_julia' && palette == 1;
  final values = <num>[
    input['time'],
    input['width'],
    input['height'],
    camera['panX'],
    camera['panY'],
    camera['zoom'],
    params['iterations'],
    params['bailout'],
    shortOcean ? 65 : palette,
    if (input['layout_key'] == 'julia') ...[
      params['juliaCReal'],
      params['juliaCImag'],
      alpha,
    ] else ...[
      alpha,
      params['birthMask'],
      params['survivalMask'],
    ],
  ];
  return Float32List.fromList(
    values.map((n) => n.toDouble()).toList(),
  ).buffer.asUint32List();
}

/// Reject missing, duplicated or substituted cases and any input/word change
/// before returning the producer's packets indexed by case ID.
Map<String, Map> checkFamilyPackets(
  Map<String, Map> inputs,
  List<Map> packets,
) {
  final checked = <String, Map>{};
  for (final packet in packets) {
    final id = packet['case_id'] as String;
    final input = inputs[id];
    if (input == null || checked.containsKey(id)) {
      throw StateError('Unexpected or duplicate case: $id');
    }
    final words = packet['float_bits'];
    if (words is! List || !words.every((n) => n is int)) {
      throw StateError('$id: expected integer float_bits');
    }
    _require('$id.float_bits', words, _expectedWords(input));
    _require('$id input', {...packet}..remove('float_bits'), input);
    checked[id] = packet;
  }
  final missing = inputs.keys.toSet().difference(checked.keys.toSet());
  if (missing.isNotEmpty) throw StateError('Missing cases: $missing');
  return checked;
}

/// Compare complete row-major raw RGBA including transparent pixels, zero tolerance.
({int changed, int maxDelta, String first}) compareRgba(
  Uint8List a,
  Uint8List b,
  int width,
  int height,
) {
  _require('setter byte count', a.length, width * height * 4);
  _require('packet byte count', b.length, a.length);
  var changed = 0;
  var maxDelta = 0;
  var first = '-';
  for (var pixel = 0; pixel < width * height; pixel++) {
    var different = false;
    for (var channel = 0; channel < 4; channel++) {
      final i = pixel * 4 + channel;
      final delta = (a[i] - b[i]).abs();
      if (delta > maxDelta) maxDelta = delta;
      if (delta != 0) different = true;
    }
    if (different) {
      if (changed == 0) first = '${pixel % width},${pixel ~/ width}';
      changed++;
    }
  }
  return (changed: changed, maxDelta: maxDelta, first: first);
}
