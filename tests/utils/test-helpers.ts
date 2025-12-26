/**
 * Playwright Test Utilities & Fixtures
 * 
 * Shared utilities and helpers for tests
 */

import { Page, expect } from '@playwright/test';

/**
 * Check if an element has visible focus indicator
 */
export async function hasFocusIndicator(page: Page, selector: string): Promise<boolean> {
  return page.evaluate(({ selector: sel }) => {
    const element = document.querySelector(sel) as HTMLElement;
    if (!element) return false;

    const style = window.getComputedStyle(element);
    const outline = style.outline;
    const boxShadow = style.boxShadow;
    const border = style.border;

    return (outline && outline !== 'none') || 
           (boxShadow && boxShadow !== 'none') ||
           (border && border !== 'none');
  }, { selector });
}

/**
 * Measure API response time
 */
export async function measureAPIResponseTime(
  page: Page,
  method: 'GET' | 'POST',
  url: string,
  data?: any
): Promise<number> {
  const startTime = Date.now();

  if (method === 'GET') {
    await page.request.get(url);
  } else {
    await page.request.post(url, { data });
  }

  return Date.now() - startTime;
}

/**
 * Check contrast ratio between two colors (simplified)
 */
export function getLuminance(r: number, g: number, b: number): number {
  const [rs, gs, bs] = [r, g, b].map(x => {
    x = x / 255;
    return x <= 0.03928 ? x / 12.92 : Math.pow((x + 0.055) / 1.055, 2.4);
  });
  return 0.2126 * rs + 0.7152 * gs + 0.0722 * bs;
}

export function getContrastRatio(rgb1: string, rgb2: string): number {
  const parseRGB = (rgb: string) => {
    const match = rgb.match(/\\d+/g);
    return match ? match.map(Number) : [0, 0, 0];
  };

  const [r1, g1, b1] = parseRGB(rgb1);
  const [r2, g2, b2] = parseRGB(rgb2);

  const lum1 = getLuminance(r1, g1, b1);
  const lum2 = getLuminance(r2, g2, b2);

  const lighter = Math.max(lum1, lum2);
  const darker = Math.min(lum1, lum2);

  return (lighter + 0.05) / (darker + 0.05);
}

/**
 * Get all clickable elements on page
 */
export async function getClickableElements(page: Page): Promise<string[]> {
  return page.evaluate(() => {
    const clickable = document.querySelectorAll(
      'a, button, input[type="button"], input[type="submit"], [role="button"], [role="link"]'
    );
    return Array.from(clickable).map(el => el.textContent || el.getAttribute('aria-label') || 'unlabeled');
  });
}

/**
 * Check page accessibility score using basic criteria
 */
export async function getBasicAccessibilityScore(page: Page): Promise<number> {
  const checks = {
    hasH1: await page.locator('h1').count().then(c => c === 1),
    hasLang: await page.locator('html').getAttribute('lang').then(l => !!l),
    hasMain: await page.locator('main, [role="main"]').isVisible().catch(() => false),
    hasNav: await page.locator('nav, [role="navigation"]').isVisible().catch(() => false),
    hasKeyboardNav: false,
  };

  // Test keyboard navigation
  await page.keyboard.press('Tab');
  const focused = await page.evaluate(() => document.activeElement?.tagName !== 'BODY');
  checks.hasKeyboardNav = focused;

  const passCount = Object.values(checks).filter(Boolean).length;
  return (passCount / Object.keys(checks).length) * 100;
}

/**
 * Verify API response matches expected schema
 */
export async function verifyAPISchema(
  page: Page,
  endpoint: string,
  expectedFields: string[]
): Promise<boolean> {
  const response = await page.request.get(endpoint);
  const data = await response.json();

  if (!Array.isArray(data.data)) {
    return expectedFields.every(field => field in data);
  }

  return data.data.length === 0 || 
         expectedFields.every(field => field in data.data[0]);
}

/**
 * Measure page load metrics
 */
export async function getPageMetrics(page: Page) {
  return page.evaluate(() => {
    const timing = performance.timing;
    const navigation = performance.navigation;

    return {
      navigationStart: timing.navigationStart,
      responseEnd: timing.responseEnd,
      domInteractive: timing.domInteractive,
      loadEventEnd: timing.loadEventEnd,
      pageLoadTime: timing.loadEventEnd - timing.navigationStart,
      domReadyTime: timing.domInteractive - timing.navigationStart,
      type: navigation.type,
    };
  });
}

export default {
  hasFocusIndicator,
  measureAPIResponseTime,
  getClickableElements,
  getBasicAccessibilityScore,
  verifyAPISchema,
  getPageMetrics,
};
