import { expect } from 'playwright/test';

// Scroll the painted Flutter strip, not its accessibility DOM mirror. Keep
// the cross-axis coordinate from before scrolling (CanvasKit can offset it).
export async function holdViewerTool(page, tool) {
  const { width, height } = page.viewportSize();
  const rail = width > height && height < 500;
  await expect(tool).toBeVisible();
  const initial = await tool.boundingBox();
  const x = initial.x + initial.width / 2;
  const y = rail ? initial.y + initial.height / 2 : height - 16 - initial.height / 2;
  if (rail ? y > height - 16 : x > width - 16) {
    await page.mouse.move(rail ? x : width / 2, rail ? height - 40 : y);
    await page.mouse.wheel(rail ? 0 : 1200, rail ? 1200 : 0);
  }
  await expect.poll(async () => {
    const box = await tool.boundingBox();
    return rail ? box.y + box.height : box.x + box.width;
  }).toBeLessThanOrEqual(rail ? height : width);
  const bounds = await tool.boundingBox();
  await page.mouse.click(rail ? x : bounds.x + bounds.width / 2,
    rail ? bounds.y + bounds.height / 2 : y, { delay: 1200 });
}

export async function nextViewerPalette(page) {
  await holdViewerTool(page, page.getByRole('button', { name: /^Randomize palette\./i }));
  // The action can be below the scroll fold on a phone.
  await page.getByRole('button', { name: 'Next palette', exact: true }).press('Enter');
  await page.getByRole('button', { name: 'Close', exact: true }).click();
}

export async function selectLoop(page, name) {
  const loop = page.getByRole('checkbox', { name, exact: true });
  await expect(loop).toBeInViewport();
  await expect(loop).not.toBeChecked();
  // The Flutter scrollable's semantics node covers the painted chip.
  const box = await loop.boundingBox();
  await page.mouse.click(box.x + box.width / 2, box.y + box.height / 2);
  await expect(loop).toBeChecked();
}
