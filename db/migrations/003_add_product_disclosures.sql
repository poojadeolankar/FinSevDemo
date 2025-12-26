-- ============================================
-- FinSevDemo Database - Migration 003: Product Disclosures & Regulatory
-- Created: December 26, 2025
-- Description: Tables for product disclosures and regulatory compliance
-- ============================================

-- ============================================
-- 6. FEES & CHARGES
-- ============================================
CREATE TABLE IF NOT EXISTS product_fees (
    fee_id VARCHAR(30) PRIMARY KEY,
    product_id VARCHAR(20) NOT NULL,
    fee_name VARCHAR(100) NOT NULL,
    fee_type ENUM('percentage', 'fixed', 'tiered') DEFAULT 'percentage',
    fee_percentage DECIMAL(5,3),
    fee_amount DECIMAL(15,2),
    description TEXT,
    applicable_on VARCHAR(100) COMMENT 'e.g., minimum balance, withdrawal, transaction',
    waived_conditions VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_id (product_id),
    INDEX idx_fee_type (fee_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Fees and charges associated with financial products';

-- ============================================
-- 7. PRODUCT DISCLOSURES
-- ============================================
CREATE TABLE IF NOT EXISTS product_disclosures (
    disclosure_id VARCHAR(30) PRIMARY KEY,
    product_id VARCHAR(20) NOT NULL,
    disclosure_type ENUM('risk', 'tax', 'regulation', 'fee', 'general') NOT NULL,
    disclosure_text TEXT NOT NULL,
    disclosure_order TINYINT DEFAULT 0,
    is_mandatory BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_id (product_id),
    INDEX idx_disclosure_type (disclosure_type)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Mandatory disclosures for regulatory compliance';

-- ============================================
-- 8. PRODUCT TERMS & CONDITIONS
-- ============================================
CREATE TABLE IF NOT EXISTS product_terms (
    term_id VARCHAR(30) PRIMARY KEY,
    product_id VARCHAR(20) NOT NULL,
    term_name VARCHAR(100) NOT NULL,
    term_text TEXT NOT NULL,
    is_mandatory BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    INDEX idx_product_id (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci
COMMENT='Terms and conditions for financial products';
