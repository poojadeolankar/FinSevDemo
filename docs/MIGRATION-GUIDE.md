# Migration Guide - Old → New Structure

For team members working with the refactored repository, here's a quick reference for where files moved.

## Quick Lookup Table

| Old Location | New Location | File(s) |
|--------------|--------------|---------|
| `/index.html` | `/web/index.html` | Front-end entry point |
| `/styles.css` | `/web/styles.css` | Styling |
| `/script.js` | `/web/script.js` | Interactive features |
| (new) | `/web/assets/favicon.svg` | Favicon placeholder |
| `/schema.sql` | `/db/schema.sql` | Database schema |
| `/data.json` | `/db/data.json` | Reference data |
| (new) | `/db/migrations/001_init.sql` | Core tables |
| (new) | `/db/migrations/002_add_indexes.sql` | Performance optimization |
| (new) | `/db/migrations/003_add_product_disclosures.sql` | Regulatory tables |
| `/BRD.md` | `/docs/BRD.md` | Business requirements |
| `/user-stories.md` | `/docs/user-stories.md` | Feature specifications |
| `/story-map.md` | `/docs/story-map.md` | Journey map |
| `/ux-personas.md` | `/docs/ux-personas.md` | User profiles |
| `/wireframes.md` | `/docs/wireframes.md` | UI mockups |
| `/homepage-copy.md` | `/docs/homepage-copy.md` | Marketing copy |
| `/DATABASE-*.md` (4 files) | `/docs/DATABASE-*.md` | Database documentation |
| `/BACKEND-*.md` (2 files) | `/docs/BACKEND-*.md` | Backend guides |
| `/API-QUICK-REFERENCE.md` | `/docs/API-QUICK-REFERENCE.md` | API endpoints |
| `/TESTING-QUICKSTART.md` | `/docs/TESTING-QUICKSTART.md` | Test guide |
| `/qa-plan.md` | `/docs/qa-plan.md` | QA strategy |
| `/security-review.md` | `/docs/security-review.md` | Security analysis |
| `/CI-CD-*.md` (2 files) | `/docs/CI-CD-*.md` | Deployment pipeline |
| `/project-plan.md` | `/docs/project-plan.md` | Timeline |
| `/raid-log.md` | `/docs/raid-log.md` | Risks & issues |
| `/impact-analysis.md` | `/docs/impact-analysis.md` | Change impact |
| (updated) | `/docs/START-HERE.md` | Navigation guide |
| (new) | `/api/README.md` | API documentation |
| (new) | `/package.json` | Root dev scripts |
| (new) | `/.editorconfig` | Code style config |
| (new) | `/.gitignore` | Git exclusions |
| (new) | `/REFACTORING-SUMMARY.md` | This refactoring summary |

## Files That Stayed in Place

These files were NOT moved (they're already in the right location):

- ✓ `/api/server.js` - Express app (already in api/)
- ✓ `/api/db.js` - Database connection (already in api/)
- ✓ `/api/package.json` - Backend dependencies (already in api/)
- ✓ `/api/.env` - Environment variables (stays in api/ for security)
- ✓ `/api/node_modules/` - Dependencies (stays in api/)
- ✓ `/playwright/` - E2E tests (already organized)
- ✓ `/tests/` - BDD tests (already organized)
- ✓ `/.github/` - GitHub Actions (already organized)
- ✓ `/README.md` - Root readme (enhanced, not moved)

## Import Path Changes

If you have code referencing old file locations, here are the fixes needed:

### HTML References (web/index.html)
**Before:**
```html
<link rel="stylesheet" href="styles.css">
<script src="script.js"></script>
```

**After:**
```html
<link rel="stylesheet" href="./styles.css">
<script src="./script.js"></script>
<link rel="icon" type="image/svg+xml" href="./assets/favicon.svg">
```

### API Server (api/server.js)
**No changes needed:**
```javascript
const { pool } = require('./db');  // Still works!
```

The relative path `./db` still resolves correctly because both files are in `/api/`.

## Accessing Documentation

### From Root Directory
```bash
# View quick start
cat README.md

# View comprehensive navigation
cat docs/START-HERE.md

# View API documentation
cat api/README.md
```

### From Docs Folder
All documentation files are in `/docs/`. When you see a link like `[DATABASE-DESIGN.md](DATABASE-DESIGN.md)`, it refers to `/docs/DATABASE-DESIGN.md`.

## Development Commands

### Old Way (if you were running manually)
```bash
# Terminal 1: Start frontend
npm start

# Terminal 2: Start API
cd api && npm start
```

### New Way (recommended)
```bash
# From root, start both concurrently
npm run dev

# Or separately:
npm run web:dev    # Frontend only
npm run api:dev    # API only
```

## Database Migrations

### Old Way
```bash
# Single SQL file
mysql -u root -p finsevdemo_db < schema.sql
```

### New Way (Recommended)
```bash
# Use versioned migrations for better management
mysql -u root -p finsevdemo_db < db/migrations/001_init.sql
mysql -u root -p finsevdemo_db < db/migrations/002_add_indexes.sql
mysql -u root -p finsevdemo_db < db/migrations/003_add_product_disclosures.sql

# Or use root script
npm run db:init
```

## Finding Files by Purpose

### If you're looking for...

**Frontend code:**
- HTML: `/web/index.html`
- CSS: `/web/styles.css`
- JavaScript: `/web/script.js`
- Assets: `/web/assets/`

**Backend code:**
- Express app: `/api/server.js`
- Database connection: `/api/db.js`
- Dependencies: `/api/package.json`
- Documentation: `/api/README.md`

**Database:**
- Schema reference: `/db/schema.sql`
- Migrations: `/db/migrations/`
- Data: `/db/data.json`

**Documentation:**
- Quick start: `/README.md`
- Full navigation: `/docs/START-HERE.md`
- Business docs: `/docs/BRD.md`, `/docs/user-stories.md`, etc.
- Technical docs: `/docs/DATABASE-*.md`, `/docs/BACKEND-*.md`, etc.
- Testing: `/docs/TESTING-QUICKSTART.md`, `/docs/qa-plan.md`

**Testing:**
- E2E tests: `/playwright/tests/`
- BDD tests: `/tests/features/`

**Configuration:**
- Code style: `/.editorconfig`
- Git rules: `/.gitignore`
- Dev scripts: `/package.json`
- HTML hints: `/.htmlhintrc`

## Verification Checklist

After pulling the refactored code:

- [ ] `npm install` succeeds
- [ ] `cd api && npm install` succeeds
- [ ] Files in `/web/` exist (index.html, styles.css, script.js)
- [ ] Files in `/api/` exist (server.js, db.js, package.json, README.md)
- [ ] Files in `/db/` exist (schema.sql, data.json, migrations/)
- [ ] Files in `/docs/` exist (START-HERE.md, BRD.md, etc.)
- [ ] `.editorconfig` exists at root
- [ ] `.gitignore` exists at root
- [ ] `/api/.env` is configured with your DB credentials
- [ ] `npm run dev` starts both web and API
- [ ] Frontend loads at http://localhost:5500
- [ ] API responds at http://localhost:3000/health

## Questions?

Refer to:
- **Quick navigation:** [docs/START-HERE.md](docs/START-HERE.md)
- **Root setup:** [README.md](README.md)
- **API details:** [api/README.md](api/README.md)
- **Full refactoring details:** [REFACTORING-SUMMARY.md](REFACTORING-SUMMARY.md)

---

**Last Updated:** December 26, 2025  
**Version:** 1.0 - Post-Refactoring
