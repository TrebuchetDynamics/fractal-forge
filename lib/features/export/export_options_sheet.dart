import 'dart:async';

import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_fractals/core/models/export_options.dart';
import 'package:flutter_fractals/core/modules/fractals/feedback_loop_module.dart';
import 'package:flutter_fractals/core/services/export/export_service.dart';
import 'package:flutter_fractals/core/services/platform/haptic_service.dart';
import 'package:flutter_fractals/features/export/custom_export_dimensions.dart';
import 'package:flutter_fractals/features/export/export_actions.dart';
import 'package:flutter_fractals/features/export/export_resolution_summary.dart';
import 'package:flutter_fractals/l10n/app_localizations.dart';
import 'package:flutter_fractals/shared/utils/bidi.dart';
import 'package:flutter_fractals/shared/widgets/app_bottom_sheet.dart';
import 'package:flutter_fractals/shared/widgets/app_feedback_snack_bar.dart';
import 'package:flutter_fractals/shared/widgets/app_sheet_actions.dart';
import 'package:flutter_fractals/shared/widgets/sheet_section_label.dart';

/// The viewer's Share content. An inline host can supply [onClose] and
/// [onSubmit] instead of returning the submission through the navigator.
class ExportOptionsSheet extends StatefulWidget {
  final ExportOptions initialOptions;
  final String fractalType;
  final String? fractalName;
  final Uri? uri;

  /// Read the live link at activation, or null if the opening lost its owner.
  final Uri? Function()? readUri;
  final Future<Uint8List> Function()? capturePreview;
  final bool includeLink;
  final ValueChanged<bool>? onIncludeLinkChanged;
  final ValueChanged<ExportSheetSubmission>? onSubmit;
  final VoidCallback? onClose;

  /// Reads the existing Linux destination without opening the folder picker.
  final Future<String?> Function()? getPreferredExportDirectoryPath;

  const ExportOptionsSheet({
    Key? key,
    required this.initialOptions,
    required this.fractalType,
    this.getPreferredExportDirectoryPath,
    this.fractalName,
    this.uri,
    this.readUri,
    this.capturePreview,
    this.includeLink = true,
    this.onIncludeLinkChanged,
    this.onSubmit,
    this.onClose,
  }) : super(key: key);

  static Future<ExportSheetSubmission?> show(
    BuildContext context, {
    required ExportOptions initialOptions,
    required String fractalType,
    Future<String?> Function()? getPreferredExportDirectoryPath,
  }) {
    return showAppBottomSheet<ExportSheetSubmission>(
      context: context,
      constraints: const BoxConstraints(maxWidth: 720),
      builder: (_) => ExportOptionsSheet(
        initialOptions: initialOptions,
        fractalType: fractalType,
        getPreferredExportDirectoryPath: getPreferredExportDirectoryPath,
      ),
    );
  }

  @override
  State<ExportOptionsSheet> createState() => _ExportOptionsSheetState();
}

class _ExportOptionsSheetState extends State<ExportOptionsSheet> {
  late ExportOptions _options;
  late TextEditingController _customWidthController;
  late TextEditingController _customHeightController;
  late TextEditingController _quoteController;
  bool _busy = false;
  bool _copyFailed = false;
  late bool _includeLink = widget.includeLink;
  Uint8List? _preview;
  Timer? _deadline;

  Future<void> _capturePreview() async {
    _deadline?.cancel();
    _deadline = null;
    _preview = null;
    final capture = widget.capturePreview;
    if (capture == null) return;
    // The deadline doubles as the request identity. Replacement, dismissal
    // and timeout all invalidate late bytes without leaving a timer behind.
    final deadline = _deadline = Timer(const Duration(seconds: 2), () {
      setState(() => _deadline = null);
    });
    Uint8List? bytes;
    try {
      bytes = await capture();
    } catch (_) {
      // The link and image actions do not depend on a successful thumbnail.
    }
    if (!deadline.isActive) return;
    deadline.cancel();
    setState(() {
      _preview = bytes;
      _deadline = null;
    });
  }

  @override
  void didUpdateWidget(ExportOptionsSheet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.uri == widget.uri || widget.capturePreview == null) return;
    // Invalidate immediately, but wait for pan/zoom and momentum to settle
    // before reading the newly painted boundary. Reuse the request timer.
    _deadline?.cancel();
    _preview = null;
    _deadline = Timer(const Duration(milliseconds: 180), _capturePreview);
  }

  void _close() {
    if (widget.onClose case final close?) {
      close();
    } else {
      Navigator.of(context).pop();
    }
  }

  Future<void> _copyLink() async {
    if (_busy) return;
    final uri = widget.readUri == null ? widget.uri : widget.readUri!();
    if (uri == null) return;
    final route = ModalRoute.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = AppLocalizations.of(context)!;
    setState(() {
      _busy = true;
      _copyFailed = false;
    });
    HapticService.medium();
    try {
      await Clipboard.setData(ClipboardData(text: uri.toString()));
    } catch (_) {
      if (mounted) {
        setState(() {
          _busy = false;
          _copyFailed = true;
        });
      }
      return;
    }
    if (!mounted ||
        route?.isCurrent == false ||
        (widget.readUri != null && widget.readUri!() == null)) return;
    _close();
    if (messenger.mounted) {
      messenger.showSnackBar(
        appFeedbackSnackBar(message: l10n.linkCopied, success: true),
      );
    }
  }

  void _submit(ExportAction action) {
    if (_busy) return;
    _busy = true;
    HapticService.medium();
    final submission = ExportSheetSubmission(
      options: _effectiveOptionsForExport(),
      action: action,
      includeLink: _includeLink,
    );
    if (widget.onSubmit case final submit?) {
      submit(submission);
      // An inline host closes synchronously on acceptance. A failed image
      // prerequisite leaves this draft (in particular Copy link) usable.
      _busy = false;
    } else {
      Navigator.of(context).pop(submission);
    }
  }

  bool _showCustomization = false;
  String? _preferredDirectory;

  bool get _isLinux => !kIsWeb && defaultTargetPlatform == TargetPlatform.linux;

  @override
  void initState() {
    super.initState();
    _capturePreview();
    if (_isLinux) _loadPreferredDirectory();
    final initialFormat = const ExportService().resolveEffectiveFormat(
      widget.initialOptions.format,
    );
    _options = widget.fractalType == 'langton_ant'
        ? const ExportOptions()
        : widget.initialOptions.copyWith(
            format: initialFormat,
            transparentBackground: widget.fractalType != feedbackLoopId &&
                widget.initialOptions.transparentBackground,
          );
    _customWidthController = TextEditingController(
      text: _options.customWidth?.toString() ??
          defaultCustomExportWidth.toString(),
    );
    _customHeightController = TextEditingController(
      text: _options.customHeight?.toString() ??
          defaultCustomExportHeight.toString(),
    );
    if (_options.resolution == ExportResolution.custom) {
      _options = _withCustomFields();
    }
    _quoteController = TextEditingController(text: _options.quoteText ?? '');
  }

  Future<void> _loadPreferredDirectory() async {
    final String? path;
    try {
      path = await widget.getPreferredExportDirectoryPath?.call();
    } catch (_) {
      // A hint is optional. Leave folder selection to the save flow.
      return;
    }
    // A popped sheet stays mounted during its exit animation.
    if (!mounted || path == null || ModalRoute.of(context)?.isActive == false) {
      return;
    }
    setState(() => _preferredDirectory = path);
  }

  @override
  void dispose() {
    _deadline?.cancel();
    _customWidthController.dispose();
    _customHeightController.dispose();
    _quoteController.dispose();
    super.dispose();
  }

  ExportOptions _effectiveOptionsForExport() {
    final quote = _quoteController.text.trim();
    // Quick image presets replace _options, not the viewer's caption style.
    return _options.copyWith(
      quoteText: quote.isEmpty ? null : quote,
      quoteSize: widget.initialOptions.quoteSize,
    );
  }

  ExportOptions _withCustomFields() => _options.copyWith(
        resolution: ExportResolution.custom,
        customWidth:
            int.tryParse(_customWidthController.text.trim(), radix: 10),
        customHeight:
            int.tryParse(_customHeightController.text.trim(), radix: 10),
      );

  ExportFormat _effectiveFormatForExport(ExportOptions options) {
    return const ExportService().resolveEffectiveFormat(options.format);
  }

  String _formatSummaryValue(ExportOptions options, AppLocalizations l10n) {
    final effectiveFormat = _effectiveFormatForExport(options);
    if (effectiveFormat != options.format) {
      return l10n.exportFormatWithFallback(
        effectiveFormat.displayName,
        l10n.exportFormatFallbackPng,
      );
    }
    return effectiveFormat.displayName;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final path = _preferredDirectory;
    final destinationHint = kIsWeb
        ? null
        : !_isLinux
            ? l10n.exportSaveLocationHint
            : path == null
                ? l10n.exportChooseFolderHint
                : l10n.exportSaveFolderHint(isolateLtr(context, path));

    final ant = widget.fractalType == 'langton_ant';
    final valid = _options.validImageSettings;
    final width = _options.customWidth ?? 0;
    final height = _options.customHeight ?? 0;
    final sizeError = width <= 0 || height <= 0
        ? l10n.shareInvalidDimensions
        : l10n.exportTooLarge(width, height, ExportSizePolicy.maxPixelCount);
    final screen = View.of(context).physicalSize;
    final resolution = ExportResolutionSummary.fromEffectiveOptions(
      options: _options,
      screenWidth: screen.width,
      screenHeight: screen.height,
    ).label(screenResolutionLabel: l10n.exportScreenResolution);
    final summary = [
      l10n.exportPlan(_formatSummaryValue(_options, l10n), resolution),
      if (_options.format == ExportFormat.jpg) '${_options.quality}%',
      if (_options.transparentBackground) l10n.exportTransparentBg,
    ].join(' • ');
    // At large text sizes the technical summary can span several lines.
    // Keep the disclosure itself a reachable, single screen-reader stop.
    final separateSummary = MediaQuery.textScalerOf(context).scale(14) > 20;
    final settingsSummary = valid
        ? Text(summary, textDirection: TextDirection.ltr)
        : Text(_showCustomization ? l10n.exportResolutionCustom : sizeError);
    final name = widget.fractalName ?? widget.fractalType;
    final previewHeight = MediaQuery.sizeOf(context).height < 480 ? 56.0 : 128.0;
    final fallback = Text(
      l10n.shareViewLinkPreviewUnavailable,
      textAlign: TextAlign.center,
    );
    final canShare = ExportActionAvailability.canSaveAndShare(isWeb: kIsWeb);
    final canWallpaper = ExportActionAvailability.canSetWallpaper(
      isWeb: kIsWeb,
      platform: defaultTargetPlatform,
    );
    final body = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (_preview case final bytes?)
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.memory(
              bytes,
              height: previewHeight,
              fit: BoxFit.contain,
              semanticLabel: name,
              errorBuilder: (_, __, ___) => fallback,
            ),
          )
        else if (_deadline != null)
          SizedBox(height: previewHeight)
        else if (widget.onClose != null)
          // A failed preview must not move the actions under a pending tap.
          ConstrainedBox(
            constraints: BoxConstraints(minHeight: previewHeight),
            child: Center(child: fallback),
          )
        else
          fallback,
        const SizedBox(height: 8),
        Text(
          name,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium,
        ),
        const SizedBox(height: 12),
        AppSheetActions(
          padding: EdgeInsets.zero,
          stackBelow: separateSummary ? 520 : 300,
          actions: [
            FilledButton.icon(
              key: const ValueKey('exportSaveButton'),
              onPressed:
                  valid && !_busy ? () => _submit(ExportAction.saveOnly) : null,
              icon: const Icon(Icons.save_alt_rounded),
              label: Semantics(
                hint: destinationHint,
                child: Text(l10n.buttonSave),
              ),
            ),
            OutlinedButton.icon(
              key: const ValueKey('exportShareButton'),
              onPressed: valid && !_busy && canShare
                  ? () => _submit(ExportAction.saveAndShare)
                  : null,
              icon: const Icon(Icons.share_rounded),
              label: Semantics(
                hint: destinationHint,
                child: Text(l10n.actionShare),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        OutlinedButton.icon(
          key: const ValueKey('viewerShareLinkAction'),
          onPressed: _busy || widget.uri == null ? null : _copyLink,
          icon: const Icon(Icons.link_rounded),
          label: Text(l10n.shareViewLinkCopy),
        ),
        if (_copyFailed)
          Semantics(
            liveRegion: true,
            child: Text(
              l10n.shareViewLinkFailed(
                l10n.shareViewLinkCopy,
                l10n.failureRetry,
              ),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        const SizedBox(height: 8),
        if (destinationHint != null)
          Text(destinationHint, style: Theme.of(context).textTheme.bodySmall),
        Semantics(
          expanded: ant ? null : _showCustomization,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.shareImageSettings),
            subtitle: separateSummary ? null : settingsSummary,
            trailing: ant
                ? null
                : Icon(
                    _showCustomization ? Icons.expand_less : Icons.expand_more,
                  ),
            onTap: ant
                ? null
                : () =>
                    setState(() => _showCustomization = !_showCustomization),
          ),
        ),
        if (separateSummary) settingsSummary,
        if (ant) Text(l10n.shareAntScreenOnly),
        if (_showCustomization) ...[
          _buildFormatSection(context, l10n),
          const SizedBox(height: 16),
          _buildResolutionSection(context, l10n),
          if (!valid)
            Semantics(
              liveRegion: true,
              child: Text(
                sizeError,
                style: TextStyle(color: Theme.of(context).colorScheme.error),
              ),
            ),
          const SizedBox(height: 16),
          if (_options.format == ExportFormat.jpg)
            _buildQualitySection(context, l10n),
          _buildAdvancedOptions(context, l10n),
          if (widget.fractalType != 'number_wall') ...[
            const SizedBox(height: 16),
            _buildQuoteSection(context, l10n),
          ],
          const SizedBox(height: 16),
          _buildQuickPresets(context, l10n),
        ],
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.shareIncludeLink),
          value: _includeLink,
          onChanged: (value) {
            setState(() => _includeLink = value);
            widget.onIncludeLinkChanged?.call(value);
          },
        ),
        if (canWallpaper)
          OutlinedButton.icon(
            key: const ValueKey('exportWallpaperButton'),
            onPressed: _busy ? null : () => _submit(ExportAction.setWallpaper),
            icon: const Icon(Icons.wallpaper_rounded),
            label: Text(l10n.tooltipWallpaper),
          ),
      ],
    );
    if (widget.onClose != null) {
      return Theme(data: overlayActionTheme(Theme.of(context)), child: body);
    }
    return AppSheetScaffold(
      icon: Icons.ios_share_rounded,
      title: l10n.actionShare,
      maxHeightFactor: 0.9,
      onClose: _close,
      body: body,
    );
  }

  Widget _buildQuickPresets(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.exportQuickPresets, style: sheetSectionLabelStyle(theme)),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) {
            final spacing = 8.0;
            final cardWidth = constraints.maxWidth >= 560
                ? (constraints.maxWidth - spacing) / 2
                : constraints.maxWidth;
            return Wrap(
              spacing: spacing,
              runSpacing: spacing,
              children: [
                _QuickPresetCard(
                  icon: Icons.share,
                  label: l10n.exportPresetSocial,
                  details: _presetDetails(ExportPresets.socialShare, l10n),
                  width: cardWidth,
                  isSelected: _options == ExportPresets.socialShare,
                  onTap: () =>
                      setState(() => _options = ExportPresets.socialShare),
                ),
                _QuickPresetCard(
                  icon: Icons.high_quality,
                  label: l10n.exportPresetHighQuality,
                  details: _presetDetails(ExportPresets.highQualityPng, l10n),
                  width: cardWidth,
                  isSelected: _options == ExportPresets.highQualityPng,
                  onTap: () =>
                      setState(() => _options = ExportPresets.highQualityPng),
                ),
                _QuickPresetCard(
                  icon: Icons.web,
                  label: l10n.exportPresetWeb,
                  details: _presetDetails(ExportPresets.webOptimized, l10n),
                  width: cardWidth,
                  isSelected: _options == ExportPresets.webOptimized,
                  onTap: () =>
                      setState(() => _options = ExportPresets.webOptimized),
                ),
                if (widget.fractalType != feedbackLoopId)
                  _QuickPresetCard(
                    icon: Icons.layers,
                    label: l10n.exportPresetTransparent,
                    details: _presetDetails(
                      ExportPresets.transparentOverlay,
                      l10n,
                    ),
                    width: cardWidth,
                    isSelected: _options == ExportPresets.transparentOverlay,
                    onTap: () => setState(
                      () => _options = ExportPresets.transparentOverlay,
                    ),
                  ),
              ],
            );
          },
        ),
      ],
    );
  }

  String _resolutionLabel(ExportResolution resolution, AppLocalizations l10n) {
    return switch (resolution) {
      ExportResolution.screen => l10n.exportResolutionScreen,
      ExportResolution.hd => l10n.exportResolutionHd,
      ExportResolution.fullHd => l10n.exportResolutionFullHd,
      ExportResolution.quadHd => l10n.exportResolutionQuadHd,
      ExportResolution.uhd4k => l10n.exportResolution4k,
      ExportResolution.instagram => l10n.exportResolutionInstagram,
      ExportResolution.instagramStory => l10n.exportResolutionInstagramStory,
      ExportResolution.twitter => l10n.exportResolutionTwitter,
      ExportResolution.custom => l10n.exportResolutionCustom,
    };
  }

  String _presetDetails(ExportOptions options, AppLocalizations l10n) {
    final format = _formatSummaryValue(options, l10n);
    return l10n.exportPlan(format, _resolutionLabel(options.resolution, l10n));
  }

  Widget _buildQuoteSection(BuildContext context, AppLocalizations l10n) {
    return TextField(
      key: const ValueKey('exportQuoteTextField'),
      controller: _quoteController,
      minLines: 1,
      maxLines: 3,
      decoration: InputDecoration(
        labelText: l10n.exportQuoteOverlay,
        hintText: l10n.exportQuoteOverlayPlaceholder,
        helperText: l10n.exportQuoteOverlayHint,
        border: const OutlineInputBorder(),
      ),
      textInputAction: TextInputAction.newline,
      onChanged: (_) => setState(() {}),
    );
  }

  Widget _buildFormatSection(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.exportFormat, style: sheetSectionLabelStyle(theme)),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (context, constraints) => SegmentedButton<ExportFormat>(
            direction:
                constraints.maxWidth < 420 ? Axis.vertical : Axis.horizontal,
            segments: [
              ButtonSegment(
                value: ExportFormat.png,
                label: Text(l10n.exportFormatPng),
                icon: const Icon(Icons.image),
              ),
              ButtonSegment(
                value: ExportFormat.jpg,
                label: Text(l10n.exportFormatJpg),
                icon: const Icon(Icons.photo),
              ),
            ],
            selected: {_options.format},
            onSelectionChanged: (selected) {
              setState(() {
                _options = _options.copyWith(
                  format: selected.first,
                  // Auto-disable transparency for JPG
                  transparentBackground: selected.first == ExportFormat.jpg
                      ? false
                      : _options.transparentBackground,
                );
              });
            },
          ),
        ),
        const SizedBox(height: 8),
        _buildFormatHint(context, l10n),
      ],
    );
  }

  Widget _buildFormatHint(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);
    String hint;

    switch (_options.format) {
      case ExportFormat.png:
        hint = l10n.exportFormatHintPng;
        break;
      case ExportFormat.jpg:
        hint = l10n.exportFormatHintJpg;
        break;
      case ExportFormat.webp:
        hint = l10n.exportFormatHintWebp;
        break;
    }

    return Text(
      hint,
      style: theme.textTheme.bodySmall?.copyWith(
        color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
      ),
    );
  }

  Widget _buildResolutionSection(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.exportResolution, style: sheetSectionLabelStyle(theme)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ExportResolution.values.map((resolution) {
            return ChoiceChip(
              label: Text(_resolutionLabel(resolution, l10n)),
              selected: _options.resolution == resolution,
              onSelected: (selected) {
                if (selected) {
                  setState(() {
                    if (resolution == ExportResolution.custom) {
                      _options = _withCustomFields();
                    } else {
                      _options = _options.copyWith(resolution: resolution);
                    }
                  });
                }
              },
            );
          }).toList(),
        ),
        if (_options.resolution == ExportResolution.custom) ...[
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final widthField = _buildDimensionField(
                controller: _customWidthController,
                label: l10n.exportWidth,
              );
              final heightField = _buildDimensionField(
                controller: _customHeightController,
                label: l10n.exportHeight,
              );
              if (constraints.maxWidth < 420) {
                return Column(
                  children: [
                    widthField,
                    const SizedBox(height: 12),
                    heightField,
                  ],
                );
              }
              return Row(
                children: [
                  Expanded(child: widthField),
                  const SizedBox(width: 12),
                  const Icon(Icons.close, size: 16),
                  const SizedBox(width: 12),
                  Expanded(child: heightField),
                ],
              );
            },
          ),
        ],
      ],
    );
  }

  Widget _buildDimensionField({
    required TextEditingController controller,
    required String label,
  }) {
    return TextField(
      textDirection: TextDirection.ltr,
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        suffixText: 'px',
        border: const OutlineInputBorder(),
      ),
      keyboardType: TextInputType.number,
      onChanged: (_) => setState(() => _options = _withCustomFields()),
    );
  }

  Widget _buildQualitySection(BuildContext context, AppLocalizations l10n) {
    final theme = Theme.of(context);

    return MergeSemantics(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            children: [
              Text(l10n.exportQuality, style: sheetSectionLabelStyle(theme)),
              ExcludeSemantics(
                child: Text(
                  '${_options.quality}%',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          Slider(
            value: _options.quality.toDouble(),
            min: 50,
            max: 100,
            divisions: 10,
            semanticFormatterCallback: (value) => '${value.round()}%',
            onChanged: (value) {
              setState(() {
                _options = _options.copyWith(quality: value.round());
              });
            },
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget _buildAdvancedOptions(BuildContext context, AppLocalizations l10n) {
    return Column(
      children: [
        // Transparent background (only for PNG/WebP)
        if (_options.format != ExportFormat.jpg &&
            widget.fractalType != feedbackLoopId)
          SwitchListTile(
            title: Text(l10n.exportTransparentBg),
            subtitle: Text(l10n.exportTransparentBgHint),
            value: _options.transparentBackground,
            onChanged: (value) {
              setState(() {
                _options = _options.copyWith(transparentBackground: value);
              });
            },
          ),

        // Embed metadata
        SwitchListTile(
          title: Text(l10n.exportEmbedMetadata),
          subtitle: Text(l10n.exportEmbedMetadataHint),
          value: _options.embedMetadata,
          onChanged: (value) {
            setState(() {
              _options = _options.copyWith(embedMetadata: value);
            });
          },
        ),

        // Watermark — off by default; stamps the @FractalForge handle so
        // reshared images stay attributed to the community brand.
        SwitchListTile(
          title: Text(l10n.exportWatermark),
          subtitle: Text(l10n.exportWatermarkHint),
          value: _options.addWatermark,
          onChanged: (value) {
            setState(() {
              _options = _options.copyWith(
                addWatermark: value,
                watermarkText: value ? '@FractalForge' : null,
              );
            });
          },
        ),
      ],
    );
  }
}

class _QuickPresetCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String details;
  final double width;
  final bool isSelected;
  final VoidCallback onTap;

  const _QuickPresetCard({
    required this.icon,
    required this.label,
    required this.details,
    required this.width,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final selectedColor = theme.colorScheme.primary;
    final foreground = isSelected
        ? selectedColor
        : theme.colorScheme.onSurface.withValues(alpha: 0.78);

    return Semantics(
      button: true,
      selected: isSelected,
      label: isSelected
          ? l10n.exportPresetSelected(label, details)
          : l10n.exportPresetLabel(label, details),
      child: SizedBox(
        width: width,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Container(
            constraints: const BoxConstraints(minHeight: 78),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected
                    ? selectedColor
                    : theme.colorScheme.outline.withValues(alpha: 0.14),
                width: isSelected ? 1.6 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: (isSelected
                            ? theme.colorScheme.primaryContainer
                            : theme.colorScheme.surfaceContainerHighest)
                        .withValues(alpha: 0.7),
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(icon, size: 20, color: foreground),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: foreground,
                          fontWeight:
                              isSelected ? FontWeight.bold : FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        details,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface.withValues(
                            alpha: 0.62,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                if (isSelected) ...[
                  const SizedBox(width: 8),
                  Icon(
                    Icons.check_circle_rounded,
                    size: 18,
                    color: selectedColor,
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
