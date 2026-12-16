import 'package:flutter/widgets.dart';
import 'package:flutter_fractals/core/services/storage/locale_preference.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';

/// Shared widgets can also be embedded in a plain MaterialApp without our
/// delegate. Use its locale and the generated dictionary in that case.
AppLocalizations messagesOf(BuildContext context) =>
    AppLocalizations.of(context) ??
    lookupAppLocalizations(
      resolveAppLocale([Localizations.localeOf(context)], supportedAppLocales),
    );
