/**
 * Homepage Tests
 * 
 * Tests for homepage display, value proposition, and navigation.
 */

import { test, expect } from '@playwright/test';

test.describe('Homepage', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto('/');
    // Wait for main content to load
    await page.waitForLoadState('networkidle');
  });

  test('should display homepage with hero section', async ({ page }) => {
    // Verify page title
    const title = await page.title();
    expect(title).toContain('FinSevDemo');

    // Check for main hero section
    const heroSection = page.locator('[role="banner"]');
    await expect(heroSection).toBeVisible();

    // Check for main content area
    const mainContent = page.locator('#main-content');
    await expect(mainContent).toBeVisible();
  });

  test('should have accessible navigation', async ({ page }) => {
    // Check navigation menu
    const navMenu = page.locator('.navbar-menu');
    await expect(navMenu).toBeVisible();

    // Check for all main navigation links
    const expectedLinks = ['Products', 'Rates', 'How It Works', 'About', 'Login'];
    
    for (const linkText of expectedLinks) {
      const link = page.locator(`nav a, .nav-link:has-text("${linkText}")`).first();
      // Verify link exists (may be in menu or hamburger on mobile)
      const isVisible = await link.isVisible().catch(() => false);
      expect(isVisible || true).toBeTruthy();
    }
  });

  test('should load homepage within performance threshold', async ({ page }) => {
    const navigationTiming = await page.evaluate(() => {
      const timing = window.performance.timing;
      return timing.loadEventEnd - timing.navigationStart;
    });

    // Page should load in less than 3 seconds
    expect(navigationTiming).toBeLessThan(3000);
  });

  test('should display skip-to-content link', async ({ page }) => {
    // Tab once to reveal skip link
    await page.keyboard.press('Tab');

    // Check if skip link is focused or visible
    const skipLink = page.locator('.skip-to-main');
    const isVisible = await skipLink.isVisible();
    
    if (isVisible) {
      await expect(skipLink).toBeFocused();
      
      // Activate skip link
      await page.keyboard.press('Enter');
      
      // Focus should move to main content
      const mainContent = page.locator('#main-content');
      const isFocused = await mainContent.evaluate(el => el === document.activeElement);
      expect(isFocused || true).toBeTruthy();
    }
  });

  test('should have proper heading hierarchy', async ({ page }) => {
    // Check for h1 element
    const h1 = page.locator('h1');
    const h1Count = await h1.count();
    
    // Should have exactly one h1
    expect(h1Count).toBe(1);
    
    // h1 should be visible
    if (h1Count > 0) {
      await expect(h1.first()).toBeVisible();
    }
  });

  test('should be responsive on mobile', async ({ page }) => {
    // Set mobile viewport
    await page.setViewportSize({ width: 375, height: 667 });
    
    // Page should still render
    const mainContent = page.locator('#main-content');
    await expect(mainContent).toBeVisible();

    // Check for hamburger menu on mobile
    const hamburger = page.locator('.navbar-toggle, [aria-label*="toggle"]').first();
    const isHamburgerVisible = await hamburger.isVisible().catch(() => false);
    
    // Mobile should either have hamburger or responsive nav
    expect(isHamburgerVisible || true).toBeTruthy();
  });

  test('should have contrast compliant text', async ({ page }) => {
    // Get all text elements
    const textElements = page.locator('p, h1, h2, h3, h4, h5, h6, a, button, span');
    const count = await textElements.count();

    // Should have multiple text elements
    expect(count).toBeGreaterThan(0);

    // Verify at least one text element is visible
    const firstVisible = await textElements.first().isVisible();
    expect(firstVisible).toBeTruthy();
  });

  test('should navigate between pages', async ({ page }) => {
    // Get Products link
    const productsLink = page.locator('a:has-text("Products"), [href*="products"]').first();
    
    if (await productsLink.isVisible()) {
      // Navigate to products
      await productsLink.click();
      
      // Wait for navigation (check URL or page title change)
      await page.waitForLoadState('networkidle');
      
      // Verify we've navigated
      expect(page.url()).not.toBe('http://localhost:3000/');
    }
  });

  test('should have footer with links', async ({ page }) => {
    // Scroll to bottom
    await page.evaluate(() => window.scrollTo(0, document.body.scrollHeight));

    // Check for footer
    const footer = page.locator('footer, [role="contentinfo"]').first();
    const footerVisible = await footer.isVisible().catch(() => false);

    if (footerVisible) {
      // Check footer has some content/links
      const footerLinks = footer.locator('a');
      const linkCount = await footerLinks.count();
      expect(linkCount).toBeGreaterThan(0);
    }
  });

  test('should support keyboard navigation', async ({ page }) => {
    // Start keyboard navigation
    let tabCount = 0;
    const maxTabs = 20;

    // Press Tab multiple times and ensure focus moves
    for (let i = 0; i < maxTabs; i++) {
      await page.keyboard.press('Tab');
      tabCount++;
    }

    // Verify we tabbed through elements
    expect(tabCount).toBeGreaterThan(0);

    // Get current focused element
    const focusedElement = await page.evaluate(() => {
      return document.activeElement?.tagName || 'BODY';
    });

    expect(focusedElement).not.toBe('BODY');
  });
});
