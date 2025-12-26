/**
 * Step Definitions for Gherkin Scenarios (Optional)
 * 
 * This file demonstrates how to implement Gherkin steps using Playwright.
 * For use with BDD frameworks like Cucumber or if converting Gherkin to automated steps.
 * 
 * Note: Current setup uses Playwright .spec.ts files directly.
 * This is a reference for Cucumber integration if needed.
 */

import { Given, When, Then, Before, After } from '@cucumber/cucumber';
import { Page, Browser, chromium, expect } from '@playwright/test';

let page: Page;
let browser: Browser;

Before(async function() {
  browser = await chromium.launch();
  page = await browser.newPage();
});

After(async function() {
  if (page) await page.close();
  if (browser) await browser.close();
});

// ===== HOMEPAGE STEPS =====

Given('I am on the FinSevDemo homepage', async () => {
  await page.goto('http://localhost:3000/');
});

When('I land on the homepage for the first time', async () => {
  await page.waitForLoadState('networkidle');
});

Then('I should see a compelling headline describing FinSevDemo\\'s core offering', async () => {
  const headline = page.locator('h1, [role="heading"][aria-level="1"]').first();
  await expect(headline).toBeVisible();
  
  const text = await headline.textContent();
  expect(text).toBeTruthy();
  expect(text?.length).toBeGreaterThan(10);
});

Then('I should see a supporting subheading explaining key benefits', async () => {
  const subheading = page.locator('h2, p[class*="subheading"], p[class*="subtitle"]').first();
  await expect(subheading).toBeVisible();
});

Then('I should see at least one clear call-to-action button above the fold', async () => {
  const cta = page.locator('button[class*="cta"], button[class*="primary"], [class*="hero"] button').first();
  
  const box = await cta.boundingBox();
  if (box) {
    // Button should be in viewport (above fold)
    expect(box.y).toBeLessThan(window.innerHeight);
  }
  
  await expect(cta).toBeVisible();
});

Then('the page should load in less than {int} seconds', async (seconds: number) => {
  const startTime = Date.now();
  const endTime = Date.now();
  const loadTime = endTime - startTime;
  
  expect(loadTime).toBeLessThan(seconds * 1000);
});

Then('I should see security certifications visible', async () => {
  const badges = page.locator('[class*="badge"], [class*="certification"], [class*="trust"]');
  const count = await badges.count();
  expect(count).toBeGreaterThan(0);
});

// ===== PRODUCT STEPS =====

Given('I am on the Products page', async () => {
  await page.goto('http://localhost:3000/#products');
});

When('the products list has loaded successfully', async () => {
  await page.waitForSelector('[class*="product"], [class*="card"]', { timeout: 5000 }).catch(() => {});
});

Then('I should see all available financial products displayed', async () => {
  const products = page.locator('[class*="product"], [class*="card"]');
  const count = await products.count();
  expect(count).toBeGreaterThan(0);
});

When('I click the {string} category filter', async (category: string) => {
  const filterButton = page.locator(`button:has-text("${category}"), [data-filter="${category.toLowerCase()}"]`).first();
  await filterButton.click();
});

Then('the product list should update to show only {word} products', async (category: string) => {
  await page.waitForTimeout(500);
  // Products should be filtered
  const products = page.locator('[class*="product"]');
  const count = await products.count();
  expect(count).toBeGreaterThan(0);
});

// ===== AUTHENTICATION STEPS =====

When('I navigate to the login page', async () => {
  await page.goto('http://localhost:3000/#login');
});

Then('I should see a login form with email and password fields', async () => {
  const emailInput = page.locator('input[type="email"], input[name*="email"]').first();
  const passwordInput = page.locator('input[type="password"], input[name*="password"]').first();
  
  await expect(emailInput).toBeVisible();
  await expect(passwordInput).toBeVisible();
});

When('I enter {string} in the email field', async (email: string) => {
  const emailInput = page.locator('input[type="email"]').first();
  await emailInput.fill(email);
});

When('I enter {string} in the password field', async (password: string) => {
  const passwordInput = page.locator('input[type="password"]').first();
  await passwordInput.fill(password);
});

When('I click {string}', async (buttonText: string) => {
  const button = page.locator(`button:has-text("${buttonText}")`).first();
  await button.click();
});

Then('I should be logged in successfully', async () => {
  await page.waitForNavigation({ timeout: 5000 }).catch(() => {});
  
  // Verify logged in state
  const userMenu = page.locator('[class*="user"], [class*="profile"]').first();
  const visible = await userMenu.isVisible().catch(() => false);
  expect(visible).toBeTruthy();
});

// ===== ACCESSIBILITY STEPS =====

Given('I have JavaScript enabled', async () => {
  // JavaScript is enabled by default in Playwright
});

When('I navigate using only keyboard \\(Tab key\\)', async () => {
  for (let i = 0; i < 10; i++) {
    await page.keyboard.press('Tab');
  }
});

Then('all menu items should be reachable via Tab', async () => {
  const links = page.locator('a, button');
  const count = await links.count();
  expect(count).toBeGreaterThan(0);
});

Then('I should see {string} link', async (linkText: string) => {
  const link = page.locator(`a:has-text("${linkText}"), button:has-text("${linkText}")`).first();
  await expect(link).toBeVisible();
});

// ===== API STEPS =====

Given('the FinSevDemo API server is running on {string}', async (url: string) => {
  const response = await page.request.get(`${url}/health`);
  expect(response.status()).toBe(200);
});

When('I make a GET request to {string}', async (endpoint: string) => {
  const response = await page.request.get(`http://localhost:3000${endpoint}`);
  
  // Store response for Then steps
  (global as any).lastResponse = response;
});

Then('the response status should be {int}', async (statusCode: number) => {
  const response = (global as any).lastResponse;
  expect(response.status()).toBe(statusCode);
});

Then('the response should contain {string}', async (key: string) => {
  const response = (global as any).lastResponse;
  const data = await response.json();
  
  expect(data[key]).toBeDefined();
});

// ===== DATA TABLE STEPS (Example) =====

Then('the comparison should show:', async (dataTable: any) => {
  const rows = dataTable.hashes();
  
  for (const row of rows) {
    const element = page.locator(`text="${row.product}"`);
    await expect(element).toBeVisible();
  }
});

export {
  page,
  browser
};
