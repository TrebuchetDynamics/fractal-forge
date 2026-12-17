import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('the render audit selects only entries a player can open in Explore',
      () {
    final source = File(
      'integration_test/catalog/generate_gpu_thumbnails_test.dart',
    ).readAsStringSync();
    final selection = RegExp(
      r'CatalogRepository\.fromRegistry\(registry\)\s*\.(\w+)',
    ).firstMatch(source);

    // Hidden legacy identities redirect to another module, whose shader an
    // isolated audit batch does not bundle.
    expect(selection?.group(1), 'exploreEntries');
  });
}
