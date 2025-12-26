# FinSevDemo Test Suite

Comprehensive QA testing for FinSevDemo using Playwright Test. Includes UI tests, API tests, accessibility tests, and performance tests.

## Quick Start (3 steps)

### 1. Install dependencies (root)
```bash
npm install
cd api && npm install && cd ..
```

### 2. Start web + API servers
```bash
npm run dev
# Frontend: http://localhost:5500
# API: http://localhost:3000
```

### 3. Install and run tests
```bash
cd tests
npm install
npm run test
```

The tests will:
- Run in parallel across specs
- Launch Chromium browser by default
- Generate HTML report in `tests/reports/html`
- Display results in terminal (list reporter)

## Test Structure

```
tests/
├── specs/                      # Playwright test specs
│   ├── 01-homepage.spec.ts    # Homepage display, hero section, navigation
│   ├── 02-products.spec.ts    # Product listing, filtering, comparison
│   ├── 03-api.spec.ts         # API endpoints (/health, /products, /rates)
│   ├── 04-performance.spec.ts # Load times, Core Web Vitals
│   └── 05-accessibility.spec.ts # WCAG 2.1 AA compliance, keyboard nav
├── features/                   # BDD Gherkin feature files
│   ├── 01-homepage.feature
│   ├── 02-products.feature
│   ├── 03-comparison.feature
│   ├── 04-rates.feature
│   ├── 05-authentication.feature
│   ├── 06-api.feature
│   └── 07-responsive.feature
├── utils/                      # Helper functions and step definitions
│   ├── test-helpers.ts        # Common test utilities
│   └── step-definitions.example.ts # BDD step definitions (reference)
├── playwright.config.ts        # Playwright configuration
├── package.json                # Test scripts and dependencies
└── README.md                   # This file
```

## Available Commands

| Command | Purpose |
|---------|---------|
| `npm run test` | Run all tests (Chromium default) |
| `npm run test:ui` | Interactive Playwright Inspector UI |
| `npm run test:chromium` | Run tests on Chromium only |
| `npm run test:firefox` | Run tests on Firefox only |
| `npm run test:webkit` | Run tests on WebKit (Safari) |
| `npm run test:smoke` | Quick smoke test (homepage + products) |
| `npm run report` | View HTML test report |

## Configuration

### baseURL
Tests use `http://localhost:5500` (frontend dev server) by default. Update in `playwright.config.ts` if needed:

```typescript
use: {
  baseURL: 'http://localhost:5500',
}
```

### CORS
The API is configured to accept requests from:
- `http://localhost:5500` (frontend dev)
- `http://127.0.0.1:5500`
- `http://localhost:3000` (API dev)
- `http://127.0.0.1:3000`

See `api/server.js` for CORS configuration.

## Test Categories

### UI Tests (01-homepage, 02-products)
- Page rendering
- Component visibility
- User interactions (clicks, navigation)
- Form submission

### API Tests (03-api)
- GET `/health` - server status
- GET `/products` - product listing
- GET `/rates` - financial rates

### Accessibility Tests (05-accessibility)
- WCAG 2.1 Level AA compliance
- Keyboard navigation
- Focus indicators
- Color contrast (axe-core)

### Performance Tests (04-performance)
- Page load times
- Time to Interactive (TTI)
- First Contentful Paint (FCP)

## HTML Report

After running tests, view the HTML report:

```bash
npm run report
```

This opens an interactive report with:
- Pass/fail summary
- Test timing
- Failure traces and screenshots
- Video recordings (on failure)

## Debugging

### Interactive Mode
```bash
npm run test:ui
```
Opens Playwright Inspector for step-by-step execution.

### Debug Single Test
```bash
npx playwright test specs/01-homepage.spec.ts --debug
```

### View Video/Screenshots
Failed tests automatically capture:
- `trace.zip` - full execution trace
- `screenshot.png` - failure moment
- `video.webm` - full test video

All artifacts are in `test-results/` directory.

## CI/CD Integration

GitHub Actions workflow at `.github/workflows/test-playwright.yml`:
- Runs on push and pull requests
- Sets up Node.js environment
- Installs Playwright browsers
- Starts web + API servers
- Runs Chromium tests
- Uploads HTML report as artifact

## Troubleshooting

### Tests fail with "Page crashed"
- Ensure `npm run dev` is running (web + API)
- Check API is accessible at `http://localhost:3000/health`
- Increase timeout: `test.setTimeout(60000)` in test file

### CORS errors
- Verify `api/server.js` CORS config includes your test server URL
- Add new origin: `'http://localhost:5500'` in CORS list

### Port already in use
- Kill process on port 5500: `lsof -i :5500 | grep LISTEN | awk '{print $2}' | xargs kill`
- Or specify different port: `serve ./web -l 5501`

### Playwright browsers not installed
```bash
npx playwright install --with-deps
```

## Team Roles

**QA Engineers**: Write new test specs, maintain test-helpers.ts, review HTML reports  
**Developers**: Ensure tests pass in PR checks, update mocked data if needed  
**DevOps**: Maintain CI workflow, monitor test artifacts  

## References

- [Playwright Docs](https://playwright.dev)
- [Accessibility Testing](https://www.w3.org/WAI/test-evaluate/)
- [FinSevDemo API Docs](../api/README.md)
- [Main Project README](../README.md)
