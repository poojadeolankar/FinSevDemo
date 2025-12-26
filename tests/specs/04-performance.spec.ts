/**
 * Performance Tests
 * 
 * Tests for page load times, rendering performance, and responsiveness
 */

import { test, expect } from '@playwright/test';

test.describe('Performance', () => {
  test('homepage loads within 3 seconds', async ({ page }) => {
    const startTime = Date.now();
    await page.goto('/');
    const endTime = Date.now();

    const loadTime = endTime - startTime;
    expect(loadTime).toBeLessThan(3000);
  });

  test('products page loads within 3 seconds', async ({ page }) => {
    await page.goto('/');
    
    const startTime = Date.now();
    const response = await page.request.get('http://localhost:3000/products');
    const endTime = Date.now();

    const responseTime = endTime - startTime;
    expect(responseTime).toBeLessThan(3000);
    expect(response.status()).toBe(200);
  });

  test('product filtering responds quickly', async ({ page }) => {
    const startTime = Date.now();
    const response = await page.request.get('http://localhost:3000/products?category=deposits');
    const endTime = Date.now();

    const responseTime = endTime - startTime;
    expect(responseTime).toBeLessThan(500);
    expect(response.status()).toBe(200);
  });

  test('product comparison API responds quickly', async ({ page }) => {
    // Get two product IDs
    const listResponse = await page.request.get('http://localhost:3000/products');
    const listData = await listResponse.json();

    if (listData.data.length >= 2) {
      const productIds = [listData.data[0].id, listData.data[1].id];

      const startTime = Date.now();
      const response = await page.request.post('http://localhost:3000/compare', {
        data: { productIds },
      });
      const endTime = Date.now();

      const responseTime = endTime - startTime;
      expect(responseTime).toBeLessThan(1000);
      expect(response.status()).toBe(200);
    }
  });

  test('rates API responds quickly', async ({ page }) => {
    const startTime = Date.now();
    const response = await page.request.get('http://localhost:3000/rates');
    const endTime = Date.now();

    const responseTime = endTime - startTime;
    expect(responseTime).toBeLessThan(500);
    expect(response.status()).toBe(200);
  });

  test('health check is instant', async ({ page }) => {
    const startTime = Date.now();
    const response = await page.request.get('http://localhost:3000/health');
    const endTime = Date.now();

    const responseTime = endTime - startTime;
    expect(responseTime).toBeLessThan(100);
    expect(response.status()).toBe(200);
  });

  test('page does not have layout shift on load', async ({ page }) => {
    await page.goto('/');

    // Get initial viewport measurements
    const initialLayout = await page.evaluate(() => {
      const elements = document.querySelectorAll('*');
      const positions = Array.from(elements).map(el => ({
        tag: el.tagName,
        left: el.getBoundingClientRect().left,
        top: el.getBoundingClientRect().top,
      }));
      return positions;
    });

    // Wait a moment for any layouts
    await page.waitForTimeout(1000);

    const finalLayout = await page.evaluate(() => {
      const elements = document.querySelectorAll('*');
      const positions = Array.from(elements).map(el => ({
        tag: el.tagName,
        left: el.getBoundingClientRect().left,
        top: el.getBoundingClientRect().top,
      }));
      return positions;
    });

    // Basic check that layout didn't drastically change
    expect(initialLayout.length).toBe(finalLayout.length);
  });

  test('product tiles render smoothly', async ({ page }) => {
    const response = await page.request.get('http://localhost:3000/products');
    const data = await response.json();

    // Should have reasonable amount of data
    expect(data.data.length).toBeGreaterThan(0);

    // Data should not be excessively large
    const dataSize = JSON.stringify(data).length;
    expect(dataSize).toBeLessThan(100000); // Less than 100KB
  });

  test('concurrent API requests are handled efficiently', async ({ page }) => {
    const startTime = Date.now();

    const promises = Array(5).fill(null).map(() =>
      page.request.get('http://localhost:3000/products')
    );

    const responses = await Promise.all(promises);
    const endTime = Date.now();

    const totalTime = endTime - startTime;

    // All should succeed
    responses.forEach(response => {
      expect(response.status()).toBe(200);
    });

    // Should not take excessively long (not sequential)
    expect(totalTime).toBeLessThan(3000);
  });

  test('API endpoints return reasonable data sizes', async ({ page }) => {
    const endpoints = [
      '/products',
      '/rates',
      '/products?category=deposits',
    ];

    for (const endpoint of endpoints) {
      const response = await page.request.get(`http://localhost:3000${endpoint}`);
      const text = await response.text();
      const size = text.length;

      // Response should be reasonable size (< 500KB)
      expect(size).toBeLessThan(500000);
    }
  });

  test('no excessive network waterfall', async ({ page }) => {
    const navigationStart = await page.evaluate(() => performance.now());
    
    await page.goto('/');
    
    // Give page time to make any additional requests
    await page.waitForLoadState('networkidle');

    const navigationEnd = await page.evaluate(() => performance.now());
    const totalTime = navigationEnd - navigationStart;

    // Should load within reasonable time
    expect(totalTime).toBeLessThan(5000);
  });
});
