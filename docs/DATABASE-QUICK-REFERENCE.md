# Database Quick Reference - FinSevDemo

## 📊 Schema Overview (14 Tables)

```
PRODUCT CORE LAYER
├── product_categories (5 product types)
├── risk_profiles (5 risk levels)
└── products (main table - financial products)

PRODUCT DETAILS LAYER
├── product_features (benefits & features)
├── rates (interest rates, returns)
└── fees (charges structure)

COMPLIANCE LAYER
├── product_disclosures (risk warnings, legal)
├── regulatory_compliance (SEBI, RBI, IRDA compliance)
├── product_approvals (multi-stage workflow)
└── product_documents (brochures, terms, KFS)

AUDIT & HISTORY LAYER
├── audit_log (immutable change history)
├── product_version_history (version control)
├── product_metrics (performance tracking)
└── product_comparison (pre-calculated comparisons)
```

---

## 🔑 Primary Keys & Foreign Keys

| Table | PK | FK | Parent |
|-------|----|----|--------|
| products | product_id | category_id, risk_id | product_categories, risk_profiles |
| rates | rate_id | product_id | products |
| fees | fee_id | product_id | products |
| product_features | feature_id | product_id | products |
| product_disclosures | disclosure_id | product_id | products |
| product_approvals | approval_id | product_id | products |
| regulatory_compliance | compliance_id | product_id | products |
| product_metrics | metric_id | product_id | products |
| product_documents | document_id | product_id | products |
| product_comparison | comparison_id | product_id_1, product_id_2 | products |
| product_version_history | version_id | product_id | products |
| audit_log | audit_id | (none) | — |

---

## 💾 Data Types Reference

| Use Case | Data Type | Range/Size | Example |
|----------|-----------|-----------|---------|
| Monetary amounts | DECIMAL(15,2) | 999,999,999,999.99 | 10000.00 |
| Interest rates | DECIMAL(5,3) | 0-99.999 | 6.500 |
| Counts | INT | -2.1B to +2.1B | 2543 |
| Percentages | DECIMAL(5,2) | 0-99.99 | 45.75 |
| Dates | DATE | — | 2025-12-24 |
| Timestamps | TIMESTAMP | — | 2025-12-24 10:30:00 |
| IDs | VARCHAR(20-30) | — | prod-001, rate-FD-30d |
| Names | VARCHAR(50-100) | — | Fixed Deposit Pro |
| Descriptions | TEXT | 65KB | Large content |
| JSON data | JSON | — | {"key": "value"} |
| Boolean | BOOLEAN | — | TRUE / FALSE |
| Enums | ENUM | — | 'days', 'months', 'years' |

---

## 📋 Audit Metadata Columns (Every Table)

Every table includes audit columns for compliance:

| Column | Type | Purpose |
|--------|------|---------|
| created_at | TIMESTAMP | When record created |
| updated_at | TIMESTAMP | When last updated |
| created_by | VARCHAR(50) | Who created it |
| updated_by | VARCHAR(50) | Who last modified |
| is_deleted | BOOLEAN | Soft delete flag |
| deleted_at | TIMESTAMP | When soft deleted |
| deleted_by | VARCHAR(50) | Who soft deleted |

---

## 🚀 Quick SQL Commands

### Create Database
```sql
CREATE DATABASE finsevdemo_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE finsevdemo_db;
```

### Load Schema
```bash
mysql -u root -p finsevdemo_db < schema.sql
```

### Verify Tables
```sql
SHOW TABLES;                    -- All 14 tables
SHOW VIEWS;                     -- All 4 views
SELECT COUNT(*) FROM products;  -- Record count
```

### View Current Products
```sql
SELECT * FROM vw_active_products_with_category;
```

### Get Product Rates
```sql
SELECT * FROM vw_current_rates WHERE product_id = 'prod-001';
```

### View Audit Trail
```sql
SELECT * FROM audit_log 
WHERE entity_type = 'products' AND entity_id = 'prod-001'
ORDER BY audit_timestamp DESC;
```

---

## 🔐 Security Features Built-In

| Feature | Implementation | Benefit |
|---------|-----------------|---------|
| **Soft Deletes** | is_deleted, deleted_at, deleted_by columns | Data recovery capability |
| **Audit Trail** | audit_log table (immutable) | Complete change history |
| **Version Control** | product_version_history table | Track all versions |
| **User Tracking** | created_by, updated_by columns | Know who made changes |
| **Timestamp Tracking** | created_at, updated_at | Know when changes made |
| **IP Logging** | ip_address in audit_log | Compliance tracking |
| **Transaction IDs** | transaction_id in audit_log | Group related changes |
| **Approval Workflow** | product_approvals table | Multi-stage validation |
| **Compliance Matrix** | regulatory_compliance table | Audit readiness |

---

## 📊 Sample Data Included

### Risk Profiles (5)
- Very Low (VL): Conservative
- Low (L): Safe
- Medium (M): Balanced
- High (H): Growth-oriented
- Very High (VH): Aggressive

### Product Categories (5)
- Fixed Deposits (FD)
- Mutual Funds (MF)
- Savings Accounts (SA)
- Bonds (BOND)
- Commodities (COMM)

### Initial Product (1)
- prod-001: Fixed Deposit Pro
  - Min: ₹10,000 | Max: ₹50,00,000
  - Tenure: 7-120 days
  - Rating: 4.8/5 (2,543 reviews)

### Sample Rates (1 product entry)
- 6.5% for 7-30 days
- Can add more via INSERT

---

## 🔄 Relationships Map

```
product_categories ──┐
                     ├──> products <──┬─── risk_profiles
                                      ├─── product_features
                                      ├─── rates
                                      ├─── fees
                                      ├─── product_disclosures
                                      ├─── product_approvals
                                      ├─── regulatory_compliance
                                      ├─── product_metrics
                                      ├─── product_documents
                                      ├─── product_version_history
                                      └─── (audit_log references via entity_id)
```

---

## 📈 Performance Indexes

Indexes created for fast queries:

| Index | Table | Columns | Purpose |
|-------|-------|---------|---------|
| PRIMARY | products | product_id | Record retrieval |
| FK | products | category_id, risk_id | Category/risk lookups |
| SEARCH | products | (name, category, active) | Product search |
| ACTIVE | rates | (product_id, active, date) | Current rates query |
| DATE | audit_log | (timestamp, entity_type) | Audit history |
| WORKFLOW | approvals | (product_id, stage, status) | Approval tracking |

---

## 📝 Views (4 Pre-calculated Queries)

### 1. vw_current_rates
```sql
-- Active rates valid today
SELECT rate_id, product_name, rate_percentage, 
       effective_rate_percentage FROM vw_current_rates;
```

### 2. vw_active_products_with_category
```sql
-- All active products with category and risk
SELECT product_name, category_name, risk_level, 
       customer_rating FROM vw_active_products_with_category;
```

### 3. vw_product_latest_metrics
```sql
-- Latest metrics per product
SELECT product_name, total_investors, aum, 
       customer_satisfaction_score FROM vw_product_latest_metrics;
```

### 4. vw_product_fees_overview
```sql
-- Fee summary by type
SELECT product_name, fee_type, fee_names, fee_count 
FROM vw_product_fees_overview;
```

---

## 🔧 Stored Procedures (2)

### sp_get_product_details(product_id)
Returns complete product data in one call:
- Product info
- All rates
- All fees
- All disclosures
- All features

**Usage**:
```sql
CALL sp_get_product_details('prod-001');
```

### sp_log_product_change(...)
Logs changes to audit_log table.

**Parameters**:
- product_id
- operation (INSERT/UPDATE/DELETE)
- old_values (JSON)
- new_values (JSON)
- user_id, user_name

---

## 🎯 Common Operations

### Add New Product
```sql
INSERT INTO products (
  product_id, product_name, category_id, risk_id,
  description, min_investment, max_investment,
  tenure_min, tenure_max, tenure_unit,
  customer_rating, is_active
) VALUES (
  'prod-new', 'New Product Name', 1, 3,
  'Description here', 5000, NULL, 1, 5, 'years',
  0.00, TRUE
);
```

### Add Rates for Product
```sql
INSERT INTO rates (
  rate_id, product_id, rate_type, rate_percentage,
  effective_rate_percentage, effective_from, is_active
) VALUES (
  'rate-new-01', 'prod-new', 'Mutual Fund', 12.5, 12.8,
  '2025-12-24', TRUE
);
```

### Add Fees
```sql
INSERT INTO fees (
  product_id, fee_type, fee_name, fee_amount,
  effective_from, is_active
) VALUES (
  'prod-new', 'processing', 'Processing Fee', 100.00,
  '2025-12-24', TRUE
);
```

### Add Disclosure
```sql
INSERT INTO product_disclosures (
  product_id, disclosure_type, disclosure_title,
  disclosure_content, regulation_code, effective_from, is_active
) VALUES (
  'prod-new', 'RISK', 'Investment Risk',
  'Past performance is not indicative of future returns',
  'SEBI', '2025-12-24', TRUE
);
```

### Update Product Rating
```sql
UPDATE products
SET customer_rating = 4.9, updated_at = NOW()
WHERE product_id = 'prod-001';
```

### Soft Delete Product
```sql
UPDATE products
SET is_deleted = TRUE, deleted_at = NOW(), deleted_by = 'admin'
WHERE product_id = 'prod-001';
```

### View Change History
```sql
SELECT operation_type, old_values, new_values, user_name, audit_timestamp
FROM audit_log
WHERE entity_id = 'prod-001'
ORDER BY audit_timestamp DESC;
```

---

## 🔍 Compliance Reports

### Compliance Status by Product
```sql
SELECT p.product_name, rc.regulation_type, rc.is_compliant,
       rc.last_audit_date, rc.next_audit_date
FROM regulatory_compliance rc
JOIN products p ON rc.product_id = p.product_id
ORDER BY p.product_name, rc.regulation_type;
```

### Approval Status
```sql
SELECT p.product_name, pa.approval_stage, pa.approval_status,
       pa.reviewer_name, pa.approval_date
FROM product_approvals pa
JOIN products p ON pa.product_id = p.product_id
ORDER BY p.product_name, pa.approval_stage;
```

### Change Audit Trail
```sql
SELECT DATE(audit_timestamp) as change_date, 
       COUNT(*) as changes,
       GROUP_CONCAT(DISTINCT user_name) as users
FROM audit_log
WHERE entity_type = 'products'
GROUP BY DATE(audit_timestamp)
ORDER BY change_date DESC;
```

---

## 🔐 User Permissions

### App User (Read/Write)
```sql
GRANT SELECT, INSERT, UPDATE, DELETE ON finsevdemo_db.* 
TO 'finsev_app'@'localhost';
GRANT EXECUTE ON PROCEDURE finsevdemo_db.sp_get_product_details 
TO 'finsev_app'@'localhost';
```

### Report User (Read-only)
```sql
GRANT SELECT ON finsevdemo_db.* 
TO 'finsev_report'@'localhost';
```

### Audit User (Append-only)
```sql
GRANT INSERT, SELECT ON finsevdemo_db.audit_log 
TO 'finsev_audit'@'localhost';
```

---

## 🚨 Backup Commands

### Full Backup
```bash
mysqldump -u root -p finsevdemo_db > backup_$(date +%Y%m%d_%H%M%S).sql
```

### Restore
```bash
mysql -u root -p finsevdemo_db < backup_20251224_103000.sql
```

---

## 📞 Help & Documentation

- **Full Schema**: See [schema.sql](schema.sql)
- **Design Details**: See [DATABASE-DESIGN.md](DATABASE-DESIGN.md)
- **Setup Guide**: See [DATABASE-SETUP.md](DATABASE-SETUP.md)

---

**Version**: 1.0.0  
**Created**: December 24, 2025  
**Status**: ✅ Production Ready
