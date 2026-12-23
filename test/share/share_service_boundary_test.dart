import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('share_plus is isolated behind AppShareService', () {
    final directShareImports = Directory('lib')
        .listSync(recursive: true)
        .whereType<File>()
        .where((file) => file.path.endsWith('.dart'))
        .where((file) =>
            file.path != 'lib/core/services/export/share_service.dart')
        .where((file) => file.readAsStringSync().contains('package:share_plus'))
        .map((file) => file.path)
        .toList()
      ..sort();

    expect(directShareImports, isEmpty);
  });
}
