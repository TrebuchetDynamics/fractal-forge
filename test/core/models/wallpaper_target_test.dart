import 'package:flutter_fractals/core/models/wallpaper/wallpaper_options.dart'
    show WallpaperOptions;
import 'package:flutter_fractals/core/models/wallpaper/wallpaper_target.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('WallpaperTarget preserves the Android channel names in order', () {
    expect(WallpaperTarget.values.map((target) => target.name), [
      'home',
      'lock',
      'both',
    ]);
  });

  test('WallpaperOptions defaults to the home screen', () {
    expect(const WallpaperOptions().target, WallpaperTarget.home);
  });
}
