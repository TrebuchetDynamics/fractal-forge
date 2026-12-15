import 'package:flutter_fractals/core/services/diagnostics/profiling/process_memory_reader.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('readProcessRssBytes returns a positive byte count on the IO host', () {
    int? bytes;
    expect(() {
      bytes = readProcessRssBytes();
    }, returnsNormally);
    expect(bytes, isNotNull);
    expect(bytes, greaterThan(0));
  });
}
