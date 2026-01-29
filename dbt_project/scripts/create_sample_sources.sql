-- ============================================================================
-- Sample Source Data for dbt Playground
-- Run this script in BigQuery console to create test data
-- Project: advait-prad-shweta
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Create schemas
-- ----------------------------------------------------------------------------
CREATE SCHEMA IF NOT EXISTS `advait-prad-shweta.raw_crm`
OPTIONS (location = 'europe-west2');

CREATE SCHEMA IF NOT EXISTS `advait-prad-shweta.raw_erp`
OPTIONS (location = 'europe-west2');

-- ============================================================================
-- CRM SOURCE TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- CRM: Accounts (sf_accounts)
-- ----------------------------------------------------------------------------
CREATE OR REPLACE TABLE `advait-prad-shweta.raw_crm.sf_accounts` AS
SELECT * FROM UNNEST([
  STRUCT(
    'ACC001' AS id,
    'Acme Corporation' AS name,
    'Technology' AS industry,
    5000000.00 AS annual_revenue,
    DATE '2022-01-15' AS created_date,
    FALSE AS is_deleted,
    CURRENT_TIMESTAMP() AS _fivetran_synced
  ),
  STRUCT('ACC002', 'Global Industries', 'Manufacturing', 12000000.00, DATE '2022-03-20', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('ACC003', 'Tech Startup Inc', 'Technology', 500000.00, DATE '2023-06-01', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('ACC004', 'Retail Giants', 'Retail', 8500000.00, DATE '2021-11-10', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('ACC005', 'Financial Services Co', 'Finance', 25000000.00, DATE '2020-05-25', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('ACC006', 'Healthcare Partners', 'Healthcare', 15000000.00, DATE '2022-08-12', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('ACC007', 'Deleted Company', 'Other', 100000.00, DATE '2023-01-01', TRUE, CURRENT_TIMESTAMP()),
  STRUCT('ACC008', 'Energy Solutions', 'Energy', 30000000.00, DATE '2021-02-28', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('ACC009', 'Media Group', 'Media', 7500000.00, DATE '2022-12-05', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('ACC010', 'Logistics Corp', 'Transportation', 18000000.00, DATE '2023-03-15', FALSE, CURRENT_TIMESTAMP())
]);

-- ----------------------------------------------------------------------------
-- CRM: Contacts (sf_contacts)
-- ----------------------------------------------------------------------------
CREATE OR REPLACE TABLE `advait-prad-shweta.raw_crm.sf_contacts` AS
SELECT * FROM UNNEST([
  STRUCT(
    'CON001' AS id,
    'ACC001' AS account_id,
    'John' AS first_name,
    'Smith' AS last_name,
    'john.smith@acme.com' AS email,
    FALSE AS is_deleted,
    CURRENT_TIMESTAMP() AS _fivetran_synced
  ),
  STRUCT('CON002', 'ACC001', 'Jane', 'Doe', 'jane.doe@acme.com', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('CON003', 'ACC002', 'Robert', 'Johnson', 'r.johnson@globalind.com', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('CON004', 'ACC003', 'Emily', 'Chen', 'emily@techstartup.io', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('CON005', 'ACC004', 'Michael', 'Brown', 'mbrown@retailgiants.com', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('CON006', 'ACC005', 'Sarah', 'Williams', 'swilliams@finserv.com', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('CON007', 'ACC005', 'David', 'Miller', 'dmiller@finserv.com', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('CON008', 'ACC006', 'Lisa', 'Anderson', 'l.anderson@healthpartners.org', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('CON009', 'ACC008', 'James', 'Taylor', 'jtaylor@energysolutions.com', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('CON010', 'ACC009', 'Emma', 'Martinez', 'emma.m@mediagroup.com', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('CON011', 'ACC007', 'Deleted', 'Contact', 'deleted@test.com', TRUE, CURRENT_TIMESTAMP()),
  STRUCT('CON012', 'ACC010', 'Chris', 'Wilson', 'cwilson@logisticscorp.com', FALSE, CURRENT_TIMESTAMP())
]);

-- ----------------------------------------------------------------------------
-- CRM: Opportunities (sf_opportunities)
-- ----------------------------------------------------------------------------
CREATE OR REPLACE TABLE `advait-prad-shweta.raw_crm.sf_opportunities` AS
SELECT * FROM UNNEST([
  STRUCT(
    'OPP001' AS id,
    'ACC001' AS account_id,
    'Acme Enterprise Deal' AS name,
    'Closed Won' AS stage_name,
    150000.00 AS amount,
    DATE '2024-03-15' AS close_date,
    TRUE AS is_won,
    TRUE AS is_closed,
    DATE '2023-11-01' AS created_date,
    FALSE AS is_deleted,
    CURRENT_TIMESTAMP() AS _fivetran_synced
  ),
  STRUCT('OPP002', 'ACC001', 'Acme Expansion', 'Negotiation/Review', 75000.00, DATE '2024-06-30', FALSE, FALSE, DATE '2024-01-15', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OPP003', 'ACC002', 'Global Industries Platform', 'Closed Won', 250000.00, DATE '2024-02-28', TRUE, TRUE, DATE '2023-09-10', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OPP004', 'ACC003', 'Startup Initial Contract', 'Proposal/Price Quote', 25000.00, DATE '2024-07-15', FALSE, FALSE, DATE '2024-02-01', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OPP005', 'ACC004', 'Retail POS System', 'Closed Lost', 180000.00, DATE '2024-01-20', FALSE, TRUE, DATE '2023-08-05', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OPP006', 'ACC005', 'FinServ Analytics Suite', 'Closed Won', 500000.00, DATE '2024-04-10', TRUE, TRUE, DATE '2023-10-20', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OPP007', 'ACC005', 'FinServ Phase 2', 'Qualification', 350000.00, DATE '2024-09-30', FALSE, FALSE, DATE '2024-03-01', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OPP008', 'ACC006', 'Healthcare Data Platform', 'Needs Analysis', 200000.00, DATE '2024-08-15', FALSE, FALSE, DATE '2024-01-20', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OPP009', 'ACC008', 'Energy Monitoring System', 'Closed Won', 320000.00, DATE '2024-05-01', TRUE, TRUE, DATE '2023-12-01', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OPP010', 'ACC009', 'Media Analytics', 'Prospecting', 80000.00, DATE '2024-10-30', FALSE, FALSE, DATE '2024-04-01', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OPP011', 'ACC010', 'Logistics Optimization', 'Value Proposition', 420000.00, DATE '2024-11-15', FALSE, FALSE, DATE '2024-02-15', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OPP012', 'ACC007', 'Deleted Opportunity', 'Prospecting', 50000.00, DATE '2024-12-31', FALSE, FALSE, DATE '2024-01-01', TRUE, CURRENT_TIMESTAMP())
]);

-- ----------------------------------------------------------------------------
-- CRM: Opportunity Line Items (sf_opportunity_line_items)
-- ----------------------------------------------------------------------------
CREATE OR REPLACE TABLE `advait-prad-shweta.raw_crm.sf_opportunity_line_items` AS
SELECT * FROM UNNEST([
  STRUCT(
    'OLI001' AS id,
    'OPP001' AS opportunity_id,
    'Enterprise License' AS product_name,
    10 AS quantity,
    10000.00 AS unit_price,
    100000.00 AS total_price,
    FALSE AS is_deleted,
    CURRENT_TIMESTAMP() AS _fivetran_synced
  ),
  STRUCT('OLI002', 'OPP001', 'Implementation Services', 1, 50000.00, 50000.00, FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OLI003', 'OPP002', 'Additional Licenses', 5, 10000.00, 50000.00, FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OLI004', 'OPP002', 'Support Package', 1, 25000.00, 25000.00, FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OLI005', 'OPP003', 'Platform License', 20, 10000.00, 200000.00, FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OLI006', 'OPP003', 'Training', 1, 50000.00, 50000.00, FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OLI007', 'OPP004', 'Starter Package', 1, 25000.00, 25000.00, FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OLI008', 'OPP005', 'POS Hardware', 50, 2000.00, 100000.00, FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OLI009', 'OPP005', 'POS Software', 50, 1600.00, 80000.00, FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OLI010', 'OPP006', 'Analytics Platform', 1, 400000.00, 400000.00, FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OLI011', 'OPP006', 'Data Integration', 1, 100000.00, 100000.00, FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OLI012', 'OPP009', 'Monitoring Hardware', 100, 1200.00, 120000.00, FALSE, CURRENT_TIMESTAMP()),
  STRUCT('OLI013', 'OPP009', 'Monitoring Software', 1, 200000.00, 200000.00, FALSE, CURRENT_TIMESTAMP())
]);

-- ============================================================================
-- ERP SOURCE TABLES
-- ============================================================================

-- ----------------------------------------------------------------------------
-- ERP: Customers
-- ----------------------------------------------------------------------------
CREATE OR REPLACE TABLE `advait-prad-shweta.raw_erp.customers` AS
SELECT * FROM UNNEST([
  STRUCT(
    'CUST001' AS customer_id,
    'Acme Corporation' AS customer_name,
    'purchasing@acme.com' AS email,
    'US' AS country_code,
    TIMESTAMP '2022-01-15 10:00:00' AS created_at,
    TIMESTAMP '2024-01-10 14:30:00' AS updated_at,
    TRUE AS is_active,
    CURRENT_TIMESTAMP() AS _sdc_received_at
  ),
  STRUCT('CUST002', 'Global Industries Ltd', 'orders@globalind.com', 'GB', TIMESTAMP '2022-03-20 09:15:00', TIMESTAMP '2024-02-05 11:20:00', TRUE, CURRENT_TIMESTAMP()),
  STRUCT('CUST003', 'Tech Startup Inc', 'hello@techstartup.io', 'US', TIMESTAMP '2023-06-01 14:00:00', TIMESTAMP '2024-03-01 16:45:00', TRUE, CURRENT_TIMESTAMP()),
  STRUCT('CUST004', 'Retail Giants', 'vendor@retailgiants.com', 'US', TIMESTAMP '2021-11-10 08:30:00', TIMESTAMP '2023-12-15 10:00:00', TRUE, CURRENT_TIMESTAMP()),
  STRUCT('CUST005', 'Financial Services Co', 'procurement@finserv.com', 'US', TIMESTAMP '2020-05-25 11:00:00', TIMESTAMP '2024-04-01 09:30:00', TRUE, CURRENT_TIMESTAMP()),
  STRUCT('CUST006', 'Healthcare Partners', 'supplies@healthpartners.org', 'CA', TIMESTAMP '2022-08-12 13:45:00', TIMESTAMP '2024-02-20 15:15:00', TRUE, CURRENT_TIMESTAMP()),
  STRUCT('CUST007', 'Inactive Customer', 'old@inactive.com', 'US', TIMESTAMP '2019-01-01 00:00:00', TIMESTAMP '2022-06-30 23:59:59', FALSE, CURRENT_TIMESTAMP()),
  STRUCT('CUST008', 'Energy Solutions', 'buying@energysolutions.com', 'DE', TIMESTAMP '2021-02-28 16:20:00', TIMESTAMP '2024-03-10 12:00:00', TRUE, CURRENT_TIMESTAMP()),
  STRUCT('CUST009', 'Media Group', 'accounts@mediagroup.com', 'FR', TIMESTAMP '2022-12-05 10:30:00', TIMESTAMP '2024-01-25 14:00:00', TRUE, CURRENT_TIMESTAMP()),
  STRUCT('CUST010', 'Logistics Corp', 'purchasing@logisticscorp.com', 'NL', TIMESTAMP '2023-03-15 09:00:00', TIMESTAMP '2024-04-05 11:30:00', TRUE, CURRENT_TIMESTAMP())
]);

-- ----------------------------------------------------------------------------
-- ERP: Products
-- ----------------------------------------------------------------------------
CREATE OR REPLACE TABLE `advait-prad-shweta.raw_erp.products` AS
SELECT * FROM UNNEST([
  STRUCT(
    'PROD001' AS product_id,
    'Enterprise Software License' AS product_name,
    'Software' AS category,
    1000.00 AS unit_price,
    200.00 AS cost_price,
    TRUE AS is_active,
    CURRENT_TIMESTAMP() AS _sdc_received_at
  ),
  STRUCT('PROD002', 'Professional Services Hour', 'Services', 250.00, 125.00, TRUE, CURRENT_TIMESTAMP()),
  STRUCT('PROD003', 'Hardware Server Unit', 'Hardware', 5000.00, 3500.00, TRUE, CURRENT_TIMESTAMP()),
  STRUCT('PROD004', 'Cloud Storage (TB/month)', 'Cloud', 50.00, 15.00, TRUE, CURRENT_TIMESTAMP()),
  STRUCT('PROD005', 'Support Package - Basic', 'Support', 500.00, 100.00, TRUE, CURRENT_TIMESTAMP()),
  STRUCT('PROD006', 'Support Package - Premium', 'Support', 2000.00, 400.00, TRUE, CURRENT_TIMESTAMP()),
  STRUCT('PROD007', 'Training Session', 'Services', 1500.00, 500.00, TRUE, CURRENT_TIMESTAMP()),
  STRUCT('PROD008', 'API Access License', 'Software', 300.00, 50.00, TRUE, CURRENT_TIMESTAMP()),
  STRUCT('PROD009', 'Data Analytics Module', 'Software', 2500.00, 500.00, TRUE, CURRENT_TIMESTAMP()),
  STRUCT('PROD010', 'Security Add-on', 'Software', 800.00, 150.00, TRUE, CURRENT_TIMESTAMP()),
  STRUCT('PROD011', 'Discontinued Product', 'Other', 100.00, 80.00, FALSE, CURRENT_TIMESTAMP())
]);

-- ----------------------------------------------------------------------------
-- ERP: Orders
-- ----------------------------------------------------------------------------
CREATE OR REPLACE TABLE `advait-prad-shweta.raw_erp.orders` AS
SELECT * FROM UNNEST([
  STRUCT(
    'ORD001' AS order_id,
    'CUST001' AS customer_id,
    DATE '2024-01-15' AS order_date,
    'completed' AS status,
    'USD' AS currency_code,
    CURRENT_TIMESTAMP() AS _sdc_received_at
  ),
  STRUCT('ORD002', 'CUST001', DATE '2024-02-20', 'completed', 'USD', CURRENT_TIMESTAMP()),
  STRUCT('ORD003', 'CUST002', DATE '2024-01-10', 'completed', 'GBP', CURRENT_TIMESTAMP()),
  STRUCT('ORD004', 'CUST002', DATE '2024-03-05', 'completed', 'GBP', CURRENT_TIMESTAMP()),
  STRUCT('ORD005', 'CUST003', DATE '2024-02-28', 'completed', 'USD', CURRENT_TIMESTAMP()),
  STRUCT('ORD006', 'CUST004', DATE '2024-01-20', 'completed', 'USD', CURRENT_TIMESTAMP()),
  STRUCT('ORD007', 'CUST004', DATE '2024-02-15', 'completed', 'USD', CURRENT_TIMESTAMP()),
  STRUCT('ORD008', 'CUST004', DATE '2024-03-10', 'pending', 'USD', CURRENT_TIMESTAMP()),
  STRUCT('ORD009', 'CUST005', DATE '2024-01-05', 'completed', 'USD', CURRENT_TIMESTAMP()),
  STRUCT('ORD010', 'CUST005', DATE '2024-02-10', 'completed', 'USD', CURRENT_TIMESTAMP()),
  STRUCT('ORD011', 'CUST005', DATE '2024-03-15', 'completed', 'USD', CURRENT_TIMESTAMP()),
  STRUCT('ORD012', 'CUST005', DATE '2024-04-01', 'processing', 'USD', CURRENT_TIMESTAMP()),
  STRUCT('ORD013', 'CUST006', DATE '2024-02-01', 'completed', 'CAD', CURRENT_TIMESTAMP()),
  STRUCT('ORD014', 'CUST008', DATE '2024-01-25', 'completed', 'EUR', CURRENT_TIMESTAMP()),
  STRUCT('ORD015', 'CUST008', DATE '2024-03-20', 'completed', 'EUR', CURRENT_TIMESTAMP()),
  STRUCT('ORD016', 'CUST009', DATE '2024-02-05', 'completed', 'EUR', CURRENT_TIMESTAMP()),
  STRUCT('ORD017', 'CUST010', DATE '2024-03-01', 'completed', 'EUR', CURRENT_TIMESTAMP()),
  STRUCT('ORD018', 'CUST010', DATE '2024-04-05', 'pending', 'EUR', CURRENT_TIMESTAMP())
]);

-- ----------------------------------------------------------------------------
-- ERP: Order Items
-- ----------------------------------------------------------------------------
CREATE OR REPLACE TABLE `advait-prad-shweta.raw_erp.order_items` AS
SELECT * FROM UNNEST([
  -- Order 1 items
  STRUCT('OI001' AS order_item_id, 'ORD001' AS order_id, 'PROD001' AS product_id, 10 AS quantity, 1000.00 AS unit_price, 0.0 AS discount_pct, CURRENT_TIMESTAMP() AS _sdc_received_at),
  STRUCT('OI002', 'ORD001', 'PROD005', 1, 500.00, 0.0, CURRENT_TIMESTAMP()),
  -- Order 2 items
  STRUCT('OI003', 'ORD002', 'PROD002', 20, 250.00, 10.0, CURRENT_TIMESTAMP()),
  STRUCT('OI004', 'ORD002', 'PROD007', 2, 1500.00, 0.0, CURRENT_TIMESTAMP()),
  -- Order 3 items
  STRUCT('OI005', 'ORD003', 'PROD003', 5, 5000.00, 5.0, CURRENT_TIMESTAMP()),
  STRUCT('OI006', 'ORD003', 'PROD006', 1, 2000.00, 0.0, CURRENT_TIMESTAMP()),
  -- Order 4 items
  STRUCT('OI007', 'ORD004', 'PROD001', 25, 1000.00, 15.0, CURRENT_TIMESTAMP()),
  STRUCT('OI008', 'ORD004', 'PROD009', 5, 2500.00, 10.0, CURRENT_TIMESTAMP()),
  -- Order 5 items
  STRUCT('OI009', 'ORD005', 'PROD001', 5, 1000.00, 0.0, CURRENT_TIMESTAMP()),
  STRUCT('OI010', 'ORD005', 'PROD008', 10, 300.00, 0.0, CURRENT_TIMESTAMP()),
  -- Order 6 items
  STRUCT('OI011', 'ORD006', 'PROD004', 100, 50.00, 20.0, CURRENT_TIMESTAMP()),
  STRUCT('OI012', 'ORD006', 'PROD005', 1, 500.00, 0.0, CURRENT_TIMESTAMP()),
  -- Order 7 items
  STRUCT('OI013', 'ORD007', 'PROD001', 15, 1000.00, 10.0, CURRENT_TIMESTAMP()),
  -- Order 8 items
  STRUCT('OI014', 'ORD008', 'PROD003', 2, 5000.00, 0.0, CURRENT_TIMESTAMP()),
  -- Order 9 items
  STRUCT('OI015', 'ORD009', 'PROD009', 10, 2500.00, 5.0, CURRENT_TIMESTAMP()),
  STRUCT('OI016', 'ORD009', 'PROD010', 10, 800.00, 0.0, CURRENT_TIMESTAMP()),
  -- Order 10 items
  STRUCT('OI017', 'ORD010', 'PROD002', 40, 250.00, 0.0, CURRENT_TIMESTAMP()),
  -- Order 11 items
  STRUCT('OI018', 'ORD011', 'PROD006', 1, 2000.00, 0.0, CURRENT_TIMESTAMP()),
  STRUCT('OI019', 'ORD011', 'PROD007', 3, 1500.00, 10.0, CURRENT_TIMESTAMP()),
  -- Order 12 items
  STRUCT('OI020', 'ORD012', 'PROD001', 20, 1000.00, 10.0, CURRENT_TIMESTAMP()),
  -- Order 13 items
  STRUCT('OI021', 'ORD013', 'PROD003', 3, 5000.00, 0.0, CURRENT_TIMESTAMP()),
  STRUCT('OI022', 'ORD013', 'PROD005', 1, 500.00, 0.0, CURRENT_TIMESTAMP()),
  -- Order 14 items
  STRUCT('OI023', 'ORD014', 'PROD001', 50, 1000.00, 20.0, CURRENT_TIMESTAMP()),
  STRUCT('OI024', 'ORD014', 'PROD006', 1, 2000.00, 0.0, CURRENT_TIMESTAMP()),
  -- Order 15 items
  STRUCT('OI025', 'ORD015', 'PROD002', 80, 250.00, 15.0, CURRENT_TIMESTAMP()),
  -- Order 16 items
  STRUCT('OI026', 'ORD016', 'PROD004', 200, 50.00, 10.0, CURRENT_TIMESTAMP()),
  STRUCT('OI027', 'ORD016', 'PROD008', 20, 300.00, 0.0, CURRENT_TIMESTAMP()),
  -- Order 17 items
  STRUCT('OI028', 'ORD017', 'PROD003', 10, 5000.00, 10.0, CURRENT_TIMESTAMP()),
  -- Order 18 items
  STRUCT('OI029', 'ORD018', 'PROD001', 30, 1000.00, 5.0, CURRENT_TIMESTAMP()),
  STRUCT('OI030', 'ORD018', 'PROD009', 5, 2500.00, 0.0, CURRENT_TIMESTAMP())
]);

-- ----------------------------------------------------------------------------
-- ERP: Invoices
-- ----------------------------------------------------------------------------
CREATE OR REPLACE TABLE `advait-prad-shweta.raw_erp.invoices` AS
SELECT * FROM UNNEST([
  STRUCT(
    'INV001' AS invoice_id,
    'ORD001' AS order_id,
    DATE '2024-01-16' AS invoice_date,
    DATE '2024-02-15' AS due_date,
    10500.00 AS total_amount,
    10500.00 AS amount_paid,
    'paid' AS status,
    CURRENT_TIMESTAMP() AS _sdc_received_at
  ),
  STRUCT('INV002', 'ORD002', DATE '2024-02-21', DATE '2024-03-22', 7500.00, 7500.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV003', 'ORD003', DATE '2024-01-11', DATE '2024-02-10', 25750.00, 25750.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV004', 'ORD004', DATE '2024-03-06', DATE '2024-04-05', 32500.00, 32500.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV005', 'ORD005', DATE '2024-03-01', DATE '2024-03-31', 8000.00, 8000.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV006', 'ORD006', DATE '2024-01-21', DATE '2024-02-20', 4500.00, 4500.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV007', 'ORD007', DATE '2024-02-16', DATE '2024-03-17', 13500.00, 13500.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV008', 'ORD008', DATE '2024-03-11', DATE '2024-04-10', 10000.00, 0.00, 'pending', CURRENT_TIMESTAMP()),
  STRUCT('INV009', 'ORD009', DATE '2024-01-06', DATE '2024-02-05', 31750.00, 31750.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV010', 'ORD010', DATE '2024-02-11', DATE '2024-03-12', 10000.00, 10000.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV011', 'ORD011', DATE '2024-03-16', DATE '2024-04-15', 6050.00, 6050.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV012', 'ORD012', DATE '2024-04-02', DATE '2024-05-02', 18000.00, 9000.00, 'partial', CURRENT_TIMESTAMP()),
  STRUCT('INV013', 'ORD013', DATE '2024-02-02', DATE '2024-03-03', 15500.00, 15500.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV014', 'ORD014', DATE '2024-01-26', DATE '2024-02-25', 42000.00, 42000.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV015', 'ORD015', DATE '2024-03-21', DATE '2024-04-20', 17000.00, 17000.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV016', 'ORD016', DATE '2024-02-06', DATE '2024-03-07', 15000.00, 15000.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV017', 'ORD017', DATE '2024-03-02', DATE '2024-04-01', 45000.00, 45000.00, 'paid', CURRENT_TIMESTAMP()),
  STRUCT('INV018', 'ORD018', DATE '2024-04-06', DATE '2024-05-06', 41000.00, 0.00, 'pending', CURRENT_TIMESTAMP())
]);

-- ============================================================================
-- Verification queries
-- ============================================================================
SELECT 'raw_crm.sf_accounts' AS table_name, COUNT(*) AS row_count FROM `advait-prad-shweta.raw_crm.sf_accounts`
UNION ALL SELECT 'raw_crm.sf_contacts', COUNT(*) FROM `advait-prad-shweta.raw_crm.sf_contacts`
UNION ALL SELECT 'raw_crm.sf_opportunities', COUNT(*) FROM `advait-prad-shweta.raw_crm.sf_opportunities`
UNION ALL SELECT 'raw_crm.sf_opportunity_line_items', COUNT(*) FROM `advait-prad-shweta.raw_crm.sf_opportunity_line_items`
UNION ALL SELECT 'raw_erp.customers', COUNT(*) FROM `advait-prad-shweta.raw_erp.customers`
UNION ALL SELECT 'raw_erp.products', COUNT(*) FROM `advait-prad-shweta.raw_erp.products`
UNION ALL SELECT 'raw_erp.orders', COUNT(*) FROM `advait-prad-shweta.raw_erp.orders`
UNION ALL SELECT 'raw_erp.order_items', COUNT(*) FROM `advait-prad-shweta.raw_erp.order_items`
UNION ALL SELECT 'raw_erp.invoices', COUNT(*) FROM `advait-prad-shweta.raw_erp.invoices`
ORDER BY table_name;
