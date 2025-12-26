-- ============================================
-- FinSevDemo Database - Migration 002: Indexes and Constraints
-- Created: December 26, 2025
-- Description: Additional indexes for performance optimization
-- ============================================

-- Add indexes for better query performance
CREATE INDEX IF NOT EXISTS idx_products_name ON products(product_name);
CREATE INDEX IF NOT EXISTS idx_products_created_at ON products(created_at);
CREATE INDEX IF NOT EXISTS idx_rates_product_id ON rates(product_id);
CREATE INDEX IF NOT EXISTS idx_rates_effective_from ON rates(effective_from);
CREATE INDEX IF NOT EXISTS idx_product_features_product_id ON product_features(product_id);
CREATE INDEX IF NOT EXISTS idx_product_categories_is_active ON product_categories(is_active);
CREATE INDEX IF NOT EXISTS idx_risk_profiles_is_active ON risk_profiles(is_active);
