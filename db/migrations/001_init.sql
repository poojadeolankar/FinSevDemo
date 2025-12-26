-- ============================================
-- FinSevDemo Database - Migration 001: Initial Schema
-- Created: December 26, 2025
-- Description: Core tables for products, categories, and rates
-- ============================================

-- ============================================
-- 1. PRODUCT CATEGORIES
-- ============================================
CREATE TABLE IF NOT EXISTS product_categories (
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
CREATE TABLE IF NOT EXISTS risk_profiles (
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
INSERT IGNORE INTO risk_profiles (risk_level, risk_code, description, min_rating, max_rating) VALUES
('Very Low', 'VL', 'Conservative investments with minimal risk', 1.0, 2.0),
('Low', 'L', 'Safe investments with low volatility', 2.0, 3.0),
('Medium', 'M', 'Balanced investments with moderate risk', 3.0, 4.0),
('High', 'H', 'Growth-oriented investments with higher volatility', 4.0, 4.5),
('Very High', 'VH', 'Aggressive investments with significant volatility', 4.5, 5.0);

-- ============================================
-- 3. PRODUCTS (MAIN TABLE)
-- ============================================
CREATE TABLE IF NOT EXISTS products (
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
CREATE TABLE IF NOT EXISTS product_features (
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
CREATE TABLE IF NOT EXISTS rates (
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
