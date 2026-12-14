import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Approved picker order and autonyms, independent of the current UI language.
final Map<Locale, String> nativeLanguageNames = Map.unmodifiable({
  const Locale('en'): 'English',
  const Locale('es'): 'Español',
  const Locale('pt', 'BR'): 'Português (Brasil)',
  const Locale('hi'): 'हिन्दी',
  const Locale('id'): 'Bahasa Indonesia',
  const Locale('ru'): 'Русский',
  const Locale('de'): 'Deutsch',
  const Locale('fr'): 'Français',
  const Locale('ja'): '日本語',
  const Locale('tr'): 'Türkçe',
  const Locale('ar'): 'العربية',
  const Locale('vi'): 'Tiếng Việt',
  const Locale('ko'): '한국어',
  const Locale('it'): 'Italiano',
  const Locale('pl'): 'Polski',
  const Locale('th'): 'ไทย',
  const Locale('bn'): 'বাংলা',
  const Locale('ur'): 'اردو',
  const Locale('fil'): 'Filipino',
  const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'): '繁體中文',
  const Locale('uk'): 'Українська',
  const Locale('fa'): 'فارسی',
});

/// Only installed translations, excluding generated fallback parents.
final List<Locale> supportedAppLocales = List.unmodifiable(
  nativeLanguageNames.keys.where(AppLocalizations.supportedLocales.contains),
);

/// Resolves Flutter's ordered device list without inferring a Chinese script
/// from an unqualified language or overriding an explicit script.
Locale resolveAppLocale(List<Locale>? preferred, Iterable<Locale> available) {
  for (final locale in preferred ?? const <Locale>[]) {
    final candidate = switch (locale.languageCode) {
      'pt' => const Locale('pt', 'BR'),
      'zh'
          when locale.scriptCode == 'Hant' ||
              (locale.scriptCode == null &&
                  const {'TW', 'HK', 'MO'}.contains(locale.countryCode)) =>
        const Locale.fromSubtags(languageCode: 'zh', scriptCode: 'Hant'),
      'zh' => null,
      'in' => const Locale('id'),
      'tl' => const Locale('fil'),
      final language => Locale(language),
    };
    if (candidate != null &&
        nativeLanguageNames.containsKey(candidate) &&
        available.contains(candidate)) {
      return candidate;
    }
  }
  return const Locale('en');
}

/// A null choice follows the device. Only installed picker tags are durable.
class LocalePreference extends ChangeNotifier {
  static const _key = 'app_locale';
  final SharedPreferences _preferences;
  Locale? _saved;
  Locale? _choice;
  Future<bool> _pending = Future.value(true);
  bool _disposed = false;

  /// Read once from startup's already loaded preferences, not a late reload.
  LocalePreference(this._preferences) {
    final tag = _preferences.get(_key);
    if (tag is String) {
      _saved = _choice = supportedAppLocales
          .where(
            (locale) =>
                locale.toLanguageTag().toLowerCase() == tag.toLowerCase(),
          )
          .firstOrNull;
    }
  }

  /// The active override, including any optimistic selection.
  Locale? get choice => _choice;

  Future<bool> _write(Locale? locale) async {
    try {
      return await (locale == null
          ? _preferences.remove(_key)
          : _preferences.setString(_key, locale.toLanguageTag()));
    } catch (_) {
      return false;
    }
  }

  /// Apply immediately, serializing storage so a late completion cannot win.
  /// Returns false when the current selection had to be rolled back.
  Future<bool> select(Locale? locale) {
    if (_disposed || _choice == locale) return Future.value(true);
    if (locale != null && !supportedAppLocales.contains(locale)) {
      return Future.value(false);
    }
    _choice = locale;
    late final Future<bool> operation;
    _pending = operation = _pending.then((_) async {
      if (await _write(locale)) {
        _saved = locale;
        return true;
      }
      // SharedPreferences mutates its cache even on failure. Restore just
      // this key, without reloading over concurrent edits to other settings.
      await _write(_saved);
      if (!identical(operation, _pending) || _disposed) return true;
      if (_choice != _saved) {
        _choice = _saved;
        notifyListeners();
      }
      return false;
    });
    notifyListeners();
    return operation;
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
