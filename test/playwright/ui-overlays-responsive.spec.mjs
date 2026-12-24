import { holdViewerTool, selectLoop } from './viewer-toolbar.mjs';
import assert from 'node:assert/strict';
import { execFileSync } from 'node:child_process';
import { createHash } from 'node:crypto';
import fs from 'node:fs';
import path from 'node:path';
import { test, expect } from 'playwright/test';

const json = (url) => JSON.parse(fs.readFileSync(url, 'utf8'));
const manifestUrl = new URL('../fixtures/ui_overlay_capture_matrix.json', import.meta.url);
const manifest = json(manifestUrl);
const labels = Object.fromEntries(['en', 'es'].map((locale) => [locale,
  json(new URL(`../../lib/l10n/app_${locale}.arb`, import.meta.url))]));
const digest = (bytes) => createHash('sha256').update(bytes).digest('hex');
const output = process.env.UI_OVERLAY_CAPTURE_DIR;
const sample = 'Capture sample preset';
const lastPalette = { en: 'Ocean relief 4', es: 'Relieve Océano 4' }; // Index 63
const expected = { baseline: 72, stress: 16, oled: 1 };

function selectRows(matrix) {
  assert.equal(matrix.schema, 1, 'unsupported matrix schema');
  assert.equal(new Set(matrix.states.map(({ id }) => id)).size, 32, 'state IDs');
  const enabled = new Set(matrix.states.filter(({ browser }) => browser.available).map(({ id }) => id));
  const excluded = matrix.states.filter(({ browser }) => !browser.available);
  assert.equal(enabled.size, 24, 'browser state count');
  assert.equal(excluded.length, 8, 'component-only state count');
  assert.ok(excluded.every(({ browser }) => browser.exclusion_reason), 'missing exclusion reason');
  assert.equal(new Set(matrix.rows.map(({ id }) => id)).size, matrix.rows.length, 'duplicate row ID');
  const rows = matrix.rows.filter(({ category, state }) => enabled.has(state) && category !== 'keyboard');
  for (const [category, count] of Object.entries(expected)) {
    assert.equal(rows.filter((row) => row.category === category).length, count, `${category} count`);
    assert.equal(matrix.browser_derivation[category], count, `${category} declaration`);
  }
  assert.equal(rows.length, 89, 'browser total');
  assert.equal(matrix.rows.length, 119, 'component total');
  const stateIds = new Set(matrix.states.map(({ id }) => id));
  assert.ok(matrix.rows.every(({ state }) => stateIds.has(state)), 'row references an unknown state');
  assert.equal(matrix.browser_derivation.total, 89);
  assert.equal(matrix.browser_derivation.text_scale, 1);
  const stressStates = ['controls-2d', 'presets-user-populated', 'palette-last-selected',
    'export-options', 'text-editor', 'report-notes', 'looper-ready', 'theme-selector'];
  const tuples = rows.map(({ state, category, inputs: i }) => {
    assert.equal(i.dpr, 1);
    assert.equal(i.reduced_motion, true);
    assert.equal(i.view_insets_bottom, 0);
    assert.equal(i.large_targets, false);
    assert.deepEqual([i.locale, i.theme, i.text_scale], {
      baseline: ['en', 'dark', 1], stress: ['es', 'highContrast', 3], oled: ['en', 'oled', 1],
    }[category]);
    return `${state}:${category}:${i.width}x${i.height}`;
  });
  assert.deepEqual(tuples.sort(), [
    ...[...enabled].flatMap((state) => ['375x667', '768x1024', '1440x900'].map((size) => `${state}:baseline:${size}`)),
    ...stressStates.flatMap((state) => ['320x568', '667x375'].map((size) => `${state}:stress:${size}`)),
    'export-options:oled:375x667',
  ].sort(), 'browser viewport tuples');
  return rows.map(({ id, ...row }) => ({ ...row, componentRow: id, id: `${id}--native1x`,
    inputs: { ...row.inputs, text_scale: 1 } }));
}

// Update reconciliation after each case, so a worker failure or global deadline
// cannot turn the unexecuted tail into success. A fresh output per run is required.
function report(rows, metadata, record) {
  const file = path.join(output, 'captures.json');
  const previous = fs.existsSync(file) ? json(file) : null;
  const byId = new Map(previous?.captures.map((row) => [row.id, row]));
  if (record) byId.set(record.id, record);
  const captures = rows.map(({ id, inputs, state, componentRow }) => byId.get(id) ?? {
    id, state, inputs, componentRow, status: 'missing', documentOverflow: null, internalLayout: null,
    error: 'Case not completed; check the invocation log and Playwright diagnostics.',
  });
  const componentOnlyStates = manifest.states.filter(({ browser }) => !browser.available)
    .map(({ id, browser }) => ({ id, reason: browser.exclusion_reason }));
  const componentOnlyRows = manifest.rows.filter(({ state, category }) =>
    componentOnlyStates.some(({ id }) => id === state) || category === 'stress' || category === 'keyboard')
    .map(({ id, state, category }) => ({ id, reason: componentOnlyStates.find((s) => s.id === state)?.reason ??
      (category === 'stress' ? 'Synthetic 3× text, not browser native1x' : 'Synthetic keyboard inset; no browser IME evidence') }));
  const count = (status) => captures.filter((row) => row.status === status).length;
  const counts = { expected: rows.length, captured: captures.filter((row) => row.png).length,
    passed: count('passed'), failed: count('failed'), missing: count('missing'),
    componentOnlyStates: componentOnlyStates.length, componentOnlyRows: componentOnlyRows.length };
  const layoutQualified = Boolean(metadata.buildSource) && counts.passed === counts.expected;
  fs.writeFileSync(`${file}.tmp`, JSON.stringify({ schema: 1, metadata, counts, layoutQualified,
    captures, componentOnlyStates, componentOnlyRows }, null, 2) + '\n');
  fs.renameSync(`${file}.tmp`, file);
  fs.writeFileSync(path.join(output, 'report.md'), [
    '# Responsive Flutter web overlay audit', '', `Local browser layout evidence complete: **${layoutQualified}**`,
    '', 'This flag covers the automated checks only; inspect painted content separately.',
    'No physical-device, hardware-GPU, IME or accessibility qualification.',
    ...(metadata.buildSource ? [] : ['Build source unknown; record APP_QUALITY_SOURCE when building the audited bundle.']), '',
    ...Object.entries(counts).map(([key, value]) => `- ${key}: ${value}`), '',
    '| Browser row | Verdict | PNG / first error |', '| --- | --- | --- |',
    ...captures.map((row) => `| ${row.id} | ${row.status} | ${row.png?.path ?? '—'} ${row.error?.split('\n')[0].replaceAll('|', '/') ?? ''} |`),
    '', '## Component-only coverage', '', ...componentOnlyRows.map(({ id, reason }) => `- ${id}: ${reason}`), '',
    'Details: `captures.json` (runtime identity, boxes, overflow, errors); `playwright.json` and `diagnostics/` (test failures).', '',
  ].join('\n'));
}

function controls(page, strings) {
  const name = (key) => strings[key] ?? key;
  const button = (key) => page.getByRole('button', { name: name(key), exact: true });
  const text = (key) => page.locator('flt-semantics-host').getByText(name(key), { exact: true });
  const starts = (role, key) => page.getByRole(role, { name: new RegExp(`^${name(key).replace(/[.*+?^${}()|[\]\\]/g, '\\$&')}(?:\\s|$)`) });
  return { name, button, text, starts };
}

async function enableSemantics(page) {
  const activator = page.locator('flt-semantics-placeholder');
  await expect(activator).toBeVisible({ timeout: 15_000 });
  // Flutter renders this activator outside the viewport (existing journey pattern).
  await activator.evaluate((node) => node.click());
  await expect(activator).toBeHidden();
}

const prefs = (page, key) => page.evaluate((name) => JSON.parse(localStorage.getItem(`flutter.${name}`)), key);
async function viewerState(page) {
  const saved = JSON.parse(await prefs(page, 'viewer_session_v1'));
  assert.ok(saved?.moduleId, 'No persisted viewer session');
  return { moduleId: saved.moduleId, params: saved.params, view: saved.view };
}

async function readyViewer(page, row, observation, metadata) {
  const module = row.state === 'controls-3d' ? 'mandelbulb' : 'mandelbrot';
  const query = row.state === 'palette-last-selected' ? '&colorScheme=63' :
    row.state === 'palette-top' ? '&colorScheme=0' : '';
  const marker = `PLAYWRIGHT_CATALOG_SMOKE_FIRST_FRAME:${module}`;
  const frame = page.waitForEvent('console', { predicate: (message) => message.text().includes(marker), timeout: 20_000 });
  const bundle = page.waitForResponse((response) => new URL(response.url()).pathname === '/main.dart.js',
    { timeout: 20_000 });
  const [, response] = await Promise.all([frame, bundle,
    page.goto(`/?smokeModule=${module}${query}`, { waitUntil: 'domcontentloaded' })]);
  assert.equal(response.status(), 200, 'Smoke bundle response');
  observation.bundleSha256 = digest(await response.body());
  assert.equal(observation.bundleSha256, metadata.bundleSha256, 'Served smoke bundle differs from build/web/main.dart.js');
  observation.readyMarker = marker;
  await enableSemantics(page);
}

// Flutter paints its scrollables on CanvasKit. Use wheel gestures anchored
// to a visible semantic child; scrolling the DOM cannot reveal Flutter slivers.
async function reveal(page, target, anchor, { delta = 290, action = true, minHeight = 0 } = {}) {
  await expect(anchor).toBeInViewport();
  const { x, y, width, height } = await anchor.boundingBox();
  await page.mouse.move(x + width / 2, y + height / 2);
  await expect.poll(async () => {
    try {
      await expect(target).toBeInViewport({ ratio: 0.98, timeout: 250 });
      if (minHeight && ((await target.boundingBox())?.height ?? 0) < minHeight) {
        await page.mouse.wheel(0, delta);
        return false;
      }
      if (action) await target.click({ trial: true, timeout: 350 });
      return true;
    } catch {
      await page.mouse.wheel(0, delta);
      return false;
    }
  }, { message: 'Target is reachable through the visible Flutter scroll surface', timeout: 4500 }).toBe(true);
}

async function activateByKey(action) {
  await expect(action).toBeEnabled();
  await action.focus();
  await expect(action).toBeFocused();
  await action.press('Enter');
}

async function openSurface(page, row, c) {
  const { button: b, text: t, starts } = c;
  const close = b('semanticCloseButton').or(page.getByRole('button', { name: /^(Close|Cerrar)$/ }));
  const surface = (title, { marker = t(title), dismiss = close, actions = [], anchor = marker, ...rest } = {}) =>
    ({ title: t(title), titleLabel: c.name(title), marker, dismiss, actions, anchor, ...rest });
  const panel = async (trigger, title, options = {}) => {
    await holdViewerTool(page, trigger);
    return surface(title, { title: page.getByRole('heading', { name: c.name(title), exact: true }),
      inlinePanel: true, trigger, ...options });
  };
  const effect = (key) => page.getByRole('switch', { name: c.name(key), exact: true });
  const openShare = () => b('tooltipQuickSaveWithOptions').click();
  // The heading precedes the identically named platform Share action.
  const shareSurface = (options) => surface('actionShare', {
    title: page.getByRole('heading', { name: c.name('actionShare'), exact: true }),
    inlinePanel: true, trigger: b('tooltipQuickSaveWithOptions'), ...options,
  });
  switch (row.state) {
    case 'fullscreen-settings':
      return panel(b('tooltipFullscreen'), 'tooltipFullscreen', { marker: starts('switch', 'fullscreenAutoHideExit') });
    case 'report-notes': {
      await b('tooltipReportFractal').click();
      const copy = b('actionCopy');
      await expect(copy).toBeDisabled();
      const field = page.getByRole('textbox').first();
      const tag = starts('button', 'reportTagLowPerformance');
      await field.fill('Synthetic overlay audit notes');
      await reveal(page, tag, field, { delta: 90 });
      await tag.click();
      await expect(copy).toBeEnabled();
      await reveal(page, t('reportDialogTitle'), tag, { delta: -10000, action: false });
      return surface('reportDialogTitle', { marker: t('reportDialogNotes'),
        actions: [close, copy], dismiss: b('buttonCancel') });
    }
    case 'controls-2d':
    case 'controls-3d':
      await b('controlsTitle').click();
      return surface('controlsTitle', { marker: t('mathCurrentRule'),
        title: page.getByRole('group', { name: new RegExp(`^${c.name('semanticFractalCanvas')} .* ${c.name('controlsTitle')}$`) }),
        mergedTitle: true });
    case 'palette-top':
      return panel(b('tooltipRandomizePaletteWithSettings'), 'paramColorScheme', { marker: starts('button', 'colorFire') });
    case 'palette-last-selected': {
      const selected = starts('button', lastPalette[row.inputs.locale]);
      const palette = await panel(b('tooltipRandomizePaletteWithSettings'), 'paramColorScheme',
        { marker: selected, anchor: selected, terminalFirst: true });
      await expect(selected).toHaveAttribute('aria-current', 'true');
      return palette;
    }
    case 'presets-built-in':
    case 'presets-user-empty':
    case 'presets-user-populated':
    case 'preset-rename':
    case 'batch-selection': {
      await starts('group', 'semanticFractalCanvas').click({ button: 'right' });
      await page.getByRole('menuitem', { name: c.name('contextMenuOpenPresets'), exact: true }).click();
      await expect(t('presetsTitle')).toBeVisible();
      if (row.state === 'batch-selection') {
        await expect(b('batchExportAllPresets')).toHaveCount(0);
        throw new Error('Batch selection is not shipped on web: ViewerDialogs passes onBatchExport=null (kIsWeb); no job started.');
      }
      if (row.state === 'preset-rename') {
        const rename = starts('button', 'tooltipRenamePreset');
        await reveal(page, rename, page.getByRole('heading', { name: c.name('builtInPresets').toUpperCase(), exact: true }));
        await rename.click();
        return surface('renamePresetTitle', { marker: page.getByRole('textbox', { disabled: false }),
          dismiss: b('buttonCancel'), actions: [b('buttonSave')], parentDismiss: close, parentAnchor: b(sample) });
      }
      const builtIn = page.getByRole('heading', { name: c.name('builtInPresets').toUpperCase(), exact: true });
      const marker = row.state === 'presets-built-in' ? builtIn :
        row.state === 'presets-user-empty' ? t('noUserPresets') : b(sample);
      return surface('presetsTitle', { marker, anchor: page.getByRole('heading', {
        name: c.name('savePreset').toUpperCase(), exact: true }), scrollMarker: row.state !== 'presets-built-in',
      // CanvasKit can expose only a sliver of the card as an in-viewport box.
      // Scroll until its trailing control is fully reachable without editing it.
      scrollProbe: row.state === 'presets-user-populated' ? starts('button', 'tooltipRenamePreset') : null });
    }
    case 'save-share':
      await openShare();
      return shareSurface({ marker: b('shareViewLinkCopy') });
    case 'export-options':
      await openShare();
      await starts('button', 'shareImageSettings').click();
      return shareSurface({ marker: b('buttonSave').first(),
        actions: [b('buttonSave').first()], disabledAction: b('actionShare').last() });
    case 'share-preview':
      await openShare();
      return shareSurface({ marker: page.getByRole('img', { name: 'Mandelbrot', exact: true }),
        actions: [b('shareViewLinkCopy')], disabledAction: b('actionShare').last() });
    case 'looper-empty':
    case 'looper-ready': {
      // There is no loop on entry. Hold the Play hit target rather than
      // triggering the semantics node's short-press auto-explore action.
      const play = await panel(b('tooltipStartExplore'), 'actionPlay');
      await selectLoop(page, c.name('videoLoop'));
      if (row.state === 'looper-empty') return { ...play, marker: t('looperSetStartHint') };
      await expect(b('looperSetB')).toBeDisabled();
      await activateByKey(b('looperSetA'));
      await expect(b('looperSetB')).toBeEnabled();
      // Move the exposed canvas so B does not duplicate A.
      const canvasX = row.inputs.width * 0.75;
      await page.mouse.move(canvasX, 24);
      await page.mouse.down();
      await page.mouse.move(canvasX + 40, 44, { steps: 8 });
      await page.mouse.up();
      await activateByKey(b('looperSetB'));
      // A and B render the two-keyframe plural, not the raw ICU template.
      const ready = row.inputs.locale === 'es'
        ? '2 fotogramas clave listos. Previsualiza el bucle o expórtalo.'
        : '2 keyframes ready. Preview the loop or export it.';
      // Focusing B can scroll the status above the fold in short landscape.
      await expect(t(ready)).toBeAttached();
      const heading = await play.title.boundingBox();
      await page.mouse.move(heading.x + heading.width / 2, heading.y + heading.height + 60);
      await page.mouse.wheel(0, -1000);
      return { ...play, trigger: b('tooltipPlayLooper'), marker: t(ready),
        actions: [b('looperExportGif')], scrollActions: true };
    }
    case 'fourier-settings':
      return panel(effect('fourierSettingsTitle'), 'fourierSettingsTitle', { marker: t('fourierRequiresApp') });
    case 'text-editor':
      return panel(effect('textOverlayTitle'), 'textOverlayTitle',
        { marker: b('buttonSave'), anchor: b('logTooltipClear'), scrollMarker: true,
          actions: [b('actionCancel')], scrollActions: true });
    case 'random-options':
      return panel(b('tooltipRandomFractal'), 'randomOptionsTitle');
    case 'random-categories': {
      await holdViewerTool(page, b('tooltipRandomFractal'));
      await reveal(page, b('randomCategoriesTitle'), t('randomOptionsSubtitle'));
      await b('randomCategoriesTitle').click();
      return surface('randomCategoriesTitle', { marker: page.getByRole('checkbox', { checked: true }).first() });
    }
    case 'auto-explore-settings':
      return panel(b('tooltipStartExplore'), 'actionPlay', { marker: b('actionPlay') });
    case 'kaleidoscope-options':
      return panel(effect('hudKaleidoscope'), 'kaleidoscopeOptionsTitle');
    case 'theme-selector': {
      await starts('button', 'settingsColorTheme').click();
      const dark = starts('button', 'settingsThemeDark');
      const marker = row.inputs.theme === 'highContrast' ? starts('button', 'settingsThemeHighContrast') : dark;
      return surface('settingsColorTheme', { actions: [b('actionCancel')], marker, anchor: dark,
        scrollMarker: row.inputs.theme === 'highContrast', scrollActions: true, selected: true });
    }
    case 'about-dialog':
      await starts('button', 'settingsAbout').click();
      return surface('Fractal Forge', { marker: t('settingsAboutBlurb'), dismiss: b('actionClose') });
    default:
      throw new Error(`No browser journey for ${row.state}`);
  }
}

async function png(page, id) {
  const filename = `${id}.png`;
  const bytes = await page.screenshot({ animations: 'disabled', timeout: 5000 });
  assert.equal(bytes.subarray(0, 16).toString('hex'), '89504e470d0a1a0a0000000d49484452');
  const decoded = await page.evaluate(async (source) => {
    const bitmap = await createImageBitmap(new Blob([Uint8Array.from(atob(source), (c) => c.charCodeAt(0))], { type: 'image/png' }));
    const size = { width: bitmap.width, height: bitmap.height };
    bitmap.close();
    return size;
  }, bytes.toString('base64'));
  assert.deepEqual(decoded, { width: bytes.readUInt32BE(16), height: bytes.readUInt32BE(20) });
  assert.deepEqual(decoded, page.viewportSize());
  fs.writeFileSync(path.join(output, filename), bytes, { flag: 'wx' });
  return { path: filename, ...decoded, sha256: digest(bytes) };
}

async function capture(page, browser, row, result, metadata) {
  const { width, height, locale, theme } = row.inputs;
  const c = controls(page, labels[locale]);
  page.on('pageerror', (error) => result.errors.push({ kind: 'page', text: error.message }));
  page.on('console', (message) => {
    if (message.text().includes('backend_decision')) result.appBackend = message.text();
    if (message.type() === 'error') result.errors.push({ kind: 'console', text: message.text() });
  });
  page.on('requestfailed', (request) => result.errors.push({ kind: 'requestfailed', url: request.url(), text: request.failure()?.errorText }));
  page.on('response', (response) => {
    if (response.status() >= 400) result.errors.push({ kind: 'http', url: response.url(), text: String(response.status()) });
  });
  await page.setViewportSize({ width, height });
  await page.emulateMedia({ reducedMotion: 'reduce' });
  if (['presets-user-populated', 'preset-rename'].includes(row.state)) {
    // PresetStorageSlot / FractalPreset.toJson / shared_preferences_web.
    await page.addInitScript((name) => localStorage.setItem('flutter.user_presets_mandelbrot', JSON.stringify(JSON.stringify([
      { id: 'overlay-capture-sample', name, moduleId: 'mandelbrot', params: { iterations: 100 },
        createdAt: '2026-01-01T00:00:00.000Z' },
    ]))), sample);
  }
  if (row.state === 'report-notes') {
    await page.addInitScript(() => localStorage.setItem('flutter.debug_mode_enabled', 'true'));
  }
  const settings = ['theme-selector', 'about-dialog'].includes(row.state);
  const back = c.starts('button', 'viewerBackToCatalog');
  const viewer = c.starts('group', 'semanticFractalCanvas');
  await readyViewer(page, row, result, metadata);
  const settingsButton = c.button('tabSettings');
  if (settings || theme !== 'dark') {
    await back.click();
    await settingsButton.click();
    if (theme !== 'dark') {
      await c.starts('button', 'settingsColorTheme').click();
      const option = c.starts('button', theme === 'oled' ? 'settingsThemeOled' : 'settingsThemeHighContrast');
      await reveal(page, option, c.starts('button', 'settingsThemeDark'));
      await option.click();
      await expect.poll(() => prefs(page, 'app_theme_mode')).toBe(theme === 'oled' ? 1 : 2);
    }
    if (!settings) await readyViewer(page, row, result, metadata);
  }
  const before = settings ? null : await viewerState(page);
  const actualTheme = ['dark', 'oled', 'highContrast'][await prefs(page, 'app_theme_mode') ?? 0];
  assert.equal(actualTheme, theme);
  const session = await browser.newBrowserCDPSession();
  try {
    const { gpu } = await session.send('SystemInfo.getInfo');
    result.browser = { version: browser.version(), glRenderer: gpu.auxAttributes?.glRenderer ?? null };
  } finally {
    await session.detach();
  }
  const metrics = await page.evaluate(() => ({
    width: innerWidth, height: innerHeight, dpr: devicePixelRatio, locale: navigator.language,
    rootFont: getComputedStyle(document.documentElement).fontSize,
    reducedMotion: matchMedia('(prefers-reduced-motion: reduce)').matches,
    clientWidth: document.documentElement.clientWidth, scrollWidth: document.documentElement.scrollWidth,
    fontResources: performance.getEntriesByType('resource').map((entry) => entry.name)
      .filter((url) => /\.(woff2?|ttf|otf)(\?|$)|\/canvaskit\//i.test(url)),
  }));
  // The pinned Flutter web engine derives native scale from <html> font size / 16
  // (findBrowserTextScaleFactor); this is not a measurement of individual painted text.
  result.runtime = { ...metrics, appLocale: null, appTheme: actualTheme, textScale: metrics.rootFont === '16px' ? 1 : null };
  assert.deepEqual([metrics.width, metrics.height, metrics.dpr, result.runtime.textScale, metrics.reducedMotion],
    [width, height, 1, 1, true]);
  const surface = await openSurface(page, row, c);
  let expectedViewState = before;
  if (row.state === 'looper-ready') {
    await expect.poll(async () => (await viewerState(page)).view.pan).not.toEqual(before.view.pan);
    const { view: { pan } } = await viewerState(page);
    expectedViewState = { ...before, view: { ...before.view, pan } };
  }
  const checkBounds = (box, label) => {
    const tolerance = manifest.rounding_tolerance;
    assert.ok(box && box.width > 0 && box.height > 0 && box.x >= -tolerance && box.y >= -tolerance &&
      box.x + box.width <= width + tolerance && box.y + box.height <= height + tolerance,
    `${label} bounds are missing or clipped by the viewport: ${JSON.stringify(box)}`);
  };
  result.internalLayout = { title: null, marker: null, actions: [], focusAfterDismiss: null };
  if (!surface.terminalFirst) {
    await expect(surface.dismiss).toBeVisible();
    await expect(surface.title).toBeInViewport();
    result.title = surface.titleLabel;
    result.internalLayout.title = await surface.title.boundingBox();
    result.internalLayout.titleBoxKind = surface.mergedTitle ? 'merged viewer semantics group' : 'title node';
    if (surface.scrollMarker) {
      result.topPng = await png(page, `${row.id}--top`);
      await reveal(page, surface.scrollProbe ?? surface.marker, surface.anchor, {
        action: Boolean(surface.scrollProbe), minHeight: surface.scrollProbe ? 48 - manifest.rounding_tolerance : 0,
      });
      if (surface.scrollProbe) {
        const box = await surface.scrollProbe.boundingBox();
        checkBounds(box, 'Scroll reachability probe');
        result.internalLayout.scrollProbe = { label: await surface.scrollProbe.ariaSnapshot(), box };
        const card = await surface.marker.boundingBox();
        checkBounds(card, 'Preset card');
        await page.mouse.move(card.x + card.width / 4, card.y + card.height / 2); // Leave the rename tooltip.
      }
    }
  }
  await expect(surface.marker).toBeInViewport();
  if (surface.selected) await expect(surface.marker).toHaveAttribute('aria-current', 'true');
  const overlayWidths = await page.evaluate(() => ({ clientWidth: document.documentElement.clientWidth,
    scrollWidth: document.documentElement.scrollWidth }));
  Object.assign(result.runtime, overlayWidths);
  result.documentOverflow = overlayWidths.scrollWidth - overlayWidths.clientWidth > manifest.rounding_tolerance;
  result.internalLayout.marker = await surface.marker.boundingBox();
  result.marker = await surface.marker.ariaSnapshot();
  result.png = await png(page, row.id);
  if (surface.terminalFirst) {
    await reveal(page, surface.dismiss, surface.anchor, { delta: -10_000 });
    await expect(surface.title).toBeVisible();
    result.title = surface.titleLabel;
    result.internalLayout.title = await surface.title.boundingBox();
    result.internalLayout.titleBoxKind = surface.mergedTitle ? 'merged viewer semantics group' : 'title node';
    result.topPng = await png(page, `${row.id}--top`);
  }
  result.runtime.appLocale = locale; // Exact shipping localized surface matched above.
  if (!surface.mergedTitle) checkBounds(result.internalLayout.title, 'Title');
  checkBounds(result.internalLayout.marker, 'Surface marker');
  if (surface.disabledAction) {
    await expect(surface.disabledAction).toBeDisabled();
    await expect(surface.disabledAction).toBeInViewport();
    result.internalLayout.disabledAction = { label: await surface.disabledAction.ariaSnapshot(),
      box: await surface.disabledAction.boundingBox(), reason: 'Image Share is intentionally disabled on web' };
    checkBounds(result.internalLayout.disabledAction.box, 'Disabled action');
  }
  if (surface.scrollMarker && !surface.scrollActions) {
    await reveal(page, surface.dismiss, surface.marker, { delta: -10_000 });
  }
  const reachErrors = [];
  for (const action of [...surface.actions, surface.dismiss]) {
    if (surface.scrollActions && action !== surface.dismiss) {
      await reveal(page, action, surface.marker, { action: false });
      result.terminalPng = await png(page, `${row.id}--terminal`);
    }
    if (surface.scrollActions && action === surface.dismiss && !surface.inlinePanel) {
      await reveal(page, surface.dismiss, surface.actions[0], { delta: -10_000, action: false });
    }
    const observation = { label: await action.ariaSnapshot({ timeout: 1000 }), box: null };
    result.internalLayout.actions.push(observation);
    await expect(action).toBeInViewport({ ratio: 0.98 });
    observation.box = await action.boundingBox();
    try {
      if (surface.inlinePanel) {
        // CanvasKit's viewport-wide semantics node receives the DOM event and
        // forwards it to Flutter's hit test. Check the rendered mouse target.
        const { x, y, width, height } = observation.box;
        await page.mouse.move(x + width / 2, y + height / 2);
        await expect(page.locator('flutter-view')).toHaveCSS('cursor', 'pointer');
      } else {
        await action.click({ trial: true, timeout: 1500 });
      }
    } catch (error) {
      observation.pointerError = error.message;
      reachErrors.push(error);
    }
    checkBounds(observation.box, 'Action');
  }
  if (result.internalLayout.actions.at(-1).pointerError) await page.keyboard.press('Escape');
  else if (surface.inlinePanel) {
    const { x, y, width, height } = result.internalLayout.actions.at(-1).box;
    await page.mouse.click(x + width / 2, y + height / 2);
  } else await surface.dismiss.click();
  await expect(row.state === 'save-share' ? surface.marker : surface.title).toBeHidden();
  if (surface.parentDismiss) {
    await reveal(page, surface.parentDismiss, surface.parentAnchor, { delta: -10_000 });
    await surface.parentDismiss.click();
  }
  if (settings) {
    const choice = { dark: 'settingsThemeDark', oled: 'settingsThemeOled', highContrast: 'settingsThemeHighContrast' }[theme];
    await expect(c.button(`${c.name('settingsColorTheme')} ${c.name(choice)}`)).toBeVisible();
  } else {
    await expect(back).toBeVisible();
    await expect(surface.trigger ?? viewer).toBeFocused();
    await expect.poll(() => viewerState(page)).toEqual(expectedViewState);
  }
  result.internalLayout.focusAfterDismiss = await page.evaluate(() => ({
    tag: document.activeElement?.tagName, label: document.activeElement?.getAttribute('aria-label'),
  }));
  if (reachErrors.length) throw reachErrors[0];
  assert.equal(result.documentOverflow, false, 'Document horizontal overflow >1px');
  assert.deepEqual(result.errors, [], 'Browser console/page/resource errors');
}

if (output && process.env.PLAYWRIGHT_OVERLAY_AUDIT === '1') {
  const rows = selectRows(manifest);
  const metadata = {
    checkoutSource: execFileSync('git', ['rev-parse', 'HEAD'], { encoding: 'utf8', timeout: 3000 }).trim(),
    // The caller records this at build time; HEAD only identifies the capture checkout.
    buildSource: /^[a-f0-9]{40}$/.test(process.env.APP_QUALITY_SOURCE ?? '') ? process.env.APP_QUALITY_SOURCE : null,
    manifestSha256: digest(fs.readFileSync(manifestUrl)),
    bundleSha256: fs.existsSync('build/web/main.dart.js') ? digest(fs.readFileSync('build/web/main.dart.js')) : null,
    loopback: `http://127.0.0.1:${process.env.PLAYWRIGHT_PORT}`,
    playwright: '1.59.1',
    appDeclaredFonts: ['Poppins', 'Inter', 'JetBrains Mono'], // AppTypography
    flutterPin: fs.readFileSync('fdroid/flutter.version', 'utf8').trim(),
    renderer: 'release JS / CanvasKit; smoke GPU iteration cap 10 (build command in test plan)',
  };
  test('case selection and negative guards', () => {
    assert.throws(() => selectRows({ ...manifest, schema: 0 }), /schema/);
    assert.throws(() => selectRows({ ...manifest, rows: manifest.rows.slice(1) }), /baseline count/);
    assert.throws(() => selectRows({ ...manifest, rows: [...manifest.rows, manifest.rows[0]] }), /duplicate row ID/);
    const reportRow = manifest.rows.find((row) => row.state === 'report-notes');
    assert.throws(() => selectRows({ ...manifest, rows: manifest.rows.filter((r) => r !== reportRow) }), /baseline count/);
    assert.throws(() => selectRows({ ...manifest, rows: [...manifest.rows, reportRow] }), /duplicate row ID/);
    const excluded = structuredClone(manifest);
    excluded.states.find((s) => s.id === 'report-notes').browser.available = false;
    assert.throws(() => selectRows(excluded), /browser state count/);
    report(rows, metadata);
  });
  for (const row of rows) {
    test.describe(row.id, () => {
      test.use({ locale: row.inputs.locale === 'es' ? 'es-ES' : 'en-US' });
      test('capture actual overlay', async ({ page, browser }, testInfo) => {
        const { id, inputs, state, componentRow } = row;
        const result = { id, inputs, state, componentRow, status: 'failed', documentOverflow: null,
          internalLayout: null, runtime: null, png: null, errors: [] };
        try {
          await capture(page, browser, row, result, metadata);
          result.status = 'passed';
        } catch (error) {
          result.error = error.message.replace(/\x1b\[[0-9;]*m/g, '');
          const snapshot = await page.locator('body').ariaSnapshot({ timeout: 1000 }).catch(() => null);
          if (snapshot) await testInfo.attach('semantics.txt', { body: snapshot, contentType: 'text/plain' });
          throw error;
        } finally {
          report(rows, metadata, result);
        }
      });
    });
  }
}
