# FinSevDemo Testing - Quick Reference

## Quick Start

```bash
# 1. Navigate to playwright directory
cd playwright

# 2. Install dependencies
npm install
npx playwright install

# 3. Ensure API is running (in another terminal)
cd ../api && npm start

# 4. Run tests (back in playwright directory)
npm test
```

## Common Commands

| Command | Purpose |
|---------|---------|
| `npm test` | Run all tests in headless mode |
| `npm run test:headed` | Run with browser visible |
| `npm run test:debug` | Debug mode with step-through |
| `npm run test:ui` | Interactive UI runner |
| `npm run test:chrome` | Chrome only |
| `npm run test:a11y` | Accessibility tests only |
| `npm run test:perf` | Performance tests only |
| `npm run report` | View HTML test report |

## Test Structure

- **01-homepage.spec.ts** - Homepage functionality (8 tests)
- **02-products.spec.ts** - Product features (12 tests)
- **03-api.spec.ts** - API endpoints (24 tests)
- **04-performance.spec.ts** - Load & response times (10 tests)
- **05-accessibility.spec.ts** - WCAG 2.1 AA (14 tests)

**Total:** 68 automated tests

## Gherkin Scenarios

Located in `tests/features/`:
- 01-homepage.feature (9 scenarios)
- 02-products.feature (18 scenarios)
- 03-comparison.feature (13 scenarios)
- 04-rates.feature (14 scenarios)
- 05-authentication.feature (23 scenarios)
- 06-api.feature (20 scenarios)
- 07-responsive.feature (14 scenarios)

**Total:** 111 Gherkin scenarios

## Key Metrics

| Metric | Target |
|--------|--------|
| Page Load Time | < 3 seconds |
| API Response Time | < 500ms |
| Test Pass Rate | > 95% |
| Automation Coverage | 70%+ |
| Accessibility Score | WCAG 2.1 AA |

## CI/CD Ready

- Runs in GitHub Actions
- Generates HTML reports
- Cross-browser testing
- Performance baseline validation
- Accessibility compliance checking

---

**Documentation:** See `qa-plan.md` and `README.md` for details
