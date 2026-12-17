import 'package:flutter_fractals/core/modules/module_registry.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../integration_test/catalog/generate_gpu_thumbnails_test.dart'
    show selectAuditEntries;

void main() {
  test('the default audit selects Burning Ship but not its legacy copies', () {
    final ids = selectAuditEntries(ModuleRegistry(), const {})
        .map((entry) => entry.module.id)
        .toSet();

    expect(ids, contains('burning_ship'));
    expect(ids, contains('epicycles'));
    for (final legacyId in const [
      'burning_ship_cubic',
      'burning_ship_power4',
      'burning_ship_power5',
      'burning_ship_power6',
      'burning_ship_power7',
    ]) {
      expect(ids, isNot(contains(legacyId)));
    }
  });
}
