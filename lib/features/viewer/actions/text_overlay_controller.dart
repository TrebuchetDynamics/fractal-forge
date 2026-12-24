import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Owns text-overlay state, SharedPreferences persistence, and the
/// [activeQuoteText] null-guard so callers never inspect raw fields.
class TextOverlayController {
  static const _kEnabledKey = 'text_overlay_enabled';
  static const _kTextKey = 'text_overlay_text';
  static const _kSizeKey = 'text_overlay_size';

  QuoteSize _size = QuoteSize.standard;
  bool _enabled = false;
  String _text = '';

  /// Last committed size, including while the overlay is hidden.
  QuoteSize get size => _size;
  bool get enabled => _enabled;
  String get text => _text;

  /// Non-null only when enabled and text is non-empty after trimming.
  String? get activeQuoteText =>
      _enabled && _text.trim().isNotEmpty ? _text.trim() : null;

  Future<void> load() async {
    final prefs = await SharedPreferences.getInstance();
    _enabled = prefs.getBool(_kEnabledKey) ?? false;
    _text = prefs.getString(_kTextKey) ?? '';
    final stored = prefs.get(_kSizeKey);
    _size = QuoteSize.values.firstWhere((size) => size.name == stored,
        orElse: () => QuoteSize.standard);
  }

  Future<void> save() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kEnabledKey, _enabled);
    await prefs.setString(_kTextKey, _text);
    await prefs.setString(_kSizeKey, _size.name);
  }

  /// Empty content uses the current module name at presentation time.
  void toggle() {
    _enabled = !_enabled;
  }

  /// Commit the draft. Empty content disables the overlay until the next tap.
  void applyEdit(String rawText, {QuoteSize size = QuoteSize.standard}) {
    _size = size;
    _text = rawText.trim();
    _enabled = _text.isNotEmpty;
  }
}
