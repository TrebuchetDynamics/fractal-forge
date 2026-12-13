import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('Only the website includes the Google Play campaign', () {
    const sources = ['web/landing.html', 'README.md'];
    final listingUrl = RegExp(
      r'''https://play\.google\.com/store/apps/details\?[^"'<>\s)]+''',
    );

    for (final path in sources) {
      final links = listingUrl.allMatches(File(path).readAsStringSync());
      expect(links, isNotEmpty,
          reason: '$path has no Google Play listing link');

      for (final match in links) {
        final href = match[0]!;
        final params = Uri.parse(href.replaceAll('&amp;', '&')).queryParameters;
        expect(params['id'], 'com.trebuchetdynamics.fractal.forge',
            reason: path);
        if (path == 'README.md') {
          expect(params.keys, ['id'], reason: 'Keep the README link direct');
          continue;
        }
        expect(
          params['referrer'],
          'utm_source=website&utm_medium=landing'
          '&utm_campaign=get-it-on-play',
          reason: '$path: invalid or missing campaign referrer in $href',
        );
      }
    }
  });
}
