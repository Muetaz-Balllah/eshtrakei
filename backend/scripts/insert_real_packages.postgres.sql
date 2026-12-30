-- Insert Spark, LNET, and LTT with their real packages.
-- Target: PostgreSQL after migration 0013_package_unlimited.
-- Run this only after: alembic upgrade head
--
-- Notes:
-- 1. Company phone numbers were not provided, so placeholder numbers are used.
-- 2. upload_mbps is an integer column. LNET BASIC (WiFi) upload 0.5 is stored as 1.
-- 3. When only one speed is given, download and upload use that same value.
-- 4. Safe to run more than once: existing company names and package names are skipped.
-- 5. Companies are inserted as approved so they appear in the client store.

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'packages'
      AND column_name = 'is_unlimited'
  ) THEN
    RAISE EXCEPTION 'packages.is_unlimited is missing. Run alembic upgrade head first.';
  END IF;
END $$;

BEGIN;

INSERT INTO companies (
  name, description, phone, logo_path, status, created_at, updated_at, monthly_sales_target, balance
)
SELECT 'Spark', 'باقات Spark للإنترنت المنزلي.', '0900000001', NULL, 'approved', NOW(), NOW(), 0, 0
WHERE NOT EXISTS (SELECT 1 FROM companies WHERE name = 'Spark');

INSERT INTO companies (
  name, description, phone, logo_path, status, created_at, updated_at, monthly_sales_target, balance
)
SELECT 'LNET', 'باقات LNET للإنترنت المنزلي.', '0900000002', NULL, 'approved', NOW(), NOW(), 0, 0
WHERE NOT EXISTS (SELECT 1 FROM companies WHERE name = 'LNET');

INSERT INTO companies (
  name, description, phone, logo_path, status, created_at, updated_at, monthly_sales_target, balance
)
SELECT 'LTT', 'باقات LTT للإنترنت المنزلي.', '0900000003', NULL, 'approved', NOW(), NOW(), 0, 0
WHERE NOT EXISTS (SELECT 1 FROM companies WHERE name = 'LTT');

-- Spark
INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'بجوك', 5.00, 6, 'days', 6, 40, TRUE, NOW(), NOW(), 40, FALSE
FROM companies c
WHERE c.name = 'Spark'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'بجوك');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'SPEED', 50.00, 30, 'days', 100, 40, TRUE, NOW(), NOW(), 40, FALSE
FROM companies c
WHERE c.name = 'Spark'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'SPEED');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'SPEED+', 70.00, 30, 'days', 200, 40, TRUE, NOW(), NOW(), 40, FALSE
FROM companies c
WHERE c.name = 'Spark'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'SPEED+');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'SPEED EXTRA', 90.00, 30, 'days', 300, 40, TRUE, NOW(), NOW(), 40, FALSE
FROM companies c
WHERE c.name = 'Spark'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'SPEED EXTRA');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'BASIC', 65.00, 30, 'days', 0, 8, TRUE, NOW(), NOW(), 8, TRUE
FROM companies c
WHERE c.name = 'Spark'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'BASIC');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'FAMILY', 85.00, 30, 'days', 0, 10, TRUE, NOW(), NOW(), 10, TRUE
FROM companies c
WHERE c.name = 'Spark'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'FAMILY');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'FAMILY+', 120.00, 30, 'days', 0, 14, TRUE, NOW(), NOW(), 14, TRUE
FROM companies c
WHERE c.name = 'Spark'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'FAMILY+');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'PROF', 145.00, 30, 'days', 0, 16, TRUE, NOW(), NOW(), 16, TRUE
FROM companies c
WHERE c.name = 'Spark'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'PROF');

-- LNET
INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'BASIC (Unlimited)', 45.00, 30, 'days', 0, 4, TRUE, NOW(), NOW(), 1, TRUE
FROM companies c
WHERE c.name = 'LNET'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'BASIC (Unlimited)');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'BASIC+ (Unlimited)', 80.00, 30, 'days', 0, 8, TRUE, NOW(), NOW(), 2, TRUE
FROM companies c
WHERE c.name = 'LNET'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'BASIC+ (Unlimited)');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'EXTRA (Unlimited)', 150.00, 30, 'days', 0, 12, TRUE, NOW(), NOW(), 3, TRUE
FROM companies c
WHERE c.name = 'LNET'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'EXTRA (Unlimited)');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'BASIC (WiFi)', 30.00, 30, 'days', 15, 6, TRUE, NOW(), NOW(), 1, FALSE
FROM companies c
WHERE c.name = 'LNET'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'BASIC (WiFi)');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'BASIC+ (WiFi)', 60.00, 30, 'days', 40, 6, TRUE, NOW(), NOW(), 1, FALSE
FROM companies c
WHERE c.name = 'LNET'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'BASIC+ (WiFi)');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'EXTRA (WiFi)', 120.00, 30, 'days', 90, 8, TRUE, NOW(), NOW(), 2, FALSE
FROM companies c
WHERE c.name = 'LNET'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'EXTRA (WiFi)');

-- LTT
INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'بيتي +', 95.00, 30, 'days', 200, 15, TRUE, NOW(), NOW(), 15, FALSE
FROM companies c
WHERE c.name = 'LTT'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'بيتي +');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'بيتي ++', 165.00, 30, 'days', 400, 20, TRUE, NOW(), NOW(), 20, FALSE
FROM companies c
WHERE c.name = 'LTT'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'بيتي ++');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'انفينيتي', 175.00, 30, 'days', 0, 20, TRUE, NOW(), NOW(), 20, TRUE
FROM companies c
WHERE c.name = 'LTT'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'انفينيتي');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'LTT4Gamers', 60.00, 30, 'days', 60, 10, TRUE, NOW(), NOW(), 10, FALSE
FROM companies c
WHERE c.name = 'LTT'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'LTT4Gamers');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'LTT4Gamers+', 135.00, 30, 'days', 300, 20, TRUE, NOW(), NOW(), 20, FALSE
FROM companies c
WHERE c.name = 'LTT'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'LTT4Gamers+');

INSERT INTO packages (
  company_id, name, price, duration_amount, duration_unit, data_gb, speed_mbps, is_available, created_at, updated_at, upload_mbps, is_unlimited
)
SELECT c.id, 'باور', 265.00, 90, 'days', 600, 25, TRUE, NOW(), NOW(), 25, FALSE
FROM companies c
WHERE c.name = 'LTT'
  AND NOT EXISTS (SELECT 1 FROM packages p WHERE p.company_id = c.id AND p.name = 'باور');

COMMIT;

-- Check the inserted rows:
-- SELECT c.name AS company, p.name AS package, p.data_gb, p.is_unlimited, p.duration_amount, p.price, p.speed_mbps, p.upload_mbps
-- FROM packages p
-- JOIN companies c ON c.id = p.company_id
-- WHERE c.name IN ('Spark', 'LNET', 'LTT')
-- ORDER BY c.name, p.id;
