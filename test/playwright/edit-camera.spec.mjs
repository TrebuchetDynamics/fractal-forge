import { test, expect } from 'playwright/test';

test('repeated Edit taps preserve an off-center Mandelbrot view after reload', async ({ page }) => {
  const key = 'flutter.viewer_session_v1';
  const view = { pan: [-0.747, 0.1], zoom: 12, rotation: [0, 0, 0] };
  const params = { iterations: 350, bailout: 4, colorScheme: 17 };
  await page.addInitScript(({ key, view, params }) => {
    if (!localStorage.getItem(key)) {
      const seed = {
        schemaVersion: 1, moduleId: 'mandelbrot', view, params,
        transparentBackground: false, rotationLocked: false,
        glowEnabled: false, glowSigma: 1, glowIntensity: 0.35,
        fluidModeEnabled: false, fluidStrength: 1,
        kaleidoscopeEnabled: false, kaleidoscopeSectors: 6,
        kaleidoscopeMirror: false, kaleidoscopeRotation: 0, kaleidoscopeMirrorMode: 0,
        controlsVisible: false, fullscreenUnobtrusive: false, viewerActive: true,
      };
      localStorage.setItem(key, JSON.stringify(JSON.stringify(seed)));
    }
  }, { key, view, params });
  const saved = () => page.evaluate((key) => JSON.parse(JSON.parse(localStorage.getItem(key))), key);
  await page.goto('/');
  const enable = page.getByRole('button', { name: /enable accessibility/i });
  await expect(enable).toBeVisible({ timeout: 30_000 });
  await page.evaluate(() => document.querySelector('flt-semantics-placeholder').click());
  const edit = page.getByRole('button', { name: /^Randomize parameters\. Long press for controls/i });
  await expect(edit).toBeVisible();
  for (let i = 0; i < 3; i++) {
    const before = await saved();
    await edit.click();
    // Wait for the debounced save, including a possible camera-only regression.
    await expect.poll(saved).not.toEqual(before);
    const state = await saved();
    expect(state.view).toEqual(view);
    expect([state.params.iterations, state.params.bailout]).not.toEqual([
      before.params.iterations, before.params.bailout,
    ]);
    expect(state.params.colorScheme).toBe(params.colorScheme);
  }
  const edited = await saved();
  await page.reload();
  await expect(enable).toBeVisible({ timeout: 30_000 });
  await page.evaluate(() => document.querySelector('flt-semantics-placeholder').click());
  await expect(edit).toBeVisible();
  expect((await saved()).view).toEqual(view);
  expect((await saved()).params).toEqual(edited.params);
});
