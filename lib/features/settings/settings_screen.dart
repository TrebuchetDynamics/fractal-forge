import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_fractals/core/services/storage/locale_preference.dart';
import 'package:flutter_fractals/core/services/storage/renderer_settings_service.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter_fractals/core/app_version.dart';
import 'package:flutter_fractals/core/theme/app_theme.dart';
import 'package:flutter_fractals/core/services/platform/accessibility_service.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/widgets/app_bottom_sheet.dart';
import 'package:flutter_fractals/shared/widgets/app_feedback_snack_bar.dart';
import 'package:flutter_fractals/features/settings/accessibility_settings_screen.dart';
import 'package:flutter_fractals/features/settings/controls_settings_screen.dart';
import 'package:flutter_fractals/features/formulas/frm_formula_screen.dart';
import 'package:flutter_fractals/features/settings/third_party_credits.dart';

/// Main settings screen with navigation to accessibility and other options.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _appVersion = kAppVersion;

  static const _appName = 'Fractal Forge';
  static final _sourceCodeUri = Uri.parse(
    'https://github.com/TrebuchetDynamics/fractal-forge',
  );

  @override
  void initState() {
    super.initState();
    installedAppVersion().then((version) {
      if (mounted) setState(() => _appVersion = version);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final language = context.watch<LocalePreference?>();
    final themeMode = context.select(
      (AccessibilityService service) => service.themeMode,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.tabSettings)),
      body: preferenceSaveBody((save) => Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: CustomScrollView(
            slivers: [
              const SliverToBoxAdapter(
                child: SizedBox(height: AppSpacing.md),
              ),
              SliverPadding(
                padding: const EdgeInsets.all(AppSpacing.md),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    if (language != null) ...[
                      _SettingsTile(
                        icon: Icons.language,
                        title: l10n.settingsLanguage,
                        subtitle: nativeLanguageNames[language.choice] ??
                            l10n.settingsLanguageSystem,
                        onTap: () => _showLanguageSelector(language),
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                    _SettingsTile(
                      icon: Icons.accessibility_new_rounded,
                      title: l10n.accessibilityTitle,
                      subtitle: l10n.settingsAccessibilitySubtitle,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const AccessibilitySettingsScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _SettingsTile(
                      icon: Icons.tune_rounded,
                      title: l10n.controlsTitle,
                      subtitle: l10n.settingsControlsSubtitle,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const ControlsSettingsScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _SettingsTile(
                      key: const Key('settingsThemeTile'),
                      icon: Icons.palette_outlined,
                      title: l10n.settingsColorTheme,
                      subtitle: _themeTitle(l10n, themeMode),
                      onTap: () {
                        _showThemeSelector(context);
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _SettingsTile(
                      icon: Icons.functions_rounded,
                      title: l10n.settingsFormulaLab,
                      subtitle: l10n.settingsFormulaLabSubtitle,
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const FrmFormulaScreen(),
                          ),
                        );
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Consumer<RendererSettingsService>(
                      builder: (context, settings, _) => SwitchListTile(
                        key: const Key('settingsDebugModeSwitch'),
                        secondary: const Icon(Icons.bug_report_outlined),
                        title: Text(l10n.settingsDebugMode),
                        subtitle: Text(l10n.settingsDebugModeSubtitle),
                        value: settings.debugModeEnabled,
                        onChanged: (enabled) =>
                            save(settings.setDebugModeEnabled(enabled)),
                      ),
                    ),
                    Consumer<RendererSettingsService>(
                      builder: (context, settings, _) => Column(
                        children: [
                          SwitchListTile(
                            secondary: const Icon(Icons.timer_outlined),
                            title: Text(l10n.settingsExplorationReminder),
                            value: settings.explorationReminderEnabled,
                            onChanged: settings.setExplorationReminderEnabled,
                          ),
                          MergeSemantics(
                            child: ListTile(
                              title: Text(
                                  l10n.settingsExplorationReminderInterval),
                              subtitle: DropdownButton<int>(
                                isExpanded: true,
                                value: settings.explorationReminderMinutes,
                                items: [
                                  for (final minutes in RendererSettingsService
                                      .explorationReminderIntervals)
                                    DropdownMenuItem(
                                      value: minutes,
                                      child: Text(l10n
                                          .settingsExplorationReminderMinutes(
                                              minutes)),
                                    ),
                                ],
                                onChanged: (minutes) {
                                  if (minutes != null) {
                                    settings
                                        .setExplorationReminderMinutes(minutes);
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _SettingsTile(
                      icon: Icons.info_outline_rounded,
                      title: l10n.settingsAbout,
                      subtitle: l10n.settingsVersion(_appVersion),
                      onTap: () {
                        _showAboutDialog(context);
                      },
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Consumer<RendererSettingsService>(
                      builder: (context, settings, _) => Column(
                        children: [
                          SwitchListTile(
                            key: const Key('settingsAmbientSoundSwitch'),
                            secondary: const Icon(Icons.volume_up_outlined),
                            title: Text(l10n.ambientSound),
                            value: settings.ambientSoundEnabled,
                            onChanged: settings.setAmbientSoundEnabled,
                          ),
                          if (settings.ambientSoundEnabled)
                            ListTile(
                              title: Text(l10n.ambientSoundVolume),
                              subtitle: Slider(
                                key: const Key('settingsAmbientSoundVolume'),
                                value: settings.ambientSoundVolume,
                                divisions: 20,
                                semanticFormatterCallback: (value) =>
                                    l10n.ambientSoundVolumePercent(
                                        (value * 100).round()),
                                onChanged: settings.setAmbientSoundVolume,
                              ),
                            ),
                        ],
                      ),
                    ),
                  ]),
                ),
              ),
            ],
          ),
        ),
      )),
    );
  }

  void _showLanguageSelector(LocalePreference language) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) {
        final l10n = AppLocalizations.of(dialogContext)!;
        return SimpleDialog(
          title: Text(l10n.settingsLanguage),
          children: [
            for (final locale in [null, ...supportedAppLocales])
              ListTile(
                title: Text(
                  nativeLanguageNames[locale] ?? l10n.settingsLanguageSystem,
                ),
                selected: language.choice == locale,
                trailing: language.choice == locale
                    ? const Icon(Icons.check)
                    : null,
                onTap: () async {
                  // The save can finish after the user leaves Settings.
                  final messenger = ScaffoldMessenger.of(dialogContext);
                  Navigator.pop(dialogContext);
                  if (await language.select(locale)) return;
                  // Resolve the message after the saved language is restored.
                  await WidgetsBinding.instance.endOfFrame;
                  if (!messenger.mounted) return;
                  final restored = AppLocalizations.of(messenger.context)!;
                  messenger.showSnackBar(
                    appFeedbackSnackBar(
                      message: restored.settingsLanguageSaveFailed,
                      success: false,
                    ),
                  );
                },
              ),
          ],
        );
      },
    );
  }

  String _themeTitle(AppLocalizations l10n, AppThemeMode mode) =>
      switch (mode) {
        AppThemeMode.dark => l10n.settingsThemeDark,
        AppThemeMode.oled => l10n.settingsThemeOled,
        AppThemeMode.highContrast => l10n.settingsThemeHighContrast,
      };

  void _showThemeSelector(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final accessibility = context.read<AccessibilityService>();

    showAppBottomSheet<void>(
      context: context,
      builder: (sheetContext) => AppSheetScaffold(
        maxHeightFactor: 0.56,
        icon: Icons.palette_outlined,
        title: l10n.settingsColorTheme,
        subtitle: l10n.settingsColorThemeSubtitle,
        onClose: () => Navigator.pop(sheetContext),
        bodyPadding: const EdgeInsets.fromLTRB(
            AppSpacing.md, AppSpacing.md, AppSpacing.md, 0),
        body: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _ThemeOption(
              title: _themeTitle(l10n, AppThemeMode.dark),
              subtitle: l10n.settingsThemeDarkDescription,
              gradient: const LinearGradient(
                colors: [Color(0xFF0A0A12), Color(0xFF7C4DFF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              isSelected: accessibility.themeMode == AppThemeMode.dark,
              onTap: () {
                accessibility.setThemeMode(AppThemeMode.dark);
                Navigator.pop(sheetContext);
              },
            ),
            const SizedBox(height: 12),
            _ThemeOption(
              title: _themeTitle(l10n, AppThemeMode.oled),
              subtitle: l10n.settingsThemeOledDescription,
              gradient: const LinearGradient(
                colors: [Color(0xFF000000), Color(0xFF7C4DFF)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              isSelected: accessibility.themeMode == AppThemeMode.oled,
              onTap: () {
                accessibility.setThemeMode(AppThemeMode.oled);
                Navigator.pop(sheetContext);
              },
            ),
            const SizedBox(height: 12),
            _ThemeOption(
              title: _themeTitle(l10n, AppThemeMode.highContrast),
              subtitle: l10n.settingsThemeHighContrastDescription,
              gradient: const LinearGradient(
                colors: [Color(0xFF000000), Color(0xFFFFFF00)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              isSelected: accessibility.themeMode == AppThemeMode.highContrast,
              onTap: () {
                accessibility.setThemeMode(AppThemeMode.highContrast);
                Navigator.pop(sheetContext);
              },
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () => Navigator.pop(sheetContext),
                child: Text(l10n.actionCancel),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openSourceCode(BuildContext context) async {
    try {
      if (await launchUrl(
        _sourceCodeUri,
        mode: LaunchMode.externalApplication,
      )) {
        return;
      }
    } catch (_) {
      // The same user feedback covers unsupported platforms and launch errors.
    }
    if (!context.mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      appFeedbackSnackBar(
        message: AppLocalizations.of(context)!.settingsSourceCodeOpenFailed,
        success: false,
      ),
    );
  }

  Future<void> _openLicencesAndCredits(BuildContext context) async {
    try {
      await registerThirdPartyCredits();
    } catch (_) {
      if (!context.mounted || ModalRoute.of(context)?.isCurrent != true) return;
      // Dismiss the modal so the Settings snackbar is exposed to assistive tech.
      final messenger = ScaffoldMessenger.of(context);
      final message = AppLocalizations.of(context)!.settingsLicencesLoadFailed;
      Navigator.of(context).pop();
      messenger
          .showSnackBar(appFeedbackSnackBar(message: message, success: false));
      return;
    }
    if (!context.mounted || ModalRoute.of(context)?.isCurrent != true) return;

    showLicensePage(
      context: context,
      applicationName: _appName,
      applicationVersion: _appVersion,
    );
  }

  void _showAboutDialog(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    showDialog(
      context: context,
      builder: (context) => AppDialog(
        icon: Icons.blur_circular_rounded,
        title: _appName,
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.settingsVersion(_appVersion),
                style: AppTypography.bodyMedium.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.settingsAboutBlurb,
                // textSecondary, not textMuted: prose at 12px measured 3.70:1
                // against the dialog surface, under the 4.5 AA floor.
                style: AppTypography.bodySmall.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.code_rounded),
                title: Text(l10n.settingsSourceCode),
                subtitle: Text(l10n.settingsSourceCodeSubtitle),
                trailing: const Icon(Icons.open_in_new_rounded),
                onTap: () async => _openSourceCode(context),
              ),
              TextButton(
                onPressed: () => _openLicencesAndCredits(context),
                child: Text(l10n.settingsLicencesAndCredits),
              ),
            ],
          ),
        ),
        actions: [
          Theme(
            data: overlayActionTheme(Theme.of(context)),
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(AppLocalizations.of(context)!.actionClose),
            ),
          ),
        ],
      ),
    );
  }
}

class _ThemeOption extends StatelessWidget {
  final String title;
  final String subtitle;
  final Gradient gradient;
  final bool isSelected;
  final VoidCallback onTap;

  const _ThemeOption({
    required this.title,
    required this.subtitle,
    required this.gradient,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Semantics(
        button: true,
        selected: isSelected,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: isSelected ? AppColors.primary : AppColors.border,
                  width: isSelected ? 2 : 1,
                ),
              ),
              child: Row(
                children: [
                  // Theme preview
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: gradient,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppColors.border,
                        width: 1,
                      ),
                    ),
                    child: isSelected
                        ? const Center(
                            child: Icon(
                              Icons.check_rounded,
                              color: Colors.white,
                              size: 24,
                            ),
                          )
                        : null,
                  ),
                  const SizedBox(width: 16),
                  // Theme info
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTypography.titleMedium.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          subtitle,
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  if (isSelected)
                    const Icon(
                      Icons.check_circle_rounded,
                      color: AppColors.primary,
                      size: 24,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Material(
      color: colors.surfaceContainerHigh,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: colors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: colors.primary,
                  size: 24,
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: AppTypography.titleMedium
                          .copyWith(color: colors.onSurface),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: theme.listTileTheme.iconColor ?? colors.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
