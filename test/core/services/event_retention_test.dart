import 'package:flutter_fractals/core/services/diagnostics/logging/event_retention.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('appendRetainedEvent', () {
    test('appends in insertion order up to and including the limit', () {
      final events = <String>[];

      appendRetainedEvent(events, 'start', 3);
      appendRetainedEvent(events, 'load', 3);
      expect(events, ['start', 'load']);

      appendRetainedEvent(events, 'render', 3);
      expect(events, ['start', 'load', 'render']);
    });

    test('drops the oldest event first on each overflow', () {
      final events = [1, 2, 3];

      appendRetainedEvent(events, 4, 3);
      expect(events, [2, 3, 4]);

      appendRetainedEvent(events, 5, 3);
      expect(events, [3, 4, 5]);
    });
  });
}
