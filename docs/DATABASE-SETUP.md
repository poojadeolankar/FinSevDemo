# FinSevDemo Database Setup Guide

## 🚀 Quick Start

### Prerequisites
- MySQL 5.7+ or MariaDB 10.3+
- Command-line access to MySQL
- Database admin credentials

### Installation Steps

#### Step 1: Create Database
```sql
CREATE DATABASE finsevdemo_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE finsevdemo_db;
```

#### Step 2: Run Schema
```bash
mysql -u root -p finsevdemo_db < schema.sql
```

Or via MySQL shell:
```sql
SOURCE /path/to/schema.sql;
```

#### Step 3: Verify Installation
```sql
-- List all tables
SHOW TABLES;

-- Expected output (14 tables):
-- product_categories, risk_profiles, products, product_features
-- rates, fees, product_disclosures, product_comparison
-- audit_log, product_version_history, product_approvals
-- regulatory_compliance, product_metrics, product_documents

-- Verify views
SHOW VIEWS;

-- Count records
SELECT COUNT(*) FROM product_categories;
SELECT COUNT(*) FROM risk_profiles;
SELECT COUNT(*) FROM products;
```

---

## 📊 Database Structure Summary

### 14 Tables

| Layer | Tables | Purpose |
|-------|--------|---------|
| **Core** | products, product_categories, risk_profiles | Product master data |
| **Details** | product_features, rates, fees | Pricing & features |
| **Compliance** | product_disclosures, regulatory_compliance, product_approvals | Regulatory info |
| **Audit** | audit_log, product_version_history, product_metrics | Change tracking |
| **Supporting** | product_comparison, product_documents | Helper data |

### 4 Views

1. `vw_current_rates` - Active rates for today
2. `vw_active_products_with_category` - Products with category info
3. `vw_product_latest_metrics` - Latest metrics per product
4. `vw_product_fees_overview` - Fee summary by type

### 2 Stored Procedures

1. `sp_get_product_details(product_id)` - Get full product info
2. `sp_log_product_change(...)` - Log product changes

---

## 🔑 Key Relationships

```
product_categories ──┐
                     ├──> products <──┬─── risk_profiles
                                      └─── (Many child tables)

products ──┬──> product_features
           ├──> rates
           ├──> fees
           ├──> product_disclosures
           ├──> product_approvals
           ├──> product_metrics
           ├──> product_version_history
           ├──> product_documents
           └──> regulatory_compliance
```

---

## 📝 Data Dictionary

### products (Main Table)

| Field | Type | Example | Notes |
|-------|------|---------|-------|
| product_id | VARCHAR(20) | prod-001 | PK |
| product_name | VARCHAR(100) | Fixed Deposit Pro | |
| category_id | SMALLINT | 1 | FK → product_categories |
| risk_id | TINYINT | 1 | FK → risk_profiles |
| min_investment | DECIMAL(15,2) | 10000.00 | Minimum amount |
| max_investment | DECIMAL(15,2) | 5000000.00 | NULL = unlimited |
| tenure_min | INT | 7 | |
| tenure_max | INT | 120 | |
| tenure_unit | ENUM | 'days' | days, months, years |
| customer_rating | DECIMAL(3,2) | 4.80 | 0.00-5.00 |
| is_active | BOOLEAN | 1 | Active product |
| is_deleted | BOOLEAN | 0 | Soft delete flag |

### rates (Pricing Table)

| Field | Type | Example | Notes |
|-------|------|---------|-------|
| rate_id | VARCHAR(30) | rate-001 | PK |
| product_id | VARCHAR(20) | prod-001 | FK |
| rate_type | VARCHAR(50) | Fixed Deposit | |
| rate_percentage | DECIMAL(5,3) | 6.500 | Interest rate |
| effective_rate_percentage | DECIMAL(5,3) | 6.720 | APY |
| tenure_min_days | INT | 7 | Applicable tenure |
| tenure_max_days | INT | 30 | Applicable tenure |
| senior_citizen_rate | DECIMAL(5,3) | 7.250 | Special rate |
| effective_from | DATE | 2025-12-24 | Rate start |
| effective_to | DATE | NULL | NULL = ongoing |
| is_active | BOOLEAN | 1 | Current rate |

### fees (Charges Table)

| Field | Type | Example | Notes |
|-------|------|---------|-------|
| fee_id | INT | 1 | PK |
| product_id | VARCHAR(20) | prod-001 | FK |
| fee_type | VARCHAR(50) | processing | |
| fee_name | VARCHAR(100) | Processing Fee | |
| fee_amount | DECIMAL(10,2) | 100.00 | Fixed amount |
| fee_percentage | DECIMAL(5,3) | 0.250 | Or percentage |
| is_mandatory | BOOLEAN | 1 | Required fee |
| is_active | BOOLEAN | 1 | Current fee |

### product_disclosures (Compliance)

| Field | Type | Example | Notes |
|-------|------|---------|-------|
| disclosure_id | INT | 1 | PK |
| product_id | VARCHAR(20) | prod-001 | FK |
| disclosure_type | VARCHAR(50) | RISK | |
| disclosure_title | VARCHAR(150) | Investment Risk | |
| disclosure_content | TEXT | Long text... | Full disclosure |
| is_critical | BOOLEAN | 1 | Must be shown |
| regulation_code | VARCHAR(50) | SEBI | Regulator |

### audit_log (Change History)

| Field | Type | Example | Notes |
|-------|------|---------|-------|
| audit_id | BIGINT | 1 | PK (immutable) |
| entity_type | VARCHAR(50) | products | What changed |
| entity_id | VARCHAR(100) | prod-001 | Which record |
| operation_type | VARCHAR(20) | UPDATE | INSERT/UPDATE/DELETE |
| old_values | JSON | {"rating": 4.7} | Before |
| new_values | JSON | {"rating": 4.8} | After |
| user_id | VARCHAR(50) | user123 | Who changed it |
| audit_timestamp | TIMESTAMP | 2025-12-24 10:30 | When |

---

## 🔍 Common Queries

### 1. Get All Active Products
```sql
SELECT product_id, product_name, category_name, risk_level, 
       customer_rating, min_investment
FROM vw_active_products_with_category
ORDER BY customer_rating DESC;
```

### 2. Get Current Rates for Product
```sql
SELECT rate_id, rate_type, rate_percentage, effective_rate_percentage,
       tenure_min_days, tenure_max_days, senior_citizen_rate
FROM vw_current_rates
WHERE product_id = 'prod-001'
ORDER BY tenure_min_days;
```

### 3. Get Product Fees
```sql
SELECT fee_name, fee_amount, fee_percentage, fee_type, 
       applicable_condition, waiver_condition
FROM fees
WHERE product_id = 'prod-001' AND is_active = TRUE;
```

### 4. Compare Two Products
```sql
SELECT p1.product_name as product_1, p2.product_name as product_2,
       pc.metric_name, pc.value_1, pc.value_2, pc.unit
FROM product_comparison pc
JOIN products p1 ON pc.product_id_1 = p1.product_id
JOIN products p2 ON pc.product_id_2 = p2.product_id
WHERE pc.product_id_1 = 'prod-001' AND pc.product_id_2 = 'prod-003';
```

### 5. Get Product Disclosures
```sql
SELECT disclosure_type, disclosure_title, disclosure_content,
       is_critical, regulation_code
FROM product_disclosures
WHERE product_id = 'prod-001' 
  AND is_active = TRUE
  AND effective_from <= CURDATE()
ORDER BY disclosure_order;
```

### 6. Audit Trail for Product Changes
```sql
SELECT audit_timestamp, user_name, operation_type, 
       old_values, new_values, remarks
FROM audit_log
WHERE entity_type = 'products' AND entity_id = 'prod-001'
ORDER BY audit_timestamp DESC
LIMIT 20;
```

### 7. Compliance Status
```sql
SELECT regulation_type, is_compliant, last_audit_date, 
       next_audit_date, audit_remarks
FROM regulatory_compliance
WHERE product_id = 'prod-001'
ORDER BY regulation_type;
```

### 8. Product Approval Status
```sql
SELECT approval_stage, approval_status, reviewer_name,
       approval_date, review_comments
FROM product_approvals
WHERE product_id = 'prod-001'
ORDER BY approval_stage;
```

### 9. Latest Product Metrics
```sql
SELECT p.product_name, pm.metric_date, pm.total_investors,
       pm.aum, pm.customer_satisfaction_score, pm.complaint_count
FROM vw_product_latest_metrics pm
JOIN products p ON pm.product_id = p.product_id
ORDER BY pm.metric_date DESC;
```

### 10. Product Version History
```sql
SELECT version_number, version_status, effective_from, effective_to,
       change_reason, approved_by, approval_date
FROM product_version_history
WHERE product_id = 'prod-001'
ORDER BY version_number DESC;
```

---

## 🔐 User Management

### Create Database User
```sql
-- Create user
CREATE USER 'finsev_app'@'localhost' IDENTIFIED BY 'secure_password_123';

-- Grant permissions
GRANT SELECT, INSERT, UPDATE ON finsevdemo_db.* TO 'finsev_app'@'localhost';
GRANT EXECUTE ON PROCEDURE finsevdemo_db.sp_get_product_details TO 'finsev_app'@'localhost';

-- Read-only user for reporting
CREATE USER 'finsev_report'@'localhost' IDENTIFIED BY 'report_password';
GRANT SELECT ON finsevdemo_db.* TO 'finsev_report'@'localhost';

-- Audit user (append-only to audit_log)
CREATE USER 'finsev_audit'@'localhost' IDENTIFIED BY 'audit_password';
GRANT INSERT, SELECT ON finsevdemo_db.audit_log TO 'finsev_audit'@'localhost';

-- Flush privileges
FLUSH PRIVILEGES;
```

---

## 💾 Backup & Recovery

### Create Backup
```bash
# Full database backup
mysqldump -u root -p finsevdemo_db > finsevdemo_backup_$(date +%Y%m%d).sql

# Backup with procedures and triggers
mysqldump -u root -p --routines --triggers finsevdemo_db > backup_full.sql

# Backup individual table
mysqldump -u root -p finsevdemo_db products > products_backup.sql
```

### Restore from Backup
```bash
# Full restore
mysql -u root -p finsevdemo_db < finsevdemo_backup_20251224.sql

# Restore table only
mysql -u root -p finsevdemo_db < products_backup.sql
```

---

## 🔄 Maintenance

### Optimize Tables
```sql
-- Optimize all tables for speed
OPTIMIZE TABLE products, rates, fees, product_disclosures;

-- Check table integrity
CHECK TABLE products, rates, fees;

-- Repair if needed
REPAIR TABLE products;
```

### View Table Sizes
```sql
SELECT table_name, 
       ROUND(((data_length + index_length) / 1024 / 1024), 2) AS size_mb
FROM information_schema.TABLES
WHERE table_schema = 'finsevdemo_db'
ORDER BY size_mb DESC;
```

### Analyze Query Performance
```sql
-- Enable profiling
SET profiling = 1;

-- Run query
SELECT * FROM vw_active_products_with_category;

-- View profile
SHOW PROFILES;
SHOW PROFILE FOR QUERY 1;
```

---

## 🔗 Connection Strings

### Node.js (Express)
```javascript
const mysql = require('mysql2/promise');

const connection = await mysql.createConnection({
  host: 'localhost',
  user: 'finsev_app',
  password: 'secure_password_123',
  database: 'finsevdemo_db'
});
```

### Python (SQLAlchemy)
```python
from sqlalchemy import create_engine

engine = create_engine(
  'mysql+pymysql://finsev_app:secure_password_123@localhost/finsevdemo_db'
)
```

### PHP (PDO)
```php
$pdo = new PDO(
  'mysql:host=localhost;dbname=finsevdemo_db',
  'finsev_app',
  'secure_password_123'
);
```

### Java (JDBC)
```java
String url = "jdbc:mysql://localhost:3306/finsevdemo_db";
String user = "finsev_app";
String password = "secure_password_123";

Connection conn = DriverManager.getConnection(url, user, password);
```

---

## 🎯 Initial Data Loading

### Load Sample Products
```sql
INSERT INTO products (
  product_id, product_name, category_id, risk_id,
  description, min_investment, max_investment,
  tenure_min, tenure_max, tenure_unit,
  customer_rating, total_reviews
) VALUES
('prod-001', 'Fixed Deposit Pro', 1, 1,
 'Secure fixed deposit with competitive rates',
 10000, 5000000, 7, 120, 'days',
 4.8, 2543),
('prod-002', 'Growth Fund Plus', 2, 3,
 'Diversified mutual fund portfolio',
 500, NULL, 3, NULL, 'years',
 4.6, 1287);
```

### Load Sample Rates
```sql
INSERT INTO rates (
  rate_id, product_id, rate_type, rate_percentage,
  effective_rate_percentage, effective_from, is_active
) VALUES
('rate-001', 'prod-001', 'Fixed Deposit', 6.5, 6.72, '2025-12-24', TRUE),
('rate-002', 'prod-001', 'Fixed Deposit', 7.0, 7.25, '2025-12-24', TRUE);
```

---

## ✅ Checklist

- [ ] MySQL/MariaDB installed
- [ ] Database created
- [ ] Schema loaded (schema.sql)
- [ ] All 14 tables created
- [ ] All 4 views created
- [ ] Stored procedures compiled
- [ ] Sample data loaded
- [ ] User permissions configured
- [ ] Backup strategy set up
- [ ] Connection tested from app
- [ ] Monitoring configured
- [ ] Documentation reviewed

---

## 🆘 Troubleshooting

### Schema Load Fails
```bash
# Check syntax
mysql --validate-only -u root -p < schema.sql

# Load with error reporting
mysql -u root -p --verbose finsevdemo_db < schema.sql
```

### Tables Not Created
```sql
-- Check database
USE finsevdemo_db;
SHOW TABLES;

-- Check for errors
SHOW ERRORS;
SHOW WARNINGS;
```

### Connection Refused
```bash
# Check MySQL service
systemctl status mysql

# Check port
netstat -an | grep 3306

# Test connection
mysql -u root -p -e "SELECT 1"
```

---

## 📚 References

- [MySQL Documentation](https://dev.mysql.com/doc/)
- [MariaDB Documentation](https://mariadb.com/docs/)
- [Backup Best Practices](https://dev.mysql.com/doc/refman/8.0/en/backup-and-recovery.html)

---

**Status**: ✅ Ready for Implementation  
**Version**: 1.0.0  
**Created**: December 24, 2025

See [DATABASE-DESIGN.md](DATABASE-DESIGN.md) for detailed schema documentation.
