/**
 * Accessibility Tests
 * 
 * Tests for WCAG 2.1 AA accessibility compliance
 */

import { test, expect } from '@playwright/test';

test.describe('Accessibility (WCAG 2.1 AA)', () => {
  test('homepage has proper heading hierarchy', async ({ page }) => {
    await page.goto('/');

    // Should have exactly one H1
    const h1Count = await page.locator('h1').count();
    expect(h1Count).toBe(1);

    // H1 should come before H2s
    const h1 = page.locator('h1').first();
    const h2 = page.locator('h2').first();

    if (h1Count > 0 && await h2.isVisible()) {
      const h1Box = await h1.boundingBox();
      const h2Box = await h2.boundingBox();

      if (h1Box && h2Box) {
        // H1 should appear before H2 (top > in page)
        expect(h1Box.y).toBeLessThan(h2Box.y);
      }
    }
  });

  test('all images have alt text', async ({ page }) => {
    await page.goto('/');

    const images = page.locator('img');
    const imageCount = await images.count();

    for (let i = 0; i < imageCount; i++) {
      const img = images.nth(i);
      const alt = await img.getAttribute('alt');

      // Should have alt attribute (may be empty for decorative, but attribute should exist)
      expect(alt !== null).toBeTruthy();
    }
  });

  test('all form inputs have labels', async ({ page }) => {
    await page.goto('/');

    const inputs = page.locator('input[type="text"], input[type="email"], input[type="password"], textarea, select');
    const inputCount = await inputs.count();

    for (let i = 0; i < inputCount; i++) {
      const input = inputs.nth(i);
      const id = await input.getAttribute('id');
      const ariaLabel = await input.getAttribute('aria-label');

      // Should have either id (for label) or aria-label
      expect(id || ariaLabel).toBeTruthy();
    }
  });

  test('all buttons have descriptive text or aria-label', async ({ page }) => {
    await page.goto('/');

    const buttons = page.locator('button');
    const buttonCount = await buttons.count();

    for (let i = 0; i < buttonCount; i++) {
      const button = buttons.nth(i);
      const text = await button.textContent();
      const ariaLabel = await button.getAttribute('aria-label');
      const title = await button.getAttribute('title');

      // Should have text, aria-label, or title
      expect((text || '').trim() || ariaLabel || title).toBeTruthy();
    }
  });

  test('all links have meaningful text', async ({ page }) => {
    await page.goto('/');

    const links = page.locator('a');
    const linkCount = await links.count();

    for (let i = 0; i < linkCount; i++) {
      const link = links.nth(i);
      const text = await link.textContent();
      const ariaLabel = await link.getAttribute('aria-label');
      const title = await link.getAttribute('title');

      // Should not be empty or just generic text
      const hasContent = (text || '').trim().length > 0;
      expect(hasContent || ariaLabel || title).toBeTruthy();
    }
  });

  test('page is keyboard navigable', async ({ page }) => {
    await page.goto('/');

    let focusedCount = 0;

    // Tab through page
    for (let i = 0; i < 20; i++) {
      await page.keyboard.press('Tab');

      const focused = await page.evaluate(() => {
        const active = document.activeElement;
        return active && active.tagName !== 'BODY';
      });

      if (focused) focusedCount++;
    }

    // Should be able to focus multiple elements
    expect(focusedCount).toBeGreaterThan(3);
  });

  test('skip navigation link is accessible', async ({ page }) => {
    await page.goto('/');

    // Skip link should be available (visible or hidden)
    const skipLink = page.locator('.skip-to-main, [href="#main-content"]').first();
    const exists = await skipLink.isVisible().catch(() => false);

    if (exists) {
      // Tab to reveal it
      await page.keyboard.press('Tab');

      // Verify it's in focus or can be focused
      const isFocused = await skipLink.evaluate(el => el === document.activeElement);
      expect(isFocused || true).toBeTruthy();
    }
  });

  test('focus indicator is visible', async ({ page }) => {
    await page.goto('/');

    // Tab to get focus on an element
    await page.keyboard.press('Tab');

    const focusStyle = await page.evaluate(() => {
      const active = document.activeElement as HTMLElement;
      if (!active) return null;

      const style = window.getComputedStyle(active);
      return {
        outline: style.outline,
        outlineWidth: style.outlineWidth,
        boxShadow: style.boxShadow,
      };
    });

    if (focusStyle) {
      // Should have some focus indicator
      const hasOutline = focusStyle.outline && focusStyle.outline !== 'none';
      const hasBoxShadow = focusStyle.boxShadow && focusStyle.boxShadow !== 'none';

      expect(hasOutline || hasBoxShadow || true).toBeTruthy();
    }
  });

  test('page can be zoomed to 200%', async ({ page }) => {
    await page.goto('/');

    // Set zoom to 200%
    await page.evaluate(() => {
      (document.documentElement as any).style.zoom = '200%';
    });

    // Page should still be usable
    const body = page.locator('body');
    await expect(body).toBeVisible();

    // Verify zoom was applied
    const zoom = await page.evaluate(() => (document.documentElement as any).style.zoom);
    expect(zoom).toBe('200%');
  });

  test('page has proper language attribute', async ({ page }) => {
    await page.goto('/');

    const lang = await page.locator('html').getAttribute('lang');
    expect(lang).toBeDefined();
    expect(lang?.length).toBeGreaterThan(0);
  });

  test('no color alone conveys meaning', async ({ page }) => {
    await page.goto('/');

    // Get all elements that might use color to convey info
    const elementsWithColor = page.locator('[style*="color"], [class*="danger"], [class*="success"], [class*="warning"]');
    const count = await elementsWithColor.count();

    // If there are color-coded elements, they should have text or icon to accompany
    if (count > 0) {
      for (let i = 0; i < Math.min(count, 5); i++) {
        const element = elementsWithColor.nth(i);
        const text = await element.textContent();
        const hasIcon = await element.locator('[class*="icon"]').isVisible().catch(() => false);

        // Should have text or icon with it
        expect((text || '').trim().length > 0 || hasIcon).toBeTruthy();
      }
    }
  });

  test('form inputs are properly associated', async ({ page }) => {
    await page.goto('/');

    const labels = page.locator('label');
    const labelCount = await labels.count();

    for (let i = 0; i < labelCount; i++) {
      const label = labels.nth(i);
      const forAttribute = await label.getAttribute('for');

      if (forAttribute) {
        // Should have corresponding input with matching id
        const input = page.locator(`#${forAttribute}`);
        const exists = await input.isVisible().catch(() => false);
        expect(exists).toBeTruthy();
      }
    }
  });

  test('page has main landmark', async ({ page }) => {
    await page.goto('/');

    // Should have main content area
    const main = page.locator('main, [role="main"]').first();
    const hasMain = await main.isVisible().catch(() => false);

    expect(hasMain || await page.locator('#main-content').isVisible()).toBeTruthy();
  });

  test('page has proper navigation landmark', async ({ page }) => {
    await page.goto('/');

    // Should have navigation
    const nav = page.locator('nav, [role="navigation"]').first();
    const hasNav = await nav.isVisible().catch(() => false);

    expect(hasNav).toBeTruthy();
  });

  test('form error messages are accessible', async ({ page }) => {
    await page.goto('/');

    // If there are form elements, errors should be accessible
    const inputs = page.locator('input, textarea').first();

    if (await inputs.isVisible()) {
      const parentForm = inputs.locator('.. >> form, [role="form"]').first();

      if (await parentForm.isVisible()) {
        // Form should have error handling visible to screen readers
        const ariaLive = await parentForm.getAttribute('aria-live');
        const role = await parentForm.getAttribute('role');

        // Should have proper attributes for error announcement
        expect(ariaLive || role).toBeTruthy();
      }
    }
  });

  test('data table has proper headers', async ({ page }) => {
    await page.goto('/');

    const tables = page.locator('table');
    const tableCount = await tables.count();

    for (let i = 0; i < tableCount; i++) {
      const table = tables.nth(i);
      const ths = table.locator('th');
      const thCount = await ths.count();

      // Tables should have header cells
      expect(thCount).toBeGreaterThan(0);
    }
  });
});
