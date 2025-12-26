-- ============================================
-- FinSevDemo Financial Services Database Schema
-- Database: finsevdemo_db
-- Version: 1.0.0
-- Created: December 24, 2025
-- ============================================

-- Create Database (if not exists)
-- CREATE DATABASE IF NOT EXISTS finsevdemo_db;
-- USE finsevdemo_db;

-- ============================================
-- 1. PRODUCT CATEGORIES
-- ============================================
CREATE TABLE product_categories (
    category_id SMALLINT PRIMARY KEY AUTO_INCREMENT,
    category_name VARCHAR(50) NOT NULL UNIQUE,
    category_code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by VARCHAR(50),
    updated_by VARCHAR(50),
    INDEX idx_category_code (category_code),
    INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Product categories like deposits, mutual funds, bonds, etc.';

-- ============================================
-- 2. RISK PROFILES
-- ============================================
CREATE TABLE risk_profiles (
    risk_id TINYINT PRIMARY KEY AUTO_INCREMENT,
    risk_level VARCHAR(20) NOT NULL UNIQUE,
    risk_code VARCHAR(10) NOT NULL UNIQUE,
    description VARCHAR(255),
    min_rating DECIMAL(2,1),
    max_rating DECIMAL(2,1),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by VARCHAR(50),
    updated_by VARCHAR(50),
    INDEX idx_risk_code (risk_code)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Risk classification levels (very-low, low, medium, high, very-high)';

-- Insert Risk Profiles
INSERT INTO risk_profiles (risk_level, risk_code, description, min_rating, max_rating) VALUES
('Very Low', 'VL', 'Conservative investments with minimal risk', 1.0, 2.0),
('Low', 'L', 'Safe investments with low volatility', 2.0, 3.0),
('Medium', 'M', 'Balanced investments with moderate risk', 3.0, 4.0),
('High', 'H', 'Growth-oriented investments with higher volatility', 4.0, 4.5),
('Very High', 'VH', 'Aggressive investments with significant volatility', 4.5, 5.0);

-- ============================================
-- 3. PRODUCTS (MAIN TABLE)
-- ============================================
CREATE TABLE products (
    product_id VARCHAR(20) PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category_id SMALLINT NOT NULL,
    risk_id TINYINT NOT NULL,
    description TEXT,
    short_description VARCHAR(255),
    min_investment DECIMAL(15,2) NOT NULL,
    max_investment DECIMAL(15,2),
    tenure_min INT,
    tenure_max INT,
    tenure_unit ENUM('days', 'months', 'years'),
    kyc_requirement ENUM('none', 'basic', 'full') DEFAULT 'basic',
    is_active BOOLEAN DEFAULT TRUE,
    is_featured BOOLEAN DEFAULT FALSE,
    customer_rating DECIMAL(3,2),
    total_reviews INT DEFAULT 0,
    total_investors INT DEFAULT 0,
    aum DECIMAL(15,2) COMMENT 'Assets under management',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by VARCHAR(50),
    updated_by VARCHAR(50),
    is_deleted BOOLEAN DEFAULT FALSE,
    deleted_at TIMESTAMP NULL,
    deleted_by VARCHAR(50),
    FOREIGN KEY (category_id) REFERENCES product_categories(category_id),
    FOREIGN KEY (risk_id) REFERENCES risk_profiles(risk_id),
    INDEX idx_category_id (category_id),
    INDEX idx_risk_id (risk_id),
    INDEX idx_is_active (is_active),
    INDEX idx_is_featured (is_featured),
    INDEX idx_customer_rating (customer_rating),
    INDEX idx_kyc_requirement (kyc_requirement)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Core products table with basic product information';

-- ============================================
-- 4. PRODUCT FEATURES
-- ============================================
CREATE TABLE product_features (
    feature_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id VARCHAR(20) NOT NULL,
    feature_name VARCHAR(100) NOT NULL,
    feature_description TEXT,
    feature_order TINYINT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_id (product_id),
    INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Product features and benefits listing';

-- ============================================
-- 5. INTEREST RATES / RETURNS
-- ============================================
CREATE TABLE rates (
    rate_id VARCHAR(30) PRIMARY KEY,
    product_id VARCHAR(20) NOT NULL,
    rate_type VARCHAR(50) NOT NULL,
    rate_tenure VARCHAR(100),
    tenure_min_days INT,
    tenure_max_days INT,
    rate_percentage DECIMAL(5,3) NOT NULL,
    effective_rate_percentage DECIMAL(5,3),
    compounding_frequency VARCHAR(20),
    min_balance DECIMAL(15,2),
    max_balance DECIMAL(15,2),
    senior_citizen_rate DECIMAL(5,3),
    nri_rate DECIMAL(5,3),
    effective_from DATE NOT NULL,
    effective_to DATE,
    taxation_category VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    rate_change_indicator VARCHAR(20) COMMENT 'UP, DOWN, STABLE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by VARCHAR(50),
    updated_by VARCHAR(50),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_id (product_id),
    INDEX idx_effective_from (effective_from),
    INDEX idx_is_active (is_active),
    INDEX idx_rate_type (rate_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Interest rates and returns for financial products';

-- ============================================
-- 6. FEES & CHARGES
-- ============================================
CREATE TABLE fees (
    fee_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id VARCHAR(20) NOT NULL,
    fee_type VARCHAR(50) NOT NULL,
    fee_name VARCHAR(100) NOT NULL,
    fee_amount DECIMAL(10,2),
    fee_percentage DECIMAL(5,3),
    calculation_basis VARCHAR(100) COMMENT 'on principal, on amount, percentage',
    applicable_condition VARCHAR(255),
    waiver_condition VARCHAR(255),
    effective_from DATE NOT NULL,
    effective_to DATE,
    is_active BOOLEAN DEFAULT TRUE,
    is_mandatory BOOLEAN DEFAULT TRUE,
    fee_order TINYINT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by VARCHAR(50),
    updated_by VARCHAR(50),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_id (product_id),
    INDEX idx_fee_type (fee_type),
    INDEX idx_is_active (is_active)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Product fees and charges structure';

-- ============================================
-- 7. DISCLOSURES & REGULATORY
-- ============================================
CREATE TABLE product_disclosures (
    disclosure_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id VARCHAR(20) NOT NULL,
    disclosure_type VARCHAR(50) NOT NULL COMMENT 'RISK, REGULATORY, TAX, LEGAL, DISCLAIMER',
    disclosure_title VARCHAR(150) NOT NULL,
    disclosure_content TEXT NOT NULL,
    disclosure_order INT DEFAULT 0,
    is_critical BOOLEAN DEFAULT FALSE,
    regulation_code VARCHAR(50) COMMENT 'SEBI, IRDA, RBI, etc.',
    requires_acknowledgment BOOLEAN DEFAULT TRUE,
    effective_from DATE NOT NULL,
    effective_to DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    created_by VARCHAR(50),
    updated_by VARCHAR(50),
    INDEX idx_product_id (product_id),
    INDEX idx_disclosure_type (disclosure_type),
    INDEX idx_is_critical (is_critical),
    INDEX idx_regulation_code (regulation_code),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Legal disclosures, risk warnings, and regulatory information';

-- ============================================
-- 8. PRODUCT COMPARISON MATRIX
-- ============================================
CREATE TABLE product_comparison (
    comparison_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id_1 VARCHAR(20) NOT NULL,
    product_id_2 VARCHAR(20) NOT NULL,
    metric_name VARCHAR(100) NOT NULL,
    value_1 VARCHAR(255),
    value_2 VARCHAR(255),
    unit VARCHAR(50),
    comparison_order INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id_1) REFERENCES products(product_id),
    FOREIGN KEY (product_id_2) REFERENCES products(product_id),
    INDEX idx_product_id_1 (product_id_1),
    INDEX idx_product_id_2 (product_id_2)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Pre-calculated product comparison data';

-- ============================================
-- 9. AUDIT LOG TABLE
-- ============================================
CREATE TABLE audit_log (
    audit_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    entity_type VARCHAR(50) NOT NULL COMMENT 'products, rates, fees, disclosures',
    entity_id VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL COMMENT 'INSERT, UPDATE, DELETE',
    old_values JSON,
    new_values JSON,
    changed_fields JSON COMMENT 'Array of field names changed',
    user_id VARCHAR(50),
    user_name VARCHAR(100),
    ip_address VARCHAR(45),
    audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    transaction_id VARCHAR(100),
    remarks VARCHAR(255),
    INDEX idx_entity_type (entity_type),
    INDEX idx_entity_id (entity_id),
    INDEX idx_operation_type (operation_type),
    INDEX idx_audit_timestamp (audit_timestamp),
    INDEX idx_user_id (user_id),
    INDEX idx_transaction_id (transaction_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Complete audit trail for all product modifications';

-- ============================================
-- 10. PRODUCT VERSION HISTORY
-- ============================================
CREATE TABLE product_version_history (
    version_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    product_id VARCHAR(20) NOT NULL,
    version_number INT NOT NULL,
    version_status VARCHAR(20) COMMENT 'DRAFT, PUBLISHED, DEPRECATED',
    product_data JSON NOT NULL,
    effective_from DATE NOT NULL,
    effective_to DATE,
    change_reason TEXT,
    change_summary VARCHAR(255),
    approved_by VARCHAR(50),
    approval_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    created_by VARCHAR(50),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_id (product_id),
    INDEX idx_version_number (version_number),
    INDEX idx_effective_from (effective_from),
    UNIQUE KEY unique_product_version (product_id, version_number)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Version history and change tracking for products';

-- ============================================
-- 11. PRODUCT COMPLIANCE & APPROVALS
-- ============================================
CREATE TABLE product_approvals (
    approval_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id VARCHAR(20) NOT NULL,
    approval_stage VARCHAR(50) NOT NULL COMMENT 'INTERNAL_REVIEW, COMPLIANCE, LEGAL, FINAL_APPROVAL',
    approval_status VARCHAR(20) NOT NULL COMMENT 'PENDING, APPROVED, REJECTED, UNDER_REVIEW',
    reviewer_id VARCHAR(50) NOT NULL,
    reviewer_name VARCHAR(100),
    review_comments TEXT,
    approval_date TIMESTAMP,
    expected_approval_date DATE,
    rejection_reason TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_id (product_id),
    INDEX idx_approval_stage (approval_stage),
    INDEX idx_approval_status (approval_status),
    INDEX idx_reviewer_id (reviewer_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Product approval workflow and compliance tracking';

-- ============================================
-- 12. REGULATORY COMPLIANCE MATRIX
-- ============================================
CREATE TABLE regulatory_compliance (
    compliance_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id VARCHAR(20) NOT NULL,
    regulation_type VARCHAR(50) NOT NULL COMMENT 'SEBI, RBI, IRDA, INCOME_TAX, GST',
    regulation_code VARCHAR(50) NOT NULL,
    regulation_description VARCHAR(255),
    compliance_requirement TEXT,
    is_compliant BOOLEAN DEFAULT TRUE,
    last_audit_date DATE,
    next_audit_date DATE,
    audit_remarks TEXT,
    compliance_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_id (product_id),
    INDEX idx_regulation_type (regulation_type),
    INDEX idx_is_compliant (is_compliant)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Regulatory compliance tracking per product';

-- ============================================
-- 13. PRODUCT METRICS & ANALYTICS
-- ============================================
CREATE TABLE product_metrics (
    metric_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id VARCHAR(20) NOT NULL,
    metric_date DATE NOT NULL,
    total_investors INT DEFAULT 0,
    new_investors_count INT DEFAULT 0,
    total_inflows DECIMAL(15,2),
    total_outflows DECIMAL(15,2),
    aum DECIMAL(15,2),
    average_investment_size DECIMAL(15,2),
    customer_satisfaction_score DECIMAL(3,2),
    complaint_count INT DEFAULT 0,
    resolution_rate DECIMAL(5,2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_id (product_id),
    INDEX idx_metric_date (metric_date),
    UNIQUE KEY unique_product_date (product_id, metric_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Daily/periodic metrics for product performance tracking';

-- ============================================
-- 14. PRODUCT DOCUMENTS
-- ============================================
CREATE TABLE product_documents (
    document_id INT PRIMARY KEY AUTO_INCREMENT,
    product_id VARCHAR(20) NOT NULL,
    document_type VARCHAR(50) NOT NULL COMMENT 'BROCHURE, TERMS, KFS, FACTSHEET, ANNUAL_REPORT',
    document_title VARCHAR(150) NOT NULL,
    document_description TEXT,
    document_url VARCHAR(500),
    file_name VARCHAR(255),
    file_size INT,
    file_mime_type VARCHAR(100),
    version_number INT DEFAULT 1,
    effective_from DATE NOT NULL,
    effective_to DATE,
    is_active BOOLEAN DEFAULT TRUE,
    uploaded_by VARCHAR(50),
    uploaded_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_product_id (product_id),
    INDEX idx_document_type (document_type),
    FOREIGN KEY (product_id) REFERENCES products(product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Product documentation and regulatory documents storage';

-- ============================================
-- INDEXES FOR PERFORMANCE
-- ============================================

-- Search and filter indexes
CREATE INDEX idx_products_search ON products(product_name, category_id, is_active);
CREATE INDEX idx_rates_product_active ON rates(product_id, is_active, effective_from);
CREATE INDEX idx_fees_product_active ON fees(product_id, is_active, effective_from);

-- Time-based queries
CREATE INDEX idx_audit_log_date_range ON audit_log(audit_timestamp, entity_type);
CREATE INDEX idx_version_history_dates ON product_version_history(product_id, effective_from, effective_to);

-- Compliance and approval workflow
CREATE INDEX idx_approvals_workflow ON product_approvals(product_id, approval_stage, approval_status);
CREATE INDEX idx_compliance_status ON regulatory_compliance(product_id, is_compliant);

-- ============================================
-- VIEWS FOR EASY QUERYING
-- ============================================

-- Current rates view
CREATE VIEW vw_current_rates AS
SELECT 
    r.rate_id,
    r.product_id,
    p.product_name,
    r.rate_type,
    r.rate_tenure,
    r.rate_percentage,
    r.effective_rate_percentage,
    r.compounding_frequency,
    r.senior_citizen_rate,
    r.effective_from,
    r.effective_to,
    r.is_active
FROM rates r
JOIN products p ON r.product_id = p.product_id
WHERE r.is_active = TRUE 
  AND r.effective_from <= CURDATE()
  AND (r.effective_to IS NULL OR r.effective_to >= CURDATE());

-- Active products with category view
CREATE VIEW vw_active_products_with_category AS
SELECT 
    p.product_id,
    p.product_name,
    p.description,
    pc.category_name,
    rp.risk_level,
    p.min_investment,
    p.max_investment,
    p.tenure_min,
    p.tenure_max,
    p.tenure_unit,
    p.customer_rating,
    p.total_reviews,
    p.is_featured,
    p.is_active
FROM products p
JOIN product_categories pc ON p.category_id = pc.category_id
JOIN risk_profiles rp ON p.risk_id = rp.risk_id
WHERE p.is_active = TRUE AND p.is_deleted = FALSE;

-- Product with latest metrics view
CREATE VIEW vw_product_latest_metrics AS
SELECT 
    pm.product_id,
    p.product_name,
    pm.metric_date,
    pm.total_investors,
    pm.new_investors_count,
    pm.total_inflows,
    pm.aum,
    pm.average_investment_size,
    pm.customer_satisfaction_score,
    pm.complaint_count
FROM product_metrics pm
JOIN products p ON pm.product_id = p.product_id
WHERE pm.metric_date = (
    SELECT MAX(metric_date) 
    FROM product_metrics 
    WHERE product_id = pm.product_id
);

-- Product fees overview view
CREATE VIEW vw_product_fees_overview AS
SELECT 
    f.product_id,
    p.product_name,
    f.fee_type,
    GROUP_CONCAT(DISTINCT f.fee_name SEPARATOR ', ') as fee_names,
    COUNT(f.fee_id) as fee_count,
    SUM(f.fee_amount) as total_fees
FROM fees f
JOIN products p ON f.product_id = p.product_id
WHERE f.is_active = TRUE AND f.effective_from <= CURDATE()
  AND (f.effective_to IS NULL OR f.effective_to >= CURDATE())
GROUP BY f.product_id, f.fee_type;

-- ============================================
-- STORED PROCEDURES (OPTIONAL)
-- ============================================

-- Get product full details
DELIMITER $$
CREATE PROCEDURE sp_get_product_details(IN p_product_id VARCHAR(20))
BEGIN
    SELECT 
        p.*,
        pc.category_name,
        rp.risk_level
    FROM products p
    LEFT JOIN product_categories pc ON p.category_id = pc.category_id
    LEFT JOIN risk_profiles rp ON p.risk_id = rp.risk_id
    WHERE p.product_id = p_product_id AND p.is_deleted = FALSE;
    
    -- Get rates
    SELECT * FROM rates 
    WHERE product_id = p_product_id AND is_active = TRUE;
    
    -- Get fees
    SELECT * FROM fees 
    WHERE product_id = p_product_id AND is_active = TRUE;
    
    -- Get disclosures
    SELECT * FROM product_disclosures 
    WHERE product_id = p_product_id AND is_active = TRUE;
    
    -- Get features
    SELECT * FROM product_features 
    WHERE product_id = p_product_id AND is_active = TRUE
    ORDER BY feature_order;
END$$
DELIMITER ;

-- Log product changes
DELIMITER $$
CREATE PROCEDURE sp_log_product_change(
    IN p_product_id VARCHAR(20),
    IN p_operation VARCHAR(20),
    IN p_old_values JSON,
    IN p_new_values JSON,
    IN p_user_id VARCHAR(50),
    IN p_user_name VARCHAR(100)
)
BEGIN
    DECLARE v_changed_fields JSON;
    
    SET v_changed_fields = JSON_KEYS(p_new_values);
    
    INSERT INTO audit_log (
        entity_type,
        entity_id,
        operation_type,
        old_values,
        new_values,
        changed_fields,
        user_id,
        user_name
    ) VALUES (
        'products',
        p_product_id,
        p_operation,
        p_old_values,
        p_new_values,
        v_changed_fields,
        p_user_id,
        p_user_name
    );
END$$
DELIMITER ;

-- ============================================
-- DATA INTEGRITY CONSTRAINTS
-- ============================================

-- Check that min_investment <= max_investment (if max exists)
ALTER TABLE products
ADD CONSTRAINT chk_investment_range CHECK (max_investment IS NULL OR min_investment <= max_investment);

-- Check that tenure values are positive if provided
ALTER TABLE products
ADD CONSTRAINT chk_tenure_positive CHECK (tenure_min IS NULL OR tenure_min > 0);

-- Check that rate percentage is valid
ALTER TABLE rates
ADD CONSTRAINT chk_rate_percentage CHECK (rate_percentage >= 0 AND rate_percentage <= 100);

-- Check that fee percentage is valid
ALTER TABLE fees
ADD CONSTRAINT chk_fee_percentage CHECK (fee_percentage IS NULL OR fee_percentage >= 0 AND fee_percentage <= 100);

-- ============================================
-- INITIAL DATA LOAD EXAMPLE
-- ============================================

-- Products Categories (already in risk_profiles insert)
INSERT INTO product_categories (category_name, category_code, description) VALUES
('Fixed Deposits', 'FD', 'Safe, fixed-return investment products'),
('Mutual Funds', 'MF', 'Diversified portfolio investment options'),
('Savings Accounts', 'SA', 'Premium savings accounts with attractive interest'),
('Bonds', 'BOND', 'Government and corporate bond investments'),
('Commodities', 'COMM', 'Gold and commodity-based investments');

-- Products
INSERT INTO products (
    product_id, product_name, category_id, risk_id, 
    description, short_description,
    min_investment, max_investment,
    tenure_min, tenure_max, tenure_unit,
    kyc_requirement, is_active, is_featured,
    customer_rating, total_reviews
) VALUES
('prod-001', 'Fixed Deposit Pro', 1, 1, 
 'Secure fixed deposit with competitive interest rates and flexible tenure options',
 'Safe, guaranteed returns with flexible tenure',
 10000, 5000000,
 7, 120, 'days',
 'basic', TRUE, TRUE,
 4.8, 2543);

-- ============================================
-- END OF SCHEMA
-- ============================================
