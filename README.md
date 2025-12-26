# FinSevDemo - Financial Services Platform

**A comprehensive digital platform for managing personal and business financial needs.**

[![License](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Status](https://img.shields.io/badge/status-Production%20Ready-brightgreen.svg)]()
[![Node Version](https://img.shields.io/badge/node-%3E%3D14.0.0-green.svg)]()
[![Live Demo](https://img.shields.io/badge/demo-live-brightgreen.svg)](https://poojadeolankar.github.io/FinSevDemo/)

---

## � Quick Start

### 1. Install Dependencies
```bash
npm install
cd api && npm install && cd ..
```

### 2. Configure Database
```bash
# Initialize MySQL with schema
mysql -u root -p < db/migrations/001_init.sql

# Create .env in api/ folder with your credentials
cp .env.example api/.env
```

### 3. Start Development
```bash
# Start both frontend and API
npm run dev

# OR separately in different terminals:
npm run web:dev   # Frontend: http://localhost:5500
npm run api:dev   # API: http://localhost:3000
```

**👉 [Full Setup Guide](docs/START-HERE.md)** - Comprehensive navigation by role

---

## 📁 Project Structure

```
FinSevDemo/
├─ web/                      # Static frontend
│  ├─ index.html            # Main page
│  ├─ styles.css            # Responsive styling
│  ├─ script.js             # Interactive features
│  └─ assets/               # Images, icons, SVGs
│
├─ api/                      # Express.js backend
│  ├─ server.js             # API routes & logic
│  ├─ db.js                 # MySQL connection
│  ├─ package.json          # Backend dependencies
│  ├─ README.md             # API documentation
│  └─ .env                  # Database credentials
│
├─ db/                       # Database artifacts
│  ├─ schema.sql            # Full schema reference
│  ├─ migrations/           # Versioned migrations
│  │  ├─ 001_init.sql       # Core tables
│  │  ├─ 002_add_indexes.sql
│  │  └─ 003_add_product_disclosures.sql
│  └─ data.json             # Reference data
│
├─ docs/                     # Complete documentation
│  ├─ START-HERE.md         # 👈 **START HERE**
│  ├─ BRD.md                # Business requirements
│  ├─ user-stories.md       # Feature stories
│  ├─ DATABASE-*.md         # Database docs
│  ├─ BACKEND-*.md          # Backend guides
│  ├─ API-QUICK-REFERENCE.md
│  ├─ TESTING-QUICKSTART.md
│  └─ ... (15+ more docs)
│
├─ tests/                    # BDD acceptance tests
│  ├─ features/             # Gherkin scenarios
│  └─ step-definitions.example.ts
│
├─ playwright/              # End-to-end automation tests
│  ├─ tests/               # 68 test cases
│  ├─ utils/               # Test utilities
│  └─ README.md            # Testing guide
│
├─ .github/                # GitHub Actions
│  ├─ workflows/
│  │  ├─ deploy.yml        # Pages deployment
│  │  └─ codeql.yml        # Security scanning
│  └─ dependabot.yml
│
├─ package.json             # Root dev scripts
├─ .editorconfig            # Editor configuration
├─ .gitignore               # Git ignore rules
└─ README.md                # This file
```

---

## 📋 Table of Contents

- [Quick Start](#quick-start)
- [Project Structure](#project-structure)
- [Overview](#overview)
- [Tech Stack](#tech-stack)
- [Features](#features)
- [Installation & Setup](#installation--setup)
- [Running the Application](#running-the-application)
- [API Documentation](#api-documentation)
- [Database](#database)
- [Testing](#testing)
- [Deployment](#deployment)
- [Security Considerations](#security-considerations)
- [Contributing](#contributing)
- [Support](#support)

---

## Overview

FinSevDemo is a full-stack financial services platform designed to provide customers with a comprehensive digital interface for managing personal and business financial needs. The platform aggregates diverse financial products and services, including investments, banking solutions, insurance products, and financial advisory tools.

**🌐 [Live Demo](https://poojadeolankar.github.io/FinSevDemo/)** - Visit the GitHub Pages hosted version

### Key Objectives

- **Customer Acquisition**: Target 10,000+ registered users in Year 1 with 25% MoM growth
- **Revenue Generation**: Achieve $2M+ ARR through commissions and advisory fees
- **Customer Experience**: 95%+ satisfaction rating with sub-15-minute onboarding
- **Regulatory Compliance**: 100% adherence to financial services regulations
- **Product Portfolio**: Launch with 5+ core categories, expand to 10+ within 24 months

### Target Users

- **Young Professionals** (25-40): Investment growth, retirement planning
- **Small Business Owners** (30-55): Business accounts, payroll solutions
- **Affluent Investors** (40-65): Wealth management, portfolio diversification
- **Conservative Savers** (50+): Safe savings, bonds, fixed deposits

---

## Screenshots

### Dashboard & Homepage
![FinSevDemo Homepage](https://via.placeholder.com/800x450/1e3a8a/ffffff?text=FinSevDemo+Homepage)
*Main landing page with product categories and featured offerings*

### Product Comparison
![Product Comparison Tool](https://via.placeholder.com/800x450/1e3a8a/ffffff?text=Product+Comparison+Feature)
*Side-by-side comparison of financial products with detailed metrics*

### Interest Rate Calculator
![EMI/SIP Calculator](https://via.placeholder.com/800x450/1e3a8a/ffffff?text=Calculator+Tool)
*Interactive calculator for EMI, SIP, and investment returns*

### Responsive Design
![Mobile Responsive](https://via.placeholder.com/800x450/1e3a8a/ffffff?text=Mobile+Responsive+Design)
*Fully responsive interface optimized for all device sizes*

---

## Features

### Core Financial Products

#### 💼 Investment Solutions
- Equity mutual funds and ETFs
- Bonds and fixed income securities
- Cryptocurrency and digital assets
- Gold and commodity investments
- Portfolio management tools

#### 🏦 Banking & Deposits
- Savings accounts with competitive rates
- Current accounts for businesses
- Fixed deposits (FDs) and recurring deposits (RDs)
- Liquid funds and money market accounts
- Automated savings programs

#### 💰 Lending Products
- Personal loans
- Business loans and lines of credit
- Home loans and mortgages
- Auto and education loans
- Micro-financing options

#### 🛡️ Insurance Products
- Term life insurance
- Health insurance policies
- Property and casualty insurance
- Business/professional indemnity
- Travel and specialty insurance

#### 📊 Digital Tools & Advisory
- Financial planning calculators
- Retirement planning tools
- Tax optimization strategies
- Wealth management services
- Robo-advisor and human advisory options

### Platform Capabilities

✅ **Responsive Design** - Mobile-first interface supporting all device types  
✅ **Real-time Data** - Live product listings and interest rate updates  
✅ **Product Comparison** - Compare 2-5 financial products side-by-side  
✅ **EMI & SIP Calculator** - Interactive tools for loan and investment calculations  
✅ **User Authentication** - Secure login/signup with session management  
✅ **Search & Filtering** - Advanced product discovery by category, features, and returns  
✅ **Accessibility** - WCAG 2.1 AA compliance for inclusive user experience  
✅ **Security** - Data encryption, SSL/TLS, secure API endpoints  

---

## Tech Stack

### Frontend
- **HTML5** - Semantic markup with accessibility features
- **CSS3** - Financial color palette with responsive design
- **JavaScript (ES6+)** - Interactive features and DOM manipulation

### Backend
- **Node.js** (v14+) - JavaScript runtime
- **Express.js** - RESTful API server framework
- **CORS** - Cross-origin resource sharing for API access

### Database
- **MySQL 5.7+** / **MariaDB 10.3+** - Relational database
- **14 Tables** - Comprehensive product and transaction data
- **4 Views** - Pre-calculated data representations
- **2 Stored Procedures** - Complex business logic

### DevOps & Infrastructure
- **Docker** - Containerization for consistent deployments
- **GitHub Actions** - CI/CD pipeline automation
- **CloudFlare/AWS** - CDN and edge computing
- **Heroku/AWS Lambda** - Serverless backend hosting
- **Cloud SQL/RDS** - Managed database services

### Testing & Quality
- **Playwright** - E2E and API testing
- **Jest** - Unit testing framework
- **GitHub Actions** - Automated test execution

### Monitoring & Logging
- **CloudWatch/DataDog** - Application monitoring
- **Sentry** - Error tracking and reporting
- **UptimeRobot** - Uptime monitoring

---

## Project Structure

```
FinSevDemo/
├── api/                              # Backend API
│   ├── server.js                     # Express server (5 endpoints)
│   ├── data.json                     # Sample financial data
│   ├── package.json                  # Node dependencies
│   └── .env.example                  # Environment template
│
├── index.html                        # Frontend (450+ lines)
├── styles.css                        # Design system (1,350+ lines)
├── script.js                         # Interactive features (400+ lines)
│
├── database/                         # Database layer
│   ├── schema.sql                    # SQL schema (14 tables)
│   └── views.sql                     # Pre-calculated views
│
├── tests/                            # Test suites
│   ├── features/                     # Gherkin acceptance tests (111 scenarios)
│   │   ├── 01-homepage.feature
│   │   ├── 02-products.feature
│   │   ├── 03-comparison.feature
│   │   ├── 04-rates.feature
│   │   ├── 05-authentication.feature
│   │   ├── 06-api.feature
│   │   └── 07-responsive.feature
│   └── step-definitions.example.ts   # BDD step implementations
│
├── playwright/                       # Playwright automation
│   ├── tests/                        # Test specifications (68 tests)
│   │   ├── 01-homepage.spec.ts
│   │   ├── 02-products.spec.ts
│   │   ├── 03-api.spec.ts
│   │   ├── 04-performance.spec.ts
│   │   └── 05-accessibility.spec.ts
│   ├── utils/                        # Test utilities
│   │   └── test-helpers.ts           # Helper functions
│   ├── config.ts                     # Test configuration
│   ├── package.json                  # Test dependencies
│   └── README.md                     # Testing guide
│
├── documentation/                    # Project documentation
│   ├── BRD.md                        # Business requirements
│   ├── IMPLEMENTATION-GUIDE.md       # Implementation overview
│   ├── README-API.md                 # API documentation
│   ├── DATABASE-DESIGN.md            # Database architecture
│   ├── DATABASE-SETUP.md             # Database setup guide
│   ├── DATABASE-QUICK-REFERENCE.md   # Database quick ref
│   ├── BACKEND-SETUP.md              # Backend setup guide
│   ├── BACKEND-SUMMARY.md            # Backend overview
│   ├── API-QUICK-REFERENCE.md        # API quick lookup
│   ├── DATABASE-SUMMARY.md           # Database summary
│   ├── CI-CD-PIPELINE.md             # CI/CD configuration
│   ├── SECURITY-REVIEW.md            # Security analysis
│   ├── README_Infra.md               # Infrastructure guide
│   ├── qa-plan.md                    # QA test plan
│   ├── TESTING-QUICKSTART.md         # Testing quick start
│   └── project-plan.md               # Project timeline
│
├── package.json                      # Root dependencies (if using monorepo)
└── README.md                         # This file
```

---

## Prerequisites

### System Requirements

- **Node.js**: v14.0.0 or higher
- **npm**: v6.0.0 or higher
- **MySQL/MariaDB**: v5.7 or higher (optional for database setup)
- **Git**: v2.0 or higher
- **RAM**: Minimum 2GB for development
- **Disk Space**: Minimum 1GB for all dependencies

### Recommended Tools

- **Visual Studio Code** - Code editor
- **Postman** or **Insomnia** - API testing
- **MySQL Workbench** - Database management
- **Git GUI** - Version control

### Accounts & Services (Optional)

- **GitHub** - For CI/CD and version control
- **Heroku** - For backend deployment
- **AWS/GCP** - For cloud infrastructure
- **CloudFlare** - For CDN and security

---

## Installation & Setup

### Step 1: Clone the Repository

```bash
git clone https://github.com/poojadeolankar/FinSevDemo.git
cd FinSevDemo
```

### Step 2: Install Frontend Dependencies

```bash
npm install
```

**Expected output:**
```
added 0 packages (for frontend-only setup)
```

### Step 3: Install Backend Dependencies

```bash
cd api
npm install
```

**Expected output:**
```
added 48 packages in 8s
```

### Step 4: Environment Configuration

Create `.env` file in `/api` directory:

```bash
cp api/.env.example api/.env
```

Edit `api/.env` with your settings:

```env
# Server Configuration
PORT=3000
NODE_ENV=development
API_URL=http://localhost:3000

# Database Configuration (optional)
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_password
DB_NAME=finsevdemo_db

# Security
CORS_ORIGIN=http://localhost:3000
API_KEY=your_secret_api_key

# Session
SESSION_SECRET=your_session_secret
```

### Step 5: Set Up Database (Optional)

#### Using MySQL Command Line:

```bash
# Login to MySQL
mysql -u root -p

# Create database
CREATE DATABASE finsevdemo_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE finsevdemo_db;

# Load schema
SOURCE path/to/schema.sql;

# Verify installation
SHOW TABLES;  -- Should show 14 tables
SHOW VIEWS;   -- Should show 4 views
```

#### Using Docker (Alternative):

```bash
# Run MySQL container
docker run --name finsevdemo-db \
  -e MYSQL_ROOT_PASSWORD=root \
  -e MYSQL_DATABASE=finsevdemo_db \
  -p 3306:3306 \
  -d mysql:5.7

# Load schema
docker exec -i finsevdemo-db mysql -uroot -proot finsevdemo_db < schema.sql
```

---

## Running the Application

### Option 1: Frontend Only (Development)

```bash
# From root directory
npm start
# or if using Python
python -m http.server 3000
```

**Access application:**
- Frontend: `http://localhost:3000` (if using Express)
- Or open `index.html` directly in browser

### Option 2: Backend API (Development)

```bash
# From root directory
cd api
npm start
```

**Expected output:**
```
✅ FinSevDemo API Server running on http://localhost:3000
📊 Endpoints:
   GET  /health              - Health check
   GET  /products            - List all products
   GET  /products/:id        - Get product by ID
   GET  /rates               - List all rates
   POST /compare             - Compare multiple products
```

**Test API endpoints:**
```bash
# Health check
curl http://localhost:3000/health

# Get all products
curl http://localhost:3000/products

# Get products by category
curl "http://localhost:3000/products?category=deposits"

# Get specific product
curl http://localhost:3000/products/prod-001

# Get all rates
curl http://localhost:3000/rates

# Compare products
curl -X POST http://localhost:3000/compare \
  -H "Content-Type: application/json" \
  -d '{"productIds":["prod-001","prod-003","prod-005"]}'
```

### Option 3: Full Stack (Development)

**Terminal 1 - Frontend:**
```bash
# Serve frontend
python -m http.server 8000
```

**Terminal 2 - Backend:**
```bash
cd api
npm start
```

**Access:**
- Frontend: `http://localhost:8000`
- API: `http://localhost:3000`

---

## Building for Production

### Frontend Build

```bash
# Minify CSS
npm run build:css

# Minify JavaScript
npm run build:js

# Bundle all assets
npm run build
```

**Output files:**
- `dist/index.html` (minified)
- `dist/styles.css` (minified)
- `dist/script.js` (minified)

### Backend Build

```bash
cd api

# Install production dependencies only
npm install --production

# Build TypeScript (if using TS)
npm run build

# Generate sourcemaps
npm run build:source-maps
```

### Docker Build

```bash
# Build Docker image
docker build -t finsevdemo:latest .

# Run container
docker run -p 3000:3000 --env-file api/.env finsevdemo:latest

# Push to registry
docker push poojadeolankar/finsevdemo:latest
```

---

## Deployment

### Development Deployment (Heroku)

#### Backend Deployment:

```bash
# Install Heroku CLI
npm install -g heroku

# Login to Heroku
heroku login

# Create app
heroku create finsevdemo-dev

# Set environment variables
heroku config:set NODE_ENV=development
heroku config:set DB_HOST=your_db_host
heroku config:set DB_PASSWORD=your_db_password

# Deploy
git push heroku main

# View logs
heroku logs --tail
```

#### Frontend Deployment (Netlify):

```bash
# Install Netlify CLI
npm install -g netlify-cli

# Build
npm run build

# Deploy
netlify deploy --prod --dir=dist
```

### Production Deployment (AWS)

#### Using Elastic Beanstalk:

```bash
# Install EB CLI
pip install awsebcli

# Initialize
eb init -p "Node.js 14 running on 64bit Amazon Linux 2" finsevdemo

# Create environment
eb create finsevdemo-prod

# Set environment variables
eb setenv NODE_ENV=production DB_HOST=your_rds_endpoint

# Deploy
git push origin main  # Auto-deployed if linked
# Or manual:
eb deploy
```

#### Using ECS (Docker):

```bash
# Push to ECR
aws ecr get-login-password --region us-east-1 | \
  docker login --username AWS --password-stdin your_account.dkr.ecr.us-east-1.amazonaws.com

docker build -t finsevdemo:latest .
docker tag finsevdemo:latest your_account.dkr.ecr.us-east-1.amazonaws.com/finsevdemo:latest
docker push your_account.dkr.ecr.us-east-1.amazonaws.com/finsevdemo:latest

# Deploy via ECS task definition
aws ecs create-task-definition --cli-input-json file://task-definition.json
aws ecs create-service --cluster finsevdemo-prod --service-name api --task-definition finsevdemo:1
```

### Production Deployment (Google Cloud)

#### Using Cloud Run:

```bash
# Build and push to Artifact Registry
gcloud builds submit --tag gcr.io/your-project/finsevdemo

# Deploy
gcloud run deploy finsevdemo \
  --image gcr.io/your-project/finsevdemo \
  --platform managed \
  --region us-central1 \
  --set-env-vars NODE_ENV=production,DB_HOST=your_cloud_sql_endpoint
```

### SSL/TLS & Security

#### CloudFlare Configuration:

```
1. Point DNS to CloudFlare nameservers
2. In CloudFlare dashboard:
   - Enable SSL/TLS (Full mode)
   - Enable HSTS (Strict)
   - Enable Bot Management
   - Configure WAF rules
   - Set up rate limiting
3. Add origin certificate:
   - Generate cert in CloudFlare
   - Install on origin server
```

#### Let's Encrypt (Free SSL):

```bash
# Install Certbot
sudo apt-get install certbot python3-certbot-nginx

# Generate certificate
sudo certbot certonly --standalone -d yourdomain.com

# Renew automatically
sudo systemctl enable certbot.timer
```

---

## API Documentation

### API Overview

The FinSevDemo API provides RESTful endpoints for accessing financial product data, rates, and comparison functionality.

**Base URL**: `http://localhost:3000`  
**Format**: JSON  
**Authentication**: API Key (Optional, can be added to `.env`)

### Endpoints

#### 1. Health Check
```
GET /health
```

**Response:**
```json
{
  "status": "ok",
  "timestamp": "2025-12-26T10:30:00Z",
  "uptime": 3600
}
```

#### 2. Get All Products
```
GET /products
```

**Query Parameters:**
- `category` (string): Filter by category (deposits, mutual-funds, savings, bonds, commodities)
- `minReturn` (number): Minimum return percentage
- `maxReturn` (number): Maximum return percentage
- `limit` (number): Results per page (default: 50)
- `offset` (number): Pagination offset

**Response:**
```json
{
  "products": [
    {
      "id": "prod-001",
      "name": "Fixed Deposit Pro",
      "category": "deposits",
      "description": "High-yield fixed deposit with flexible tenure",
      "minAmount": 10000,
      "maxAmount": 1000000,
      "interest_rate": 6.5,
      "tenure_months": 60,
      "risk_level": "very-low",
      "features": ["Tax benefits", "Flexible payout"],
      "rating": 4.8,
      "reviews": 245
    }
  ],
  "total": 50,
  "limit": 50,
  "offset": 0
}
```

#### 3. Get Product by ID
```
GET /products/:id
```

**Example:**
```
GET /products/prod-001
```

**Response:**
```json
{
  "id": "prod-001",
  "name": "Fixed Deposit Pro",
  "category": "deposits",
  "description": "High-yield fixed deposit with flexible tenure",
  "minAmount": 10000,
  "maxAmount": 1000000,
  "interest_rate": 6.5,
  "tenure_months": 60,
  "risk_level": "very-low",
  "features": ["Tax benefits", "Flexible payout"],
  "rating": 4.8,
  "reviews": 245,
  "pros": ["Competitive rates", "Quick maturity"],
  "cons": ["Minimum 10K required"],
  "eligibility": "All Indian residents above 18 years",
  "documents_required": ["PAN Card", "ID Proof", "Address Proof"]
}
```

#### 4. Get Interest Rates
```
GET /rates
```

**Query Parameters:**
- `category` (string): Filter by category
- `tenure` (string): Filter by tenure (short, medium, long)

**Response:**
```json
{
  "rates": [
    {
      "id": "rate-001",
      "product_id": "prod-001",
      "product_name": "Fixed Deposit Pro",
      "tenure_months": 60,
      "annual_rate": 6.5,
      "senior_citizen_rate": 7.0,
      "effective_date": "2025-12-26",
      "currency": "INR"
    }
  ],
  "last_updated": "2025-12-26T10:30:00Z"
}
```

#### 5. Compare Products
```
POST /compare
```

**Request Body:**
```json
{
  "productIds": ["prod-001", "prod-003", "prod-005"]
}
```

**Response:**
```json
{
  "comparison": [
    {
      "id": "prod-001",
      "name": "Fixed Deposit Pro",
      "minAmount": 10000,
      "maxAmount": 1000000,
      "interest_rate": 6.5,
      "risk_level": "very-low",
      "rating": 4.8
    },
    {
      "id": "prod-003",
      "name": "Savings Account Elite",
      "minAmount": 5000,
      "maxAmount": "unlimited",
      "interest_rate": 4.5,
      "risk_level": "very-low",
      "rating": 4.5
    },
    {
      "id": "prod-005",
      "name": "Index Fund Plus",
      "minAmount": 1000,
      "maxAmount": "unlimited",
      "interest_rate": 12.5,
      "risk_level": "medium",
      "rating": 4.6
    }
  ],
  "comparison_timestamp": "2025-12-26T10:30:00Z"
}
```

### Error Responses

**400 Bad Request:**
```json
{
  "error": "Invalid query parameter",
  "message": "Category must be one of: deposits, mutual-funds, savings, bonds, commodities",
  "status": 400
}
```

**404 Not Found:**
```json
{
  "error": "Product not found",
  "productId": "prod-999",
  "status": 404
}
```

**500 Internal Server Error:**
```json
{
  "error": "Internal server error",
  "message": "Database connection failed",
  "status": 500
}
```

### Rate Limiting

- **Free tier**: 100 requests/minute
- **Premium tier**: 10,000 requests/minute
- **Enterprise**: Custom limits

---

## Database

### Database Architecture

The FinSevDemo database is organized into 5 logical layers:

```
┌──────────────────────────────────────────────────┐
│            AUDIT & HISTORICAL LAYER              │
│ audit_log | product_version_history | metrics    │
└──────────────────────────────────────┬───────────┘
                                       │
┌──────────────────────────────────────┴───────────┐
│         COMPLIANCE & DISCLOSURE LAYER            │
│ regulatory_compliance | product_disclosures      │
└──────────────────────────────────────┬───────────┘
                                       │
┌──────────────────────────────────────┴───────────┐
│          DETAILS & PRICING LAYER                 │
│ product_features | rates | fees                  │
└──────────────────────────────────────┬───────────┘
                                       │
┌──────────────────────────────────────┴───────────┐
│            CORE PRODUCT LAYER                    │
│ products | product_categories | risk_profiles    │
└──────────────────────────────────────────────────┘
```

### Key Tables

| Table | Records | Purpose |
|-------|---------|---------|
| `products` | 50+ | Master product catalog |
| `product_categories` | 10 | Product categorization |
| `risk_profiles` | 5 | Risk level definitions |
| `rates` | 100+ | Interest rate schedules |
| `fees` | 50+ | Fee structures |
| `product_features` | 200+ | Feature details per product |
| `regulatory_compliance` | 100+ | Compliance tracking |
| `audit_log` | Auto-grows | Change history |
| `product_metrics` | Auto-grows | Performance metrics |

### Views

1. **vw_current_rates** - Active rates for current date
2. **vw_active_products_with_category** - Products with category joins
3. **vw_product_latest_metrics** - Latest metrics per product
4. **vw_product_fees_overview** - Fee summary by type

### Common Queries

#### Get Active Products:
```sql
SELECT * FROM vw_active_products_with_category
WHERE risk_level = 'very-low'
ORDER BY interest_rate DESC;
```

#### Get Product Details:
```sql
CALL sp_get_product_details('prod-001');
```

#### Log Changes:
```sql
CALL sp_log_product_change(
  'prod-001',
  'interest_rate',
  '6.5',
  '6.75',
  'Rate update for FY2025',
  'admin_user'
);
```

### Database Backups

```bash
# Backup database
mysqldump -u root -p finsevdemo_db > backup_$(date +%Y%m%d).sql

# Restore from backup
mysql -u root -p finsevdemo_db < backup_20251226.sql

# Schedule automated backups (cron)
0 2 * * * mysqldump -u root -p${DB_PASSWORD} finsevdemo_db > /backups/finsevdemo_$(date +\%Y\%m\%d).sql
```

---

## Security Considerations

### 1. Authentication & Authorization

#### Implement JWT Authentication:
```javascript
// Example: Generate JWT token
const jwt = require('jsonwebtoken');

const token = jwt.sign(
  { userId: user.id, email: user.email },
  process.env.JWT_SECRET,
  { expiresIn: '24h' }
);
```

#### Secure Password Storage:
```javascript
const bcrypt = require('bcrypt');

// Hash password
const hashed = await bcrypt.hash(password, 10);

// Verify password
const isValid = await bcrypt.compare(password, hashed);
```

### 2. Data Protection

#### Environment Variables:
- Never commit `.env` files to version control
- Use `.env.example` for template
- Rotate secrets regularly
- Use AWS Secrets Manager or HashiCorp Vault for production

#### Encryption:
```javascript
// Encrypt sensitive data
const crypto = require('crypto');

const encrypted = crypto
  .createCipher('aes-256-cbc', process.env.ENCRYPTION_KEY)
  .update(sensitiveData, 'utf8', 'hex')
  .final('hex');
```

### 3. API Security

#### HTTPS/SSL:
```javascript
// Redirect HTTP to HTTPS
app.use((req, res, next) => {
  if (req.header('x-forwarded-proto') !== 'https')
    res.redirect(`https://${req.header('host')}${req.url}`);
  else
    next();
});
```

#### CORS Configuration:
```javascript
const cors = require('cors');

app.use(cors({
  origin: process.env.CORS_ORIGIN || 'http://localhost:3000',
  credentials: true,
  methods: ['GET', 'POST', 'PUT', 'DELETE'],
  allowedHeaders: ['Content-Type', 'Authorization']
}));
```

#### Rate Limiting:
```javascript
const rateLimit = require('express-rate-limit');

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100, // limit each IP to 100 requests per windowMs
  message: 'Too many requests from this IP'
});

app.use('/api/', limiter);
```

#### Input Validation:
```javascript
const { body, validationResult } = require('express-validator');

app.post('/products', [
  body('name').isLength({ min: 3 }),
  body('category').isIn(['deposits', 'mutual-funds', 'savings', 'bonds']),
  body('rate').isFloat({ min: 0, max: 100 })
], (req, res) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ errors: errors.array() });
  }
  // Process request
});
```

### 4. Database Security

#### SQL Injection Prevention:
```javascript
// Use parameterized queries
const query = 'SELECT * FROM products WHERE id = ?';
db.query(query, [productId], (err, results) => {
  // Handle results
});

// NEVER use string concatenation
// ❌ BAD: `SELECT * FROM products WHERE id = '${productId}'`
```

#### Principle of Least Privilege:
```sql
-- Create separate database users with limited permissions
CREATE USER 'app_user'@'localhost' IDENTIFIED BY 'strong_password';
GRANT SELECT, INSERT, UPDATE ON finsevdemo_db.* TO 'app_user'@'localhost';

-- Read-only user for reporting
CREATE USER 'report_user'@'localhost' IDENTIFIED BY 'another_strong_password';
GRANT SELECT ON finsevdemo_db.* TO 'report_user'@'localhost';
```

#### Enable Audit Logging:
```sql
SET GLOBAL general_log = 'ON';
SET GLOBAL log_output = 'TABLE';

-- Query audit logs
SELECT * FROM mysql.general_log WHERE user_host LIKE '%app_user%';
```

### 5. Infrastructure Security

#### Network Configuration:
- Use VPC (Virtual Private Cloud) to isolate resources
- Implement security groups with strict ingress/egress rules
- Place database in private subnet, not accessible from internet
- Use NAT gateway for outbound traffic

#### DDoS & WAF Protection:
```
CloudFlare Configuration:
├── DDoS Protection (automatic)
├── Web Application Firewall (WAF)
│   ├── Managed rules
│   ├── Bot management
│   └── Rate limiting
└── SSL/TLS encryption
```

#### Secrets Management:
```bash
# AWS Secrets Manager
aws secretsmanager create-secret \
  --name finsevdemo/db-password \
  --secret-string '{"username":"admin","password":"secure_password"}'

# Retrieve secret
aws secretsmanager get-secret-value --secret-id finsevdemo/db-password
```

### 6. Code Security

#### Dependency Scanning:
```bash
# Check for vulnerabilities
npm audit

# Fix vulnerabilities
npm audit fix

# Update dependencies safely
npm update
```

#### Secrets in Code:
```bash
# Scan for hardcoded secrets
npm install -g git-secrets
git secrets --install
git secrets --register-aws
```

### 7. Compliance & Regulations

#### Financial Services Compliance:
- ✅ GDPR - Personal data protection
- ✅ PCI DSS - Payment card security
- ✅ SOC 2 Type II - Security controls
- ✅ RBI Guidelines - Financial services regulations
- ✅ ISO 27001 - Information security management

#### Data Retention Policy:
```
- User activity logs: 90 days
- Transaction records: 7 years
- Audit logs: 5 years
- Backup retention: 30 days (monthly), 1 year (yearly)
```

### 8. Monitoring & Alerting

#### Set Up Alerts:
```bash
# Example: Sentry for error tracking
npm install @sentry/node

# Initialize in app
const Sentry = require('@sentry/node');
Sentry.init({ dsn: process.env.SENTRY_DSN });
```

#### Log Security Events:
```javascript
// Log authentication failures
app.post('/login', (req, res) => {
  try {
    // authentication logic
  } catch (error) {
    logger.warn({
      event: 'authentication_failed',
      username: req.body.username,
      ip: req.ip,
      timestamp: new Date()
    });
  }
});
```

### 9. Security Checklist

- [ ] All environment variables configured
- [ ] HTTPS/SSL enabled in production
- [ ] Database user with least privileges created
- [ ] CORS properly configured
- [ ] Rate limiting enabled
- [ ] Input validation on all endpoints
- [ ] Dependency vulnerabilities fixed
- [ ] Secrets not committed to repository
- [ ] Backup and recovery plan documented
- [ ] Monitoring and alerting configured
- [ ] Regular security audits scheduled
- [ ] Incident response plan created
- [ ] Data encryption at rest and in transit
- [ ] Access logs enabled
- [ ] Security headers configured (CSP, HSTS, X-Frame-Options)

---

## Testing

### Acceptance Testing (Gherkin/BDD)

```bash
# Install Cucumber CLI
npm install -g @cucumber/cucumber

# Run feature tests
cucumber-js tests/features/

# Run specific feature
cucumber-js tests/features/01-homepage.feature
```

**Example Gherkin Scenario:**
```gherkin
Feature: Product Discovery
  Scenario: User filters products by category
    Given I am on the products page
    When I click the "Deposits" filter
    Then I should see only deposit products
    And the product count should be greater than 0
```

### API Testing

```bash
# Run API tests
npm run test:api

# Run with coverage
npm run test:api:coverage
```

**Example API Test:**
```bash
curl -X POST http://localhost:3000/compare \
  -H "Content-Type: application/json" \
  -d '{"productIds":["prod-001","prod-002"]}' \
  | jq '.comparison | length'
```

### Accessibility Testing

```bash
# Run WCAG 2.1 AA tests
npm run test:a11y

# Generate accessibility report
npm run test:a11y:report
```

### Performance Testing

```bash
# Run performance tests
npm run test:performance

# Load testing (simulate 100 concurrent users)
npm run test:load -- --users 100 --duration 60s
```

### Running All Tests

```bash
# Full test suite
npm run test

# With coverage report
npm run test:coverage

# Generate HTML report
npm run test:report

# Open report
open coverage/index.html
```

---

## Troubleshooting

### Common Issues

#### Port Already in Use
```bash
# Windows
netstat -ano | findstr :3000
taskkill /PID <PID> /F

# macOS/Linux
lsof -i :3000
kill -9 <PID>
```

#### Database Connection Failed
```javascript
// Check connection string
Error: connect ECONNREFUSED 127.0.0.1:3306

// Solutions:
1. Verify MySQL is running
2. Check DB_HOST, DB_PORT in .env
3. Verify DB_USER and DB_PASSWORD
4. Ensure database exists: SHOW DATABASES;
```

#### CORS Error
```javascript
// Error: Access to XMLHttpRequest blocked by CORS policy

// Solution: Update .env
CORS_ORIGIN=http://localhost:8000
// Or in code:
app.use(cors({
  origin: ['http://localhost:8000', 'http://localhost:3000'],
  credentials: true
}));
```

#### Module Not Found
```bash
# Error: Cannot find module 'express'

# Solutions:
npm install
npm ci  # Use for CI/CD environments
```

#### Out of Memory
```bash
# Increase Node memory allocation
node --max-old-space-size=4096 api/server.js

# Or set environment variable
NODE_OPTIONS=--max-old-space-size=4096 npm start
```

#### Slow Performance
```bash
# Profile application
node --prof api/server.js
node --prof-process isolate-*.log > profile.txt

# Check for memory leaks
npm install -g clinic
clinic doctor -- npm start
```

### Debug Mode

```bash
# Enable debug logging
DEBUG=* npm start

# Or specific module
DEBUG=express:* npm start

# With verbose output
NODE_ENV=development npm start
```

### Health Check

```bash
# Test API health
curl http://localhost:3000/health

# Expected response
{"status":"ok","timestamp":"2025-12-26T10:30:00Z","uptime":3600}
```

---

## Contributing

### Development Workflow

1. **Create Feature Branch**
   ```bash
   git checkout -b feature/my-feature
   ```

2. **Make Changes**
   - Follow code style guide
   - Add tests for new features
   - Update documentation

3. **Test Locally**
   ```bash
   npm test
   npm run lint
   ```

4. **Commit Changes**
   ```bash
   git commit -m "feat: add new feature"
   git push origin feature/my-feature
   ```

5. **Create Pull Request**
   - Describe changes clearly
   - Link to related issues
   - Request review from team

### Code Style

- **JavaScript**: Follow [Airbnb style guide](https://github.com/airbnb/javascript)
- **SQL**: Use proper formatting and indentation
- **Comments**: Add meaningful comments for complex logic
- **Naming**: Use camelCase for variables, PascalCase for classes

### Pull Request Guidelines

- ✅ All tests passing
- ✅ Code coverage > 80%
- ✅ No security vulnerabilities
- ✅ Documentation updated
- ✅ Peer review approved

---

## Support

### Getting Help

**Documentation**: See `/documentation` folder for detailed guides

**Issues**: Create issue on [GitHub](https://github.com/poojadeolankar/FinSevDemo/issues)

**Email**: support@finsevdemo.com

**Community**: [Discord Server](https://discord.gg/finsevdemo)

### Additional Resources

- [API Documentation](./README-API.md)
- [Database Design](./documentation/DATABASE-DESIGN.md)
- [Backend Setup Guide](./documentation/BACKEND-SETUP.md)
- [Testing Guide](./playwright/README.md)
- [Infrastructure Guide](./README_Infra.md)
- [Security Review](./documentation/SECURITY-REVIEW.md)

---

## License

This project is licensed under the MIT License - see LICENSE file for details.

---

## Changelog

### Version 1.0.0 (December 26, 2025)

**Features:**
- ✅ Complete financial product platform
- ✅ Responsive frontend (mobile-first)
- ✅ Express.js backend API (5 endpoints)
- ✅ MySQL database (14 tables)
- ✅ Product comparison functionality
- ✅ Interest rate calculator
- ✅ User authentication framework
- ✅ WCAG 2.1 AA accessibility

**Testing:**
- ✅ 111 Gherkin acceptance scenarios
- ✅ 68 Playwright automated tests
- ✅ API integration tests
- ✅ Accessibility test suite
- ✅ Performance benchmarks

**Documentation:**
- ✅ Complete API documentation
- ✅ Database design guide
- ✅ Deployment instructions
- ✅ Security guidelines
- ✅ Troubleshooting guide

---

## Acknowledgments

- Financial services industry standards and best practices
- Open-source community contributions
- Security guidelines from OWASP
- Accessibility standards from W3C (WCAG)

---

**Last Updated**: December 26, 2025  
**Status**: Production Ready  
**Maintainers**: FinSevDemo Team
