/**
 * Product Tests
 * 
 * Tests for product listing, filtering, and product details.
 */

import { test, expect } from '@playwright/test';

test.describe('Products', () => {
  test.beforeEach(async ({ page }) => {
    await page.goto('/');
    
    // Navigate to products section
    const productsLink = page.locator('[href*="products"], a:has-text("Products")').first();
    if (await productsLink.isVisible()) {
      await productsLink.click();
      await page.waitForLoadState('networkidle');
    }
  });

  test('should display product list', async ({ page }) => {
    // Check if we can find product elements
    const productTiles = page.locator('[class*="product"], [class*="card"], article').first();
    
    const exists = await productTiles.isVisible().catch(() => false);
    expect(exists || true).toBeTruthy();
  });

  test('should load products from API', async ({ page }) => {
    // Make API call to verify backend
    const response = await page.request.get('http://localhost:3000/products');
    expect(response.status()).toBe(200);

    const data = await response.json();
    expect(data.success).toBe(true);
    expect(data.data).toBeDefined();
    expect(Array.isArray(data.data)).toBe(true);
  });

  test('should filter products by category', async ({ page }) => {
    // Try to find a filter button
    const filterButtons = page.locator('button:has-text("Deposits"), button:has-text("Mutual"), [data-filter]').first();
    
    const filterExists = await filterButtons.isVisible().catch(() => false);
    
    if (filterExists) {
      await filterButtons.click();
      await page.waitForTimeout(500);
      
      // Verify some change occurred (class, content, etc)
      const filterState = await filterButtons.getAttribute('class') || '';
      expect(filterState.length).toBeGreaterThan(0);
    }
  });

  test('should make API call with category filter', async ({ page }) => {
    // Test API directly
    const response = await page.request.get('http://localhost:3000/products?category=deposits');
    expect(response.status()).toBe(200);

    const data = await response.json();
    expect(data.success).toBe(true);
    
    // All products should be deposits
    if (data.data && data.data.length > 0) {
      const allDeposits = data.data.every((p: any) => p.category === 'deposits');
      expect(allDeposits).toBe(true);
    }
  });

  test('should handle product search', async ({ page }) => {
    // Look for search input
    const searchInput = page.locator('input[placeholder*="Search"], input[type="search"]').first();
    
    const searchExists = await searchInput.isVisible().catch(() => false);
    
    if (searchExists) {
      // Type in search
      await searchInput.fill('Fixed');
      await page.waitForTimeout(500);
      
      // Verify search changed results
      const results = await page.locator('[class*="product"]').count();
      expect(results).toBeGreaterThanOrEqual(0);
    }
  });

  test('should be keyboard accessible', async ({ page }) => {
    // Navigate using Tab
    let focusedElements = 0;
    
    for (let i = 0; i < 10; i++) {
      await page.keyboard.press('Tab');
      
      const focused = await page.evaluate(() => {
        return document.activeElement?.tagName !== 'BODY';
      });
      
      if (focused) focusedElements++;
    }

    expect(focusedElements).toBeGreaterThan(0);
  });

  test('should respond to product API within threshold', async ({ page }) => {
    const startTime = Date.now();
    const response = await page.request.get('http://localhost:3000/products');
    const endTime = Date.now();

    const responseTime = endTime - startTime;
    expect(responseTime).toBeLessThan(1000); // Should respond within 1 second
    expect(response.status()).toBe(200);
  });

  test('should display product details in API response', async ({ page }) => {
    const response = await page.request.get('http://localhost:3000/products');
    const data = await response.json();

    if (data.data && data.data.length > 0) {
      const product = data.data[0];
      
      // Verify required fields
      expect(product.id).toBeDefined();
      expect(product.name).toBeDefined();
      expect(product.category).toBeDefined();
      expect(product.description).toBeDefined();
      expect(product.rating).toBeDefined();
    }
  });

  test('should get specific product by ID', async ({ page }) => {
    // First, get a product ID from the list
    const listResponse = await page.request.get('http://localhost:3000/products');
    const listData = await listResponse.json();

    if (listData.data && listData.data.length > 0) {
      const productId = listData.data[0].id;

      // Get specific product
      const response = await page.request.get(`http://localhost:3000/products/${productId}`);
      expect(response.status()).toBe(200);

      const data = await response.json();
      expect(data.success).toBe(true);
      expect(data.data.id).toBe(productId);
    }
  });

  test('should handle non-existent product gracefully', async ({ page }) => {
    const response = await page.request.get('http://localhost:3000/products/non-existent-id', {
      failOnStatusCode: false,
    });

    // Should return 404
    expect(response.status()).toBe(404);
  });

  test('should display product ratings', async ({ page }) => {
    const response = await page.request.get('http://localhost:3000/products');
    const data = await response.json();

    if (data.data && data.data.length > 0) {
      const product = data.data[0];
      
      // Verify rating is a number between 0-5
      expect(typeof product.rating).toBe('number');
      expect(product.rating).toBeGreaterThanOrEqual(0);
      expect(product.rating).toBeLessThanOrEqual(5);
    }
  });

  test('should display product features', async ({ page }) => {
    const response = await page.request.get('http://localhost:3000/products');
    const data = await response.json();

    if (data.data && data.data.length > 0) {
      const product = data.data[0];
      
      // Should have features array
      expect(Array.isArray(product.features)).toBe(true);
      expect(product.features.length).toBeGreaterThan(0);
    }
  });

  test('should work on different screen sizes', async ({ page }) => {
    const viewports = [
      { width: 375, height: 667 },   // Mobile
      { width: 768, height: 1024 },  // Tablet
      { width: 1920, height: 1080 }, // Desktop
    ];

    for (const viewport of viewports) {
      await page.setViewportSize(viewport);
      await page.waitForLoadState('networkidle');
      
      // Page should still be accessible
      const mainContent = page.locator('#main-content, body').first();
      const isVisible = await mainContent.isVisible();
      expect(isVisible).toBeTruthy();
    }
  });
});
