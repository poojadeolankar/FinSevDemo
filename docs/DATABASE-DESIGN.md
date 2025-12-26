# FinSevDemo Database Design Documentation

## 📋 Overview

Production-ready relational database schema for FinSevDemo financial services platform. Designed for scalability, compliance, and comprehensive audit trails.

**Database Type**: MySQL/MariaDB 5.7+  
**Schema Version**: 1.0.0  
**Created**: December 24, 2025

---

## 🏗️ Database Architecture

### Core Concept: Multi-Layer Data Model

```
┌─────────────────────────────────────┐
│  PRODUCT INFORMATION LAYER          │
├─────────────────────────────────────┤
│ • Products (main)                   │
│ • Product Categories                │
│ • Risk Profiles                      │
│ • Product Features                  │
└─────────────────────────────────────┘
           ↓
┌─────────────────────────────────────┐
│  PRICING & RATE LAYER               │
├─────────────────────────────────────┤
│ • Rates (interest/returns)           │
│ • Fees & Charges                    │
│ • Comparison Matrix                 │
└─────────────────────────────────────┘
           ↓
┌─────────────────────────────────────┐
│  COMPLIANCE & DISCLOSURE LAYER      │
├─────────────────────────────────────┤
│ • Disclosures (risk, legal, tax)    │
│ • Regulatory Compliance             │
│ • Approvals & Workflow              │
│ • Documents                         │
└─────────────────────────────────────┘
           ↓
┌─────────────────────────────────────┐
│  AUDIT & HISTORY LAYER              │
├─────────────────────────────────────┤
│ • Audit Log (complete trail)        │
│ • Version History                   │
│ • Product Metrics                   │
└─────────────────────────────────────┘
```

---

## 📊 Table Structure Details

### 1. PRODUCT_CATEGORIES
**Purpose**: Master list of product types

| Column | Type | Constraints | Notes |
|--------|------|-------------|-------|
| category_id | SMALLINT | PK, AI | Primary key |
| category_name | VARCHAR(50) | UNIQUE, NOT NULL | e.g., "Fixed Deposits" |
| category_code | VARCHAR(20) | UNIQUE, NOT NULL | e.g., "FD" |
| description | TEXT | | Category details |
| is_active | BOOLEAN | DEFAULT TRUE | Soft delete flag |
| created_at | TIMESTAMP | DEFAULT NOW | Creation time |
| updated_at | TIMESTAMP | ON UPDATE | Last modification |
| created_by | VARCHAR(50) | | Audit: who created |
| updated_by | VARCHAR(50) | | Audit: who modified |

**Sample Data**:
- Fixed Deposits (FD)
- Mutual Funds (MF)
- Savings Accounts (SA)
- Bonds (BOND)
- Commodities (COMM)

---

### 2. RISK_PROFILES
**Purpose**: Risk classification levels

| Column | Type | Notes |
|--------|------|-------|
| risk_id | TINYINT | PK, AI |
| risk_level | VARCHAR(20) | UNIQUE: Very Low, Low, Medium, High, Very High |
| risk_code | VARCHAR(10) | UNIQUE: VL, L, M, H, VH |
| description | VARCHAR(255) | Risk level explanation |
| min_rating | DECIMAL(2,1) | Minimum customer rating |
| max_rating | DECIMAL(2,1) | Maximum customer rating |

**Sample Data**:
- VL (Very Low): 1.0-2.0 rating
- L (Low): 2.0-3.0 rating
- M (Medium): 3.0-4.0 rating
- H (High): 4.0-4.5 rating
- VH (Very High): 4.5-5.0 rating

---

### 3. PRODUCTS (MAIN TABLE)
**Purpose**: Core product information

| Column | Type | Notes |
|--------|------|-------|
| product_id | VARCHAR(20) | PK: e.g., "prod-001" |
| product_name | VARCHAR(100) | Display name |
| category_id | SMALLINT | FK to product_categories |
| risk_id | TINYINT | FK to risk_profiles |
| description | TEXT | Full product description |
| short_description | VARCHAR(255) | Marketing summary |
| min_investment | DECIMAL(15,2) | Minimum investment amount |
| max_investment | DECIMAL(15,2) | NULL if unlimited |
| tenure_min | INT | Minimum tenure in units |
| tenure_max | INT | Maximum tenure (NULL if no limit) |
| tenure_unit | ENUM | 'days', 'months', 'years' |
| kyc_requirement | ENUM | 'none', 'basic', 'full' |
| is_active | BOOLEAN | Active product flag |
| is_featured | BOOLEAN | Featured on homepage |
| customer_rating | DECIMAL(3,2) | 0.00-5.00 scale |
| total_reviews | INT | Number of reviews |
| total_investors | INT | Investor count |
| aum | DECIMAL(15,2) | Assets under management |
| Audit columns | | created_at, updated_at, created_by, updated_by |
| Soft delete | | is_deleted, deleted_at, deleted_by |

**Indexes**:
- PK: product_id
- FK: category_id, risk_id
- Search: (product_name, category_id, is_active)
- Filter: is_active, is_featured, kyc_requirement

**Constraints**:
```sql
CHECK (max_investment IS NULL OR min_investment <= max_investment)
CHECK (tenure_min IS NULL OR tenure_min > 0)
```

---

### 4. PRODUCT_FEATURES
**Purpose**: Detailed benefits and features list

| Column | Type | Notes |
|--------|------|-------|
| feature_id | INT | PK, AI |
| product_id | VARCHAR(20) | FK to products |
| feature_name | VARCHAR(100) | Feature title |
| feature_description | TEXT | Detailed description |
| feature_order | TINYINT | Display order (0-255) |
| is_active | BOOLEAN | Soft delete |
| created_at | TIMESTAMP | Creation time |

**Sample**:
- Feature 1: "Interest accrual on monthly basis"
- Feature 2: "Auto-renewal option"
- Feature 3: "Partial withdrawal allowed"

---

### 5. RATES
**Purpose**: Interest rates and returns management

| Column | Type | Notes |
|--------|------|-------|
| rate_id | VARCHAR(30) | PK: "rate-001", "rate-FD-30d" |
| product_id | VARCHAR(20) | FK to products |
| rate_type | VARCHAR(50) | "Fixed Deposit", "Mutual Fund", "Savings Account" |
| rate_tenure | VARCHAR(100) | "7-30 days", "1-3 years" |
| tenure_min_days | INT | Tenure range start |
| tenure_max_days | INT | Tenure range end |
| rate_percentage | DECIMAL(5,3) | Interest/return rate (0-100) |
| effective_rate_percentage | DECIMAL(5,3) | APY or effective rate |
| compounding_frequency | VARCHAR(20) | daily, monthly, quarterly, annual |
| min_balance | DECIMAL(15,2) | Applicable balance range |
| max_balance | DECIMAL(15,2) | Applicable balance range |
| senior_citizen_rate | DECIMAL(5,3) | Special rates for senior citizens |
| nri_rate | DECIMAL(5,3) | Special rates for NRI |
| effective_from | DATE | Rate effective date |
| effective_to | DATE | Rate expiry date (NULL = ongoing) |
| taxation_category | VARCHAR(50) | taxable, tax-free, sec80c |
| is_active | BOOLEAN | Current rate flag |
| rate_change_indicator | VARCHAR(20) | UP, DOWN, STABLE |
| Audit columns | | created_at, updated_at, created_by, updated_by |

**Constraints**:
```sql
CHECK (rate_percentage >= 0 AND rate_percentage <= 100)
```

**Indexes**:
- PK: rate_id
- FK: product_id
- Filter: (product_id, is_active, effective_from)
- Type: rate_type

---

### 6. FEES
**Purpose**: Complete fee structure management

| Column | Type | Notes |
|--------|------|-------|
| fee_id | INT | PK, AI |
| product_id | VARCHAR(20) | FK to products |
| fee_type | VARCHAR(50) | "processing", "maintenance", "exit_load", "making_charge" |
| fee_name | VARCHAR(100) | Display name |
| fee_amount | DECIMAL(10,2) | Fixed fee (e.g., ₹100) |
| fee_percentage | DECIMAL(5,3) | Percentage fee (e.g., 0.25%) |
| calculation_basis | VARCHAR(100) | "on principal", "on amount", "percentage" |
| applicable_condition | VARCHAR(255) | When fee applies |
| waiver_condition | VARCHAR(255) | When fee is waived |
| effective_from | DATE | Fee effective date |
| effective_to | DATE | Fee expiry date |
| is_active | BOOLEAN | Active fee flag |
| is_mandatory | BOOLEAN | Required vs optional |
| fee_order | TINYINT | Display order |
| Audit columns | | created_at, updated_at, created_by, updated_by |

**Sample**:
- Processing Fee: ₹100, mandatory
- Exit Load: 0.25%, waived after 1 year
- Maintenance: ₹0, complimentary

**Constraints**:
```sql
CHECK (fee_percentage IS NULL OR fee_percentage >= 0 AND fee_percentage <= 100)
```

---

### 7. PRODUCT_DISCLOSURES
**Purpose**: Regulatory disclosures and risk warnings

| Column | Type | Notes |
|--------|------|-------|
| disclosure_id | INT | PK, AI |
| product_id | VARCHAR(20) | FK to products |
| disclosure_type | VARCHAR(50) | RISK, REGULATORY, TAX, LEGAL, DISCLAIMER |
| disclosure_title | VARCHAR(150) | Title of disclosure |
| disclosure_content | TEXT | Full disclosure text |
| disclosure_order | INT | Display order |
| is_critical | BOOLEAN | Critical disclosure flag |
| regulation_code | VARCHAR(50) | SEBI, RBI, IRDA, INCOME_TAX |
| requires_acknowledgment | BOOLEAN | User must acknowledge |
| effective_from | DATE | Disclosure effective date |
| effective_to | DATE | Disclosure expiry date |
| is_active | BOOLEAN | Active disclosure flag |
| Audit columns | | created_at, updated_at, created_by, updated_by |

**Types**:
- **RISK**: "Past performance is not indicative of future returns"
- **REGULATORY**: Compliance with SEBI regulations
- **TAX**: Tax implications and deductions
- **LEGAL**: Terms and conditions
- **DISCLAIMER**: Liability disclaimers

---

### 8. PRODUCT_COMPARISON
**Purpose**: Pre-calculated comparison metrics

| Column | Type | Notes |
|--------|------|-------|
| comparison_id | INT | PK, AI |
| product_id_1 | VARCHAR(20) | FK: First product |
| product_id_2 | VARCHAR(20) | FK: Second product |
| metric_name | VARCHAR(100) | "Interest Rate", "Minimum Amount", "Risk" |
| value_1 | VARCHAR(255) | Value for product 1 |
| value_2 | VARCHAR(255) | Value for product 2 |
| unit | VARCHAR(50) | "percent", "rupees", "days" |
| comparison_order | INT | Display order |
| created_at | TIMESTAMP | Creation time |

**Purpose**: Pre-cache comparison data for faster frontend loading.

---

### 9. AUDIT_LOG
**Purpose**: Complete audit trail of all changes

| Column | Type | Notes |
|--------|------|-------|
| audit_id | BIGINT | PK, AI: Immutable |
| entity_type | VARCHAR(50) | 'products', 'rates', 'fees', 'disclosures' |
| entity_id | VARCHAR(100) | ID of changed entity |
| operation_type | VARCHAR(20) | INSERT, UPDATE, DELETE |
| old_values | JSON | Previous values |
| new_values | JSON | New values |
| changed_fields | JSON | Array of field names changed |
| user_id | VARCHAR(50) | Who made the change |
| user_name | VARCHAR(100) | User display name |
| ip_address | VARCHAR(45) | IP for compliance |
| audit_timestamp | TIMESTAMP | When change occurred |
| transaction_id | VARCHAR(100) | Group related changes |
| remarks | VARCHAR(255) | Change description |

**Example**:
```json
{
  "audit_id": 1,
  "entity_type": "products",
  "entity_id": "prod-001",
  "operation_type": "UPDATE",
  "old_values": {"customer_rating": 4.7},
  "new_values": {"customer_rating": 4.8},
  "changed_fields": ["customer_rating"],
  "user_id": "user123",
  "user_name": "John Doe",
  "audit_timestamp": "2025-12-24 10:30:00"
}
```

**Indexes**:
- (entity_type, entity_id)
- (audit_timestamp, entity_type)
- (user_id)
- (transaction_id)

---

### 10. PRODUCT_VERSION_HISTORY
**Purpose**: Complete version control of products

| Column | Type | Notes |
|--------|------|-------|
| version_id | BIGINT | PK, AI |
| product_id | VARCHAR(20) | FK to products |
| version_number | INT | 1, 2, 3... |
| version_status | VARCHAR(20) | DRAFT, PUBLISHED, DEPRECATED |
| product_data | JSON | Complete product snapshot |
| effective_from | DATE | Version start date |
| effective_to | DATE | Version end date |
| change_reason | TEXT | Why changed |
| change_summary | VARCHAR(255) | Summary of changes |
| approved_by | VARCHAR(50) | Approval person |
| approval_date | TIMESTAMP | Approval time |
| created_at | TIMESTAMP | Creation time |
| created_by | VARCHAR(50) | Creator |

**Unique Constraint**: (product_id, version_number)

**Example**:
```json
{
  "version_id": 1,
  "product_id": "prod-001",
  "version_number": 1,
  "version_status": "PUBLISHED",
  "product_data": {
    "product_name": "Fixed Deposit Pro",
    "customer_rating": 4.8,
    ...
  },
  "change_reason": "Initial launch",
  "effective_from": "2025-12-24"
}
```

---

### 11. PRODUCT_APPROVALS
**Purpose**: Multi-stage approval workflow

| Column | Type | Notes |
|--------|------|-------|
| approval_id | INT | PK, AI |
| product_id | VARCHAR(20) | FK to products |
| approval_stage | VARCHAR(50) | INTERNAL_REVIEW → COMPLIANCE → LEGAL → FINAL |
| approval_status | VARCHAR(20) | PENDING, APPROVED, REJECTED, UNDER_REVIEW |
| reviewer_id | VARCHAR(50) | Person reviewing |
| reviewer_name | VARCHAR(100) | Reviewer name |
| review_comments | TEXT | Detailed comments |
| approval_date | TIMESTAMP | When approved |
| expected_approval_date | DATE | Target approval date |
| rejection_reason | TEXT | If rejected, why |
| created_at | TIMESTAMP | Record creation |
| updated_at | TIMESTAMP | Last update |

**Workflow Stages**:
1. Internal Review: Check data completeness
2. Compliance: Verify regulatory requirements
3. Legal: Review terms and disclosures
4. Final Approval: Executive sign-off

---

### 12. REGULATORY_COMPLIANCE
**Purpose**: Compliance tracking against regulations

| Column | Type | Notes |
|--------|------|-------|
| compliance_id | INT | PK, AI |
| product_id | VARCHAR(20) | FK to products |
| regulation_type | VARCHAR(50) | SEBI, RBI, IRDA, INCOME_TAX, GST |
| regulation_code | VARCHAR(50) | Specific regulation code |
| regulation_description | VARCHAR(255) | What regulation covers |
| compliance_requirement | TEXT | What needs to be done |
| is_compliant | BOOLEAN | Compliant status |
| last_audit_date | DATE | Last audit date |
| next_audit_date | DATE | Scheduled next audit |
| audit_remarks | TEXT | Audit findings |
| compliance_notes | TEXT | Additional notes |
| created_at | TIMESTAMP | Creation time |
| updated_at | TIMESTAMP | Last update |

**Regulators**: SEBI, RBI, IRDA, Income Tax, GST

---

### 13. PRODUCT_METRICS
**Purpose**: Performance and usage metrics

| Column | Type | Notes |
|--------|------|-------|
| metric_id | INT | PK, AI |
| product_id | VARCHAR(20) | FK to products |
| metric_date | DATE | Metric date |
| total_investors | INT | Cumulative investor count |
| new_investors_count | INT | New investors this period |
| total_inflows | DECIMAL(15,2) | Money in |
| total_outflows | DECIMAL(15,2) | Money out |
| aum | DECIMAL(15,2) | Assets under management |
| average_investment_size | DECIMAL(15,2) | Average per investor |
| customer_satisfaction_score | DECIMAL(3,2) | 0.00-5.00 |
| complaint_count | INT | Customer complaints |
| resolution_rate | DECIMAL(5,2) | % resolved |
| created_at | TIMESTAMP | Record creation |

**Unique Constraint**: (product_id, metric_date)

**Use Cases**:
- Track product performance
- Monitor customer satisfaction
- Analyze investor behavior
- Generate reports and dashboards

---

### 14. PRODUCT_DOCUMENTS
**Purpose**: Document repository

| Column | Type | Notes |
|--------|------|-------|
| document_id | INT | PK, AI |
| product_id | VARCHAR(20) | FK to products |
| document_type | VARCHAR(50) | BROCHURE, TERMS, KFS, FACTSHEET, ANNUAL_REPORT |
| document_title | VARCHAR(150) | Document title |
| document_description | TEXT | Description |
| document_url | VARCHAR(500) | S3/cloud URL |
| file_name | VARCHAR(255) | Original file name |
| file_size | INT | File size in bytes |
| file_mime_type | VARCHAR(100) | application/pdf, etc. |
| version_number | INT | Document version |
| effective_from | DATE | Document start date |
| effective_to | DATE | Document end date |
| is_active | BOOLEAN | Current version flag |
| uploaded_by | VARCHAR(50) | Uploader name |
| uploaded_date | TIMESTAMP | Upload time |

---

## 🔍 Views (Pre-calculated Queries)

### vw_current_rates
Returns active rates for current date.

```sql
SELECT rate_id, product_id, product_name, rate_type, 
       rate_percentage, effective_rate_percentage, ...
FROM rates
WHERE is_active = TRUE 
  AND effective_from <= CURDATE()
  AND (effective_to IS NULL OR effective_to >= CURDATE())
```

### vw_active_products_with_category
Shows all active products with category and risk information.

```sql
SELECT product_id, product_name, category_name, risk_level,
       min_investment, customer_rating, ...
FROM products
WHERE is_active = TRUE AND is_deleted = FALSE
```

### vw_product_latest_metrics
Latest metrics for each product.

```sql
SELECT product_id, product_name, metric_date, 
       total_investors, aum, customer_satisfaction_score, ...
FROM product_metrics
WHERE metric_date = (latest date per product)
```

### vw_product_fees_overview
Fee summary per product.

```sql
SELECT product_id, fee_type, 
       GROUP_CONCAT(fee_name), COUNT(fees), SUM(amounts)
FROM fees
WHERE is_active = TRUE
GROUP BY product_id, fee_type
```

---

## 🔐 Security & Audit Features

### Soft Deletes
Products are never permanently deleted:
```sql
is_deleted BOOLEAN DEFAULT FALSE
deleted_at TIMESTAMP NULL
deleted_by VARCHAR(50)
```

### Audit Trail
Every change is logged:
- Who made it (user_id, user_name)
- When (audit_timestamp)
- What changed (old_values, new_values)
- Why (remarks)
- From where (ip_address)

### Version Control
Product snapshots for every version with status tracking (DRAFT, PUBLISHED, DEPRECATED).

### Approval Workflow
Multi-stage approvals ensure compliance:
1. Internal Review
2. Compliance Check
3. Legal Review
4. Final Approval

---

## 🚀 Performance Optimizations

### Indexes Strategy

**Search Indexes**:
```sql
CREATE INDEX idx_products_search 
  ON products(product_name, category_id, is_active)
```

**Rate Queries**:
```sql
CREATE INDEX idx_rates_product_active 
  ON rates(product_id, is_active, effective_from)
```

**Time-based**:
```sql
CREATE INDEX idx_audit_log_date_range 
  ON audit_log(audit_timestamp, entity_type)
```

**Workflow**:
```sql
CREATE INDEX idx_approvals_workflow 
  ON product_approvals(product_id, approval_stage, approval_status)
```

---

## 📈 Data Model Benefits

✅ **Normalized Design**: Eliminates data redundancy  
✅ **Audit Trail**: Complete change history for compliance  
✅ **Version Control**: Track all product versions  
✅ **Soft Deletes**: Safe data management  
✅ **Approval Workflow**: Multi-stage validation  
✅ **Regulatory Compliance**: Track compliance status  
✅ **Performance**: Strategic indexes for query speed  
✅ **Scalability**: Ready for millions of records  
✅ **Security**: User tracking and IP logging  
✅ **Views**: Pre-calculated queries for reports  

---

## 💾 Stored Procedures

### sp_get_product_details(product_id)
Retrieves complete product data in one call:
- Product info
- All rates
- All fees
- All disclosures
- All features

### sp_log_product_change(...)
Logs all product modifications to audit_log with JSON diff.

---

## 🔄 Typical Data Flows

### Product Creation
1. Insert into `products` table
2. Insert features into `product_features`
3. Insert rates into `rates`
4. Insert fees into `fees`
5. Insert disclosures into `product_disclosures`
6. Create initial version in `product_version_history`
7. Start approval workflow in `product_approvals`
8. Log all changes in `audit_log`

### Product Update
1. Update `products` table
2. Create new version in `product_version_history`
3. Log changes in `audit_log`
4. Mark approval as pending if substantive change

### Product Query
1. Query via `vw_active_products_with_category` view
2. Get rates from `vw_current_rates` view
3. Get fees with JOIN to `fees` table
4. Get metrics from `vw_product_latest_metrics` view

---

## 🔄 Constraints & Validations

```sql
-- Investment range validation
CHECK (max_investment IS NULL OR min_investment <= max_investment)

-- Positive tenure
CHECK (tenure_min IS NULL OR tenure_min > 0)

-- Valid rate percentage (0-100)
CHECK (rate_percentage >= 0 AND rate_percentage <= 100)

-- Valid fee percentage (0-100)
CHECK (fee_percentage IS NULL OR fee_percentage >= 0 AND fee_percentage <= 100)
```

---

## 📊 Sample Queries

### Get all active products with current rates
```sql
SELECT p.product_id, p.product_name, pc.category_name, 
       r.rate_percentage, r.effective_rate_percentage
FROM products p
JOIN product_categories pc ON p.category_id = pc.category_id
JOIN rates r ON p.product_id = r.product_id
WHERE p.is_active = TRUE AND r.is_active = TRUE
  AND r.effective_from <= CURDATE();
```

### Compare two products
```sql
SELECT pc.metric_name, pc.value_1, pc.value_2, pc.unit
FROM product_comparison pc
WHERE pc.product_id_1 = 'prod-001' 
  AND pc.product_id_2 = 'prod-003'
ORDER BY pc.comparison_order;
```

### Get audit trail for product
```sql
SELECT * FROM audit_log
WHERE entity_type = 'products' 
  AND entity_id = 'prod-001'
ORDER BY audit_timestamp DESC;
```

### Product compliance status
```sql
SELECT regulation_type, is_compliant, last_audit_date, next_audit_date
FROM regulatory_compliance
WHERE product_id = 'prod-001'
ORDER BY regulation_type;
```

---

## ✅ Implementation Checklist

- [ ] Create database: `CREATE DATABASE finsevdemo_db;`
- [ ] Run schema.sql: `mysql -u user -p finsevdemo_db < schema.sql`
- [ ] Verify tables: `SHOW TABLES;`
- [ ] Check views: `SELECT * FROM vw_active_products_with_category;`
- [ ] Test stored procedures
- [ ] Load initial data
- [ ] Create backup strategy
- [ ] Set up monitoring
- [ ] Document connection strings
- [ ] Configure user permissions

---

**Status**: ✅ Production-Ready Schema  
**Version**: 1.0.0  
**Last Updated**: December 24, 2025

See [schema.sql](schema.sql) for complete SQL implementation.
