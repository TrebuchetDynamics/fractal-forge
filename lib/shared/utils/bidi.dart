import 'package:flutter/widgets.dart';

/// Keep a technical token together in RTL copy, never in the stored value.
/// For messages with typed integer placeholders, isolate the complete tuple
/// after localization rather than changing the individual coordinates.
String isolateLtr(BuildContext context, String token, {String? within}) {
  if (Directionality.of(context) == TextDirection.ltr) return within ?? token;
  final isolated = '\u2066$token\u2069';
  return within?.replaceFirst(token, isolated) ?? isolated;
}
