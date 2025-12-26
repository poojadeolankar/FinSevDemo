/**
 * Playwright Test Configuration
 * 
 * This configuration sets up Playwright for running automated tests against FinSevDemo.
 * Includes support for multiple browsers, devices, and CI/CD integration.
 */

import { defineConfig, devices } from '@playwright/test';

export default defineConfig({
  testDir: './specs',
  
  // Test timeout
  timeout: 30000,
  
  // Global timeout
  globalTimeout: 600000,
  
  // Fully parallel execution
  fullyParallel: true,
  
  // Reporter configuration
  reporter: [
    ['list'],
    ['html', { outputFolder: 'reports/html' }],
  ],
  
  // Shared settings for all tests
  use: {
    baseURL: 'http://localhost:5500',
    trace: 'on-first-retry',
    screenshot: 'only-on-failure',
    video: 'retain-on-failure',
  },

  // Configure projects for major browsers
  projects: [
    {
      name: 'chromium',
      use: { ...devices['Desktop Chrome'] },
    },
    {
      name: 'firefox',
      use: { ...devices['Desktop Firefox'] },
    },
    {
      name: 'webkit',
      use: { ...devices['Desktop Safari'] },
    },
  ],
});
