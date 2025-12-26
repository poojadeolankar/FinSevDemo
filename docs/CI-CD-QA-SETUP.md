# GitHub Actions CI/CD Configuration for QA Tests

This file shows how to integrate QA tests into a CI/CD pipeline.

## Setup Instructions

1. Create directory `.github/workflows` in your repository root
2. Create file `.github/workflows/qa-tests.yml`
3. Copy the configuration below
4. Push to repository

## Sample Configuration Files

### File: `.github/workflows/qa-tests.yml`

```yaml
name: QA Tests - UI & API

on:
  push:
    branches: [ main, develop ]
  pull_request:
    branches: [ main, develop ]
  schedule:
    # Run tests every night at 2 AM UTC
    - cron: '0 2 * * *'

jobs:
  test:
    name: Run QA Tests
    runs-on: ubuntu-latest
    timeout-minutes: 30

    services:
      api:
        image: node:18
        options: >-
          --health-cmd "node -e \"require('http').get('http://localhost:3000/health', (r) => { if (r.statusCode !== 200) throw new Error(r.statusCode) })\""
          --health-interval 10s
          --health-timeout 5s
          --health-retries 5

    steps:
      - name: Checkout code
        uses: actions/checkout@v3

      - name: Setup Node.js
        uses: actions/setup-node@v3
        with:
          node-version: '18'
          cache: 'npm'

      - name: Install API dependencies
        run: |
          cd api
          npm ci

      - name: Start API server
        run: |
          cd api
          npm start > /tmp/api.log 2>&1 &
          echo $! > /tmp/api.pid
          sleep 5
          
      - name: Verify API is running
        run: |
          curl -f http://localhost:3000/health || (cat /tmp/api.log && exit 1)

      - name: Install Playwright dependencies
        run: |
          cd playwright
          npm ci
          npx playwright install --with-deps

      - name: Run UI Tests
        run: |
          cd playwright
          npm test

      - name: Run API Tests
        run: |
          cd playwright
          npm run test:api

      - name: Run Accessibility Tests
        run: |
          cd playwright
          npm run test:a11y

      - name: Run Performance Tests
        if: always()
        run: |
          cd playwright
          npm run test:perf

      - name: Upload Test Report
        if: always()
        uses: actions/upload-artifact@v3
        with:
          name: playwright-report
          path: playwright/playwright-report/
          retention-days: 30

      - name: Upload Test Results
        if: always()
        uses: actions/upload-artifact@v3
        with:
          name: test-results
          path: |
            playwright/test-results/
            playwright/junit.xml

      - name: Publish Test Results
        if: always()
        uses: EnricoMi/publish-unit-test-result-action@v2
        with:
          files: playwright/junit.xml
          check_name: QA Test Results
          comment_mode: always

      - name: Cleanup API
        if: always()
        run: kill $(cat /tmp/api.pid) || true

  smoke-tests:
    name: Quick Smoke Tests
    runs-on: ubuntu-latest
    needs: test
    if: success()
    
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: '18'
      
      - name: Run smoke tests
        run: |
          cd api && npm install && npm start &
          sleep 3
          cd ../playwright
          npm install
          npx playwright install
          npm test -- --grep @smoke

  accessibility-report:
    name: Generate Accessibility Report
    runs-on: ubuntu-latest
    needs: test
    if: always()
    
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: '18'
      
      - name: Run accessibility audit
        run: |
          cd api && npm install && npm start &
          sleep 3
          cd ../playwright
          npm install
          npx playwright install
          npm run test:a11y
      
      - name: Comment PR with results
        if: github.event_name == 'pull_request'
        uses: actions/github-script@v6
        with:
          script: |
            github.rest.issues.createComment({
              issue_number: context.issue.number,
              owner: context.repo.owner,
              repo: context.repo.repo,
              body: '✅ QA Tests completed! Check the artifacts for detailed reports.'
            })

  performance-benchmark:
    name: Performance Benchmark
    runs-on: ubuntu-latest
    needs: test
    if: always()
    
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: '18'
      
      - name: Run performance tests
        run: |
          cd api && npm install && npm start &
          sleep 3
          cd ../playwright
          npm install
          npx playwright install
          npm run test:perf
      
      - name: Store benchmark
        uses: benchmark-action/github-action-benchmark@v1
        with:
          tool: 'customSmallerIsBetter'
          output-file-path: playwright/test-results.json
          github-token: ${{ secrets.GITHUB_TOKEN }}
          auto-push: true
```

### File: `.github/workflows/qa-manual-trigger.yml`

```yaml
name: Manual QA Test Run

on:
  workflow_dispatch:
    inputs:
      browser:
        description: 'Browser to test'
        required: true
        default: 'chromium'
        type: choice
        options:
          - chromium
          - firefox
          - webkit
          - all
      test_suite:
        description: 'Test suite to run'
        required: true
        default: 'all'
        type: choice
        options:
          - all
          - api
          - a11y
          - perf
          - homepage
          - products

jobs:
  test:
    runs-on: ubuntu-latest
    
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: '18'
      
      - name: Install dependencies
        run: |
          cd api
          npm ci
          cd ../playwright
          npm ci
          npx playwright install --with-deps
      
      - name: Start API
        run: cd api && npm start &
      
      - name: Wait for API
        run: sleep 3
      
      - name: Run tests
        run: |
          cd playwright
          if [ "${{ inputs.test_suite }}" = "all" ]; then
            npm test -- --project=${{ inputs.browser }}
          else
            npm run test:${{ inputs.test_suite }}
          fi
      
      - name: Upload report
        if: always()
        uses: actions/upload-artifact@v3
        with:
          name: test-report
          path: playwright/playwright-report/
```

### File: `.github/workflows/schedule-nightly.yml`

```yaml
name: Nightly QA Regression

on:
  schedule:
    # Run every day at 10 PM
    - cron: '22 * * * *'
  
  workflow_dispatch:

jobs:
  regression:
    runs-on: ubuntu-latest
    
    strategy:
      matrix:
        browser: [chromium, firefox, webkit]
        node-version: [18, 20]
    
    steps:
      - uses: actions/checkout@v3
      - uses: actions/setup-node@v3
        with:
          node-version: ${{ matrix.node-version }}
      
      - name: Install and run tests
        run: |
          cd api && npm ci && npm start &
          sleep 3
          cd ../playwright
          npm ci
          npx playwright install
          npm test -- --project=${{ matrix.browser }}
      
      - name: Upload results
        if: always()
        uses: actions/upload-artifact@v3
        with:
          name: regression-${{ matrix.browser }}-node${{ matrix.node-version }}
          path: playwright/playwright-report/

  report:
    runs-on: ubuntu-latest
    needs: regression
    if: always()
    
    steps:
      - name: Notify on failure
        if: failure()
        uses: actions/github-script@v6
        with:
          script: |
            github.rest.issues.createComment({
              owner: context.repo.owner,
              repo: context.repo.repo,
              issue_number: 1,
              body: '⚠️ Nightly QA regression tests failed. Check CI logs.'
            })
```

## Integration Features

### ✅ Automated on:
- Push to main/develop branches
- Pull requests
- Scheduled nightly runs
- Manual trigger via workflow dispatch

### ✅ Tests Run:
- All browsers (Chrome, Firefox, Safari)
- All test suites (UI, API, Accessibility, Performance)
- Multiple Node versions
- Concurrent execution

### ✅ Reporting:
- HTML test reports
- JUnit XML for CI tools
- GitHub Actions annotations
- PR comments with results
- Performance benchmarks
- Artifact uploads

### ✅ Notifications:
- PR comments on completion
- Failure alerts
- Performance regression detection
- Email notifications (optional)

## Setup Secrets (Optional)

In GitHub Settings → Secrets:

```
SLACK_WEBHOOK_URL    # For Slack notifications
TEAMS_WEBHOOK_URL    # For Teams notifications
TEST_REPORT_EMAIL    # For email reports
```

## Local Testing Against CI Config

```bash
# Install Act (runs GitHub Actions locally)
# https://github.com/nektos/act

act push -j test
act workflow_dispatch -j test
act schedule -j regression
```

## Performance Monitoring

```yaml
# Add to ci-config to track metrics over time
- name: Performance Tracking
  run: |
    cd playwright
    npm run test:perf -- --reporter=json
    # Push metrics to monitoring service
```

---

**Last Updated:** December 26, 2025

For more information, see [GitHub Actions Documentation](https://docs.github.com/en/actions)
