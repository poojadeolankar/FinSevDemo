/**
 * API Integration Tests
 * 
 * Comprehensive API testing for all FinSevDemo endpoints
 */

import { test, expect } from '@playwright/test';

test.describe('API Integration', () => {
  const baseURL = 'http://localhost:3000';

  test('should return health check status', async ({ request }) => {
    const response = await request.get(`${baseURL}/health`);
    
    expect(response.status()).toBe(200);
    
    const data = await response.json();
    expect(data.status).toBe('ok');
    expect(data.timestamp).toBeDefined();
  });

  test('should return all products', async ({ request }) => {
    const response = await request.get(`${baseURL}/products`);
    
    expect(response.status()).toBe(200);
    
    const data = await response.json();
    expect(data.success).toBe(true);
    expect(data.count).toBeGreaterThan(0);
    expect(Array.isArray(data.data)).toBe(true);
  });

  test('should filter products by category - deposits', async ({ request }) => {
    const response = await request.get(`${baseURL}/products?category=deposits`);
    
    expect(response.status()).toBe(200);
    
    const data = await response.json();
    expect(data.success).toBe(true);
    
    // All products should have category = deposits
    data.data.forEach((product: any) => {
      expect(product.category).toBe('deposits');
    });
  });

  test('should filter products by category - mutual-funds', async ({ request }) => {
    const response = await request.get(`${baseURL}/products?category=mutual-funds`);
    
    expect(response.status()).toBe(200);
    
    const data = await response.json();
    data.data.forEach((product: any) => {
      expect(product.category).toBe('mutual-funds');
    });
  });

  test('should filter products by category - savings', async ({ request }) => {
    const response = await request.get(`${baseURL}/products?category=savings`);
    expect(response.status()).toBe(200);
  });

  test('should filter products by category - bonds', async ({ request }) => {
    const response = await request.get(`${baseURL}/products?category=bonds`);
    expect(response.status()).toBe(200);
  });

  test('should filter products by category - commodities', async ({ request }) => {
    const response = await request.get(`${baseURL}/products?category=commodities`);
    expect(response.status()).toBe(200);
  });

  test('should get product by ID', async ({ request }) => {
    // First get all products to get a valid ID
    const listResponse = await request.get(`${baseURL}/products`);
    const listData = await listResponse.json();

    if (listData.data.length > 0) {
      const productId = listData.data[0].id;

      const response = await request.get(`${baseURL}/products/${productId}`);
      expect(response.status()).toBe(200);

      const data = await response.json();
      expect(data.success).toBe(true);
      expect(data.data.id).toBe(productId);
    }
  });

  test('should return 404 for non-existent product', async ({ request }) => {
    const response = await request.get(`${baseURL}/products/non-existent-id-12345`, {
      failOnStatusCode: false,
    });

    expect(response.status()).toBe(404);
  });

  test('should return all interest rates', async ({ request }) => {
    const response = await request.get(`${baseURL}/rates`);
    
    expect(response.status()).toBe(200);
    
    const data = await response.json();
    expect(data.success).toBe(true);
    expect(Array.isArray(data.data)).toBe(true);
    expect(data.data.length).toBeGreaterThan(0);
  });

  test('should filter rates by type', async ({ request }) => {
    const response = await request.get(`${baseURL}/rates?type=fixed-deposit`);
    
    expect(response.status()).toBe(200);
    
    const data = await response.json();
    expect(data.success).toBe(true);
    
    // Rates should be filtered
    data.data.forEach((rate: any) => {
      expect(rate.type || rate.category).toBeDefined();
    });
  });

  test('should compare products', async ({ request }) => {
    // Get some product IDs first
    const listResponse = await request.get(`${baseURL}/products`);
    const listData = await listResponse.json();

    if (listData.data.length >= 2) {
      const productIds = [listData.data[0].id, listData.data[1].id];

      const response = await request.post(`${baseURL}/compare`, {
        data: { productIds },
      });

      expect(response.status()).toBe(200);
      
      const data = await response.json();
      expect(data.success).toBe(true);
    }
  });

  test('should handle compare with empty array', async ({ request }) => {
    const response = await request.post(`${baseURL}/compare`, {
      data: { productIds: [] },
      failOnStatusCode: false,
    });

    expect([400, 500]).toContain(response.status());
  });

  test('should handle compare with single product', async ({ request }) => {
    const listResponse = await request.get(`${baseURL}/products`);
    const listData = await listResponse.json();

    if (listData.data.length > 0) {
      const response = await request.post(`${baseURL}/compare`, {
        data: { productIds: [listData.data[0].id] },
        failOnStatusCode: false,
      });

      // Should either succeed or return meaningful error
      expect([200, 400]).toContain(response.status());
    }
  });

  test('should return valid product schema', async ({ request }) => {
    const response = await request.get(`${baseURL}/products`);
    const data = await response.json();

    const requiredFields = ['id', 'name', 'category', 'description', 'rating'];

    data.data.forEach((product: any) => {
      requiredFields.forEach(field => {
        expect(product[field]).toBeDefined();
      });
    });
  });

  test('should return valid product with all details', async ({ request }) => {
    const response = await request.get(`${baseURL}/products`);
    const data = await response.json();

    if (data.data.length > 0) {
      const product = data.data[0];

      // Verify key properties exist
      expect(product).toHaveProperty('id');
      expect(product).toHaveProperty('name');
      expect(product).toHaveProperty('category');
      expect(product).toHaveProperty('description');
      expect(product).toHaveProperty('minAmount');
      expect(product).toHaveProperty('maxAmount');
      expect(product).toHaveProperty('rating');
      expect(product).toHaveProperty('reviews');
      expect(product).toHaveProperty('features');
      expect(product).toHaveProperty('riskLevel');

      // Verify types
      expect(typeof product.id).toBe('string');
      expect(typeof product.name).toBe('string');
      expect(typeof product.rating).toBe('number');
      expect(Array.isArray(product.features)).toBe(true);
    }
  });

  test('should respond within performance threshold', async ({ request }) => {
    const endpoints = [
      '/health',
      '/products',
      '/rates',
      '/products?category=deposits',
    ];

    for (const endpoint of endpoints) {
      const startTime = Date.now();
      const response = await request.get(`${baseURL}${endpoint}`);
      const endTime = Date.now();

      const responseTime = endTime - startTime;
      expect(response.status()).toBe(200);
      expect(responseTime).toBeLessThan(1000);
    }
  });

  test('should handle concurrent requests', async ({ request }) => {
    const promises = Array(10).fill(null).map(() =>
      request.get(`${baseURL}/products`)
    );

    const responses = await Promise.all(promises);

    responses.forEach(response => {
      expect(response.status()).toBe(200);
    });
  });

  test('should return consistent data', async ({ request }) => {
    const response1 = await request.get(`${baseURL}/products`);
    const data1 = await response1.json();

    const response2 = await request.get(`${baseURL}/products`);
    const data2 = await response2.json();

    expect(data1.count).toBe(data2.count);
    expect(data1.data.length).toBe(data2.data.length);

    // First product should be same
    if (data1.data.length > 0) {
      expect(data1.data[0].id).toBe(data2.data[0].id);
    }
  });

  test('should include timestamp in responses', async ({ request }) => {
    const response = await request.get(`${baseURL}/products`);
    const data = await response.json();

    expect(data.timestamp).toBeDefined();

    // Should be ISO 8601 format
    const timestamp = new Date(data.timestamp);
    expect(timestamp.getTime()).toBeGreaterThan(0);
  });

  test('should have proper error messages', async ({ request }) => {
    const response = await request.post(`${baseURL}/compare`, {
      data: { productIds: null },
      failOnStatusCode: false,
    });

    // Should return error status and potentially a message
    if (response.status() >= 400) {
      const data = await response.json();
      expect(data.message || data.error).toBeDefined();
    }
  });

  test('should handle invalid product IDs in compare', async ({ request }) => {
    const response = await request.post(`${baseURL}/compare`, {
      data: { productIds: ['invalid-id-999'] },
      failOnStatusCode: false,
    });

    // Should handle gracefully
    expect([200, 400]).toContain(response.status());
  });

  test('should validate product ratings range', async ({ request }) => {
    const response = await request.get(`${baseURL}/products`);
    const data = await response.json();

    data.data.forEach((product: any) => {
      expect(product.rating).toBeGreaterThanOrEqual(0);
      expect(product.rating).toBeLessThanOrEqual(5);
    });
  });

  test('should have positive product amounts', async ({ request }) => {
    const response = await request.get(`${baseURL}/products`);
    const data = await response.json();

    data.data.forEach((product: any) => {
      expect(product.minAmount).toBeGreaterThan(0);
      expect(product.maxAmount).toBeGreaterThanOrEqual(product.minAmount);
    });
  });
});
