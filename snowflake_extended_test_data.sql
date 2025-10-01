-- =============================================================================
-- EXTENDED TEST DATA FOR COMPREHENSIVE NOTEBOOK TESTING
-- This file contains additional sample data to test various business logic
-- conditions and edge cases in the FODO_DBX_LESSTIME notebook
-- =============================================================================

USE DATABASE ATHENA_DB;
USE SCHEMA ATHENA;

-- =============================================================================
-- ADDITIONAL TEST DATA FOR DIFFERENT REGIONS AND BUSINESS SCENARIOS
-- =============================================================================

-- Add more V_ORDER data to test different regions and business logic
INSERT INTO V_ORDER VALUES
-- London (LN) orders
('ORD_LN001', 1, '0', 'ETPMM', 'EQUITY', '0', 'LSE', 'D', '0', 1000.00, 'MARCO', 'Mixed', '0', 'LIMIT', 1000.00, 'LN', 'LN-SERVER-01', 'DIRECT', 'OMS1', 'Normal', '2025-08-19 16:30:00', '2025-08-19 16:29:00', 'CLIENT_LN001', '2025-08-19 16:30:00', '1'),
('ORD_LN002', 1, '5', 'QSE', 'EQUITY', '1', 'CHIX', 'R', '0', 500.00, 'AUTO', 'pgpc', '1', 'MARKET', 500.00, 'LN', 'LN-SERVER-02', 'HybridAlloc', 'D1MMQ', 'Normal', '2025-08-19 17:00:00', '2025-08-19 16:59:00', 'CLIENT_LN002', '2025-08-19 17:00:00', '1'),
('ORD_LN003', 1, '4', 'RAZER', 'EQUITY', '0', 'TURQUOISE', 'X', '0', 2000.00, 'MARCO', 'pspc', '5', 'LIMIT', 2000.00, 'LN', 'LN-SERVER-01', 'GCMAlloc', 'OMS2', 'Normal', '2025-08-19 17:30:00', '2025-08-19 17:29:00', 'CLIENT_LN003', '2025-08-19 17:30:00', '1'),

-- Tokyo (TK) orders
('ORD_TK001', 1, '0', 'IEDALGO', 'EQUITY', '0', 'SWG', 'A', '0', 1500.00, 'DIRECT', 'regular', '0', 'LIMIT', 1500.00, 'TK', 'TK-SERVER-01', 'DIRECT', 'OMS1', 'Normal', '2025-08-19 16:30:00', '2025-08-19 16:29:00', 'CLIENT_TK001', '2025-08-19 16:30:00', '1'),
('ORD_TK002', 1, '5', 'AR-OC', 'EQUITY', '1', 'AR-OC', 'F', '0', 800.00, 'AUTO', 'regular', '1', 'MARKET', 800.00, 'TK', 'TK-SERVER-02', 'AR-OC', 'D1MMQ', 'Normal', '2025-08-19 17:00:00', '2025-08-19 16:59:00', 'CLIENT_TK002', '2025-08-19 17:00:00', '1'),

-- Hong Kong (HK) orders
('ORD_HK001', 1, '0', 'PASSPORT', 'STRAT', '0', 'HKEX', 'A', '0', 1200.00, 'DIRECT', 'regular', '0', 'LIMIT', 1200.00, 'HK', 'HK-SERVER-01', 'DIRECT', 'OMS1', 'Normal', '2025-08-19 16:30:00', '2025-08-19 16:29:00', 'CLIENT_HK001', '2025-08-19 16:30:00', '1'),
('ORD_HK002', 1, '5', 'PASSPORT', 'FUTURE', '1', 'APT', 'F', '0', 600.00, 'AUTO', 'regular', '1', 'MARKET', 600.00, 'HK', 'HK-SERVER-02', 'APT', 'D1MMQ', 'Normal', '2025-08-19 17:00:00', '2025-08-19 16:59:00', 'CLIENT_HK002', '2025-08-19 17:00:00', '1'),

-- Special application codes for exclusion testing
('ORD_EXCL001', 1, '8', 'PT', 'EQUITY', '0', 'NYSE', 'A', '0', 1000.00, 'DIRECT', 'regular', '0', 'LIMIT', 1000.00, 'NY', 'NY-SERVER-05', 'DIRECT', 'OMS1', 'Error', '2025-08-19 16:30:00', '2025-08-19 16:29:00', 'CLIENT_EXCL001', '2025-08-19 16:30:00', '1'),
('ORD_EXCL002', 1, '0', 'EH', 'EQUITY', '0', 'NASDAQ', 'B', '0', 500.00, 'AUTO', 'regular', '1', 'MARKET', 500.00, 'NY', 'NY-SERVER-06', 'EH', 'D1MMQ', 'Error', '2025-08-19 17:00:00', '2025-08-19 16:59:00', 'CLIENT_EXCL002', '2025-08-19 17:00:00', '1'),
('ORD_EXCL003', 1, '0', 'CARBON', 'EQUITY', '0', 'ARCA', 'H', '0', 750.00, 'AUTO', 'regular', '1', 'LIMIT', 750.00, 'NY', 'NY-SERVER-07', 'CARBON', 'OMS2', 'Error', '2025-08-19 17:30:00', '2025-08-19 17:29:00', 'CLIENT_EXCL003', '2025-08-19 17:30:00', '1'),
('ORD_EXCL004', 1, '0', 'JUPITER', 'EQUITY', '0', 'BATS', 'I', '0', 2000.00, 'DIRECT', 'regular', '0', 'LIMIT', 2000.00, 'NY', 'NY-SERVER-08', 'DIRECT', 'OMS3', 'Normal', '2025-08-19 18:00:00', '2025-08-19 17:59:00', 'CLIENT_EXCL004', '2025-08-19 18:00:00', '1'),

-- Synthetic types and swaps
('ORD_SWAP001', 1, '0', 'SWAPS', 'EQUITY', '0', 'OTC', 'J', '0', 1000.00, 'SWAP', 'swaps', '0', 'SWAP', 1000.00, 'NY', 'NY-SERVER-09', 'OTC', 'SWAPS1', 'Normal', '2025-08-19 16:30:00', '2025-08-19 16:29:00', 'CLIENT_SWAP001', '2025-08-19 16:30:00', '1'),

-- Pool orders
('ORD_POOL001', 1, '0', 'CHAGG', 'EQUITY', '0', 'MSPOOL', 'K', '0', 1500.00, 'POOL', 'regular', '0', 'LIMIT', 1500.00, 'NY', 'NY-SERVER-10', 'MSPOOL', 'CHAGG1', 'Pool', '2025-08-19 16:30:00', '2025-08-19 16:29:00', 'CLIENT_POOL001', '2025-08-19 16:30:00', '1'),
('ORD_POOL002', 1, '0', 'CAGG', 'EQUITY', '0', 'RPOOL', 'M', '0', 800.00, 'POOL', 'regular', '0', 'LIMIT', 800.00, 'NY', 'NY-SERVER-11', 'RPOOL', 'CAGG1', 'Pool', '2025-08-19 17:00:00', '2025-08-19 16:59:00', 'CLIENT_POOL002', '2025-08-19 17:00:00', '1'),

-- Different action types for exclusion
('ORD_ACT001', 1, '7', 'NORMAL', 'EQUITY', '0', 'NYSE', 'N', '0', 1000.00, 'DIRECT', 'regular', '0', 'LIMIT', 1000.00, 'NY', 'NY-SERVER-12', 'DIRECT', 'OMS1', 'Normal', '2025-08-19 16:30:00', '2025-08-19 16:29:00', 'CLIENT_ACT001', '2025-08-19 16:30:00', '1'),
('ORD_ACT002', 1, '9', 'NORMAL', 'EQUITY', '0', 'NASDAQ', 'U', '0', 500.00, 'AUTO', 'regular', '1', 'MARKET', 500.00, 'NY', 'NY-SERVER-13', 'AUTO', 'D1MMQ', 'Normal', '2025-08-19 17:00:00', '2025-08-19 16:59:00', 'CLIENT_ACT002', '2025-08-19 17:00:00', '1'),
('ORD_ACT003', 1, 'C', 'NORMAL', 'EQUITY', '0', 'ARCA', 'W', '0', 750.00, 'AUTO', 'regular', '1', 'LIMIT', 750.00, 'NY', 'NY-SERVER-14', 'AUTO', 'OMS2', 'Normal', '2025-08-19 17:30:00', '2025-08-19 17:29:00', 'CLIENT_ACT003', '2025-08-19 17:30:00', '1');

-- =============================================================================
-- CORRESPONDING ORDER_PARENT DATA
-- =============================================================================
INSERT INTO ORDER_PARENT VALUES
-- London orders
('ORD_LN001', 1, 'ORD_LN001', NULL, NULL, '2025-08-19 16:30:00', '1', 'LN-SERVER-01'),
('ORD_LN002', 1, 'ORD_LN001', 'ORD_LN001', 'C', '2025-08-19 17:00:00', '1', 'LN-SERVER-02'),
('ORD_LN003', 1, 'ORD_LN001', 'ORD_LN002', 'H', '2025-08-19 17:30:00', '1', 'LN-SERVER-01'),

-- Tokyo orders
('ORD_TK001', 1, 'ORD_TK001', NULL, NULL, '2025-08-19 16:30:00', '1', 'TK-SERVER-01'),
('ORD_TK002', 1, 'ORD_TK001', 'ORD_TK001', 'C', '2025-08-19 17:00:00', '1', 'TK-SERVER-02'),

-- Hong Kong orders
('ORD_HK001', 1, 'ORD_HK001', NULL, NULL, '2025-08-19 16:30:00', '1', 'HK-SERVER-01'),
('ORD_HK002', 1, 'ORD_HK001', 'ORD_HK001', 'C', '2025-08-19 17:00:00', '1', 'HK-SERVER-02'),

-- Exclusion test orders
('ORD_EXCL001', 1, 'ORD_EXCL001', NULL, NULL, '2025-08-19 16:30:00', '1', 'NY-SERVER-05'),
('ORD_EXCL002', 1, 'ORD_EXCL002', NULL, NULL, '2025-08-19 17:00:00', '1', 'NY-SERVER-06'),
('ORD_EXCL003', 1, 'ORD_EXCL003', NULL, NULL, '2025-08-19 17:30:00', '1', 'NY-SERVER-07'),
('ORD_EXCL004', 1, 'ORD_EXCL004', NULL, NULL, '2025-08-19 18:00:00', '1', 'NY-SERVER-08'),

-- Other orders
('ORD_SWAP001', 1, 'ORD_SWAP001', NULL, NULL, '2025-08-19 16:30:00', '1', 'NY-SERVER-09'),
('ORD_POOL001', 1, 'ORD_POOL001', NULL, NULL, '2025-08-19 16:30:00', '1', 'NY-SERVER-10'),
('ORD_POOL002', 1, 'ORD_POOL002', NULL, NULL, '2025-08-19 17:00:00', '1', 'NY-SERVER-11'),
('ORD_ACT001', 1, 'ORD_ACT001', NULL, NULL, '2025-08-19 16:30:00', '1', 'NY-SERVER-12'),
('ORD_ACT002', 1, 'ORD_ACT002', NULL, NULL, '2025-08-19 17:00:00', '1', 'NY-SERVER-13'),
('ORD_ACT003', 1, 'ORD_ACT003', NULL, NULL, '2025-08-19 17:30:00', '1', 'NY-SERVER-14');

-- =============================================================================
-- V_ORDER_PARENT_REGULAR_FO ADDITIONS
-- =============================================================================
INSERT INTO V_ORDER_PARENT_REGULAR_FO VALUES
('ORD_LN001', '2025-08-19 16:30:00', 'LN-SERVER-01'),
('ORD_LN002', '2025-08-19 17:00:00', 'LN-SERVER-02'),
('ORD_TK001', '2025-08-19 16:30:00', 'TK-SERVER-01'),
('ORD_HK001', '2025-08-19 16:30:00', 'HK-SERVER-01'),
('ORD_EXCL001', '2025-08-19 16:30:00', 'NY-SERVER-05'),
('ORD_POOL001', '2025-08-19 16:30:00', 'NY-SERVER-10');

-- =============================================================================
-- ORDER_GROUP_MEMBER_PIVOT ADDITIONS
-- =============================================================================
INSERT INTO ORDER_GROUP_MEMBER_PIVOT VALUES
('ORD_LN001', 1, NULL, '1', '2025-08-19 16:30:00'),
('ORD_LN002', 1, 'AGG-LN-001', '2', '2025-08-19 17:00:00'),
('ORD_LN003', 1, NULL, '1', '2025-08-19 17:30:00'),
('ORD_TK001', 1, NULL, '1', '2025-08-19 16:30:00'),
('ORD_TK002', 1, 'AGG-TK-001', '2', '2025-08-19 17:00:00'),
('ORD_HK001', 1, NULL, '1', '2025-08-19 16:30:00'),
('ORD_HK002', 1, 'AGG-HK-001', '3', '2025-08-19 17:00:00'),
('ORD_EXCL001', 1, 'AGG-EXCL-001', '1', '2025-08-19 16:30:00'),
('ORD_EXCL002', 1, NULL, '1', '2025-08-19 17:00:00'),
('ORD_EXCL003', 1, NULL, '1', '2025-08-19 17:30:00'),
('ORD_EXCL004', 1, NULL, '1', '2025-08-19 18:00:00'),
('ORD_SWAP001', 1, NULL, '1', '2025-08-19 16:30:00'),
('ORD_POOL001', 1, 'AGG-POOL-001', '1', '2025-08-19 16:30:00'),
('ORD_POOL002', 1, 'AGG-POOL-002', '1', '2025-08-19 17:00:00'),
('ORD_ACT001', 1, NULL, '1', '2025-08-19 16:30:00'),
('ORD_ACT002', 1, NULL, '1', '2025-08-19 17:00:00'),
('ORD_ACT003', 1, NULL, '1', '2025-08-19 17:30:00');

-- =============================================================================
-- ORDER_INST_ALL ADDITIONS
-- =============================================================================
INSERT INTO ORDER_INST_ALL VALUES
('ORD_LN001', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 16:30:00', '1', 'LN-SERVER-01'),
('ORD_LN002', 1, 'DIRECTED', '25', 'LSE,CHIX', NULL, 'J', '2025-08-19 17:00:00', '1', 'LN-SERVER-02'),
('ORD_LN003', 1, 'PIPE', NULL, 'TURQUOISE|LSE', NULL, 'S', '2025-08-19 17:30:00', '1', 'LN-SERVER-01'),
('ORD_TK001', 1, 'REGULAR', NULL, NULL, NULL, 'J', '2025-08-19 16:30:00', '1', 'TK-SERVER-01'),
('ORD_TK002', 1, 'PASSTHROUGH', NULL, NULL, NULL, NULL, '2025-08-19 17:00:00', '1', 'TK-SERVER-02'),
('ORD_HK001', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 16:30:00', '1', 'HK-SERVER-01'),
('ORD_HK002', 1, 'DIRECTED', NULL, 'HKEX', NULL, NULL, '2025-08-19 17:00:00', '1', 'HK-SERVER-02'),
('ORD_EXCL001', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 16:30:00', '1', 'NY-SERVER-05'),
('ORD_EXCL002', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 17:00:00', '1', 'NY-SERVER-06'),
('ORD_EXCL003', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 17:30:00', '1', 'NY-SERVER-07'),
('ORD_EXCL004', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 18:00:00', '1', 'NY-SERVER-08'),
('ORD_SWAP001', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 16:30:00', '1', 'NY-SERVER-09'),
('ORD_POOL001', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 16:30:00', '1', 'NY-SERVER-10'),
('ORD_POOL002', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 17:00:00', '1', 'NY-SERVER-11'),
('ORD_ACT001', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 16:30:00', '1', 'NY-SERVER-12'),
('ORD_ACT002', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 17:00:00', '1', 'NY-SERVER-13'),
('ORD_ACT003', 1, 'REGULAR', NULL, NULL, NULL, NULL, '2025-08-19 17:30:00', '1', 'NY-SERVER-14');

-- =============================================================================
-- ORDER_FILL ADDITIONS
-- =============================================================================
INSERT INTO ORDER_FILL VALUES
('ORD_LN001', 1, 'FILL_LN001', 1, '2025-08-19 16:35:00', 'TM_LN001', 1, 400.00, '1', '2025-08-19 16:35:00', 'LN-SERVER-01'),
('ORD_LN002', 1, 'FILL_LN002', 1, '2025-08-19 17:05:00', 'TM_LN002', 1, 500.00, '2', '2025-08-19 17:05:00', 'LN-SERVER-02'),
('ORD_TK001', 1, 'FILL_TK001', 1, '2025-08-19 16:35:00', 'TM_TK001', 1, 600.00, '1', '2025-08-19 16:35:00', 'TK-SERVER-01'),
('ORD_TK002', 1, 'FILL_TK002', 1, '2025-08-19 17:05:00', 'TM_TK002', 1, 800.00, '1', '2025-08-19 17:05:00', 'TK-SERVER-02'),
('ORD_HK001', 1, 'FILL_HK001', 1, '2025-08-19 16:35:00', 'TM_HK001', 1, 700.00, '1', '2025-08-19 16:35:00', 'HK-SERVER-01'),
('ORD_HK002', 1, 'FILL_HK002', 1, '2025-08-19 17:05:00', 'TM_HK002', 1, 600.00, '1', '2025-08-19 17:05:00', 'HK-SERVER-02'),
('ORD_POOL001', 1, 'FILL_POOL001', 1, '2025-08-19 16:35:00', 'TM_POOL001', 1, 800.00, '1', '2025-08-19 16:35:00', 'NY-SERVER-10'),
('ORD_POOL002', 1, 'FILL_POOL002', 1, '2025-08-19 17:05:00', 'TM_POOL002', 1, 400.00, '1', '2025-08-19 17:05:00', 'NY-SERVER-11');

-- =============================================================================
-- FILL ADDITIONS
-- =============================================================================
INSERT INTO FILL VALUES
('FILL_LN001', 1, 400.00, 'LSE', 'VODL', 'LN-SERVER-01', '2025-08-19 16:35:00'),
('FILL_LN002', 1, 500.00, 'CHIX', 'BARC', 'LN-SERVER-02', '2025-08-19 17:05:00'),
('FILL_TK001', 1, 600.00, 'TSE', 'SONY', 'TK-SERVER-01', '2025-08-19 16:35:00'),
('FILL_TK002', 1, 800.00, 'OSE', 'TOYOTA', 'TK-SERVER-02', '2025-08-19 17:05:00'),
('FILL_HK001', 1, 700.00, 'HKEX', 'TENCENT', 'HK-SERVER-01', '2025-08-19 16:35:00'),
('FILL_HK002', 1, 600.00, 'HKEX', 'ALIBABA', 'HK-SERVER-02', '2025-08-19 17:05:00'),
('FILL_POOL001', 1, 800.00, 'DARK', 'META', 'NY-SERVER-10', '2025-08-19 16:35:00'),
('FILL_POOL002', 1, 400.00, 'DARK', 'GOOGL', 'NY-SERVER-11', '2025-08-19 17:05:00');

-- =============================================================================
-- ORDER_POOL ADDITIONS
-- =============================================================================
INSERT INTO ORDER_POOL VALUES
('ORD_LN001', 1, 'POOL_LN001', '0', '2025-08-19 16:30:00', 'LN-SERVER-01'),
('ORD_TK001', 1, 'POOL_TK001', '0', '2025-08-19 16:30:00', 'TK-SERVER-01'),
('ORD_HK001', 1, 'POOL_HK001', '0', '2025-08-19 16:30:00', 'HK-SERVER-01'),
('ORD_POOL001', 1, 'POOL001', '1', '2025-08-19 16:30:00', 'NY-SERVER-10'),
('ORD_POOL002', 1, 'POOL002', '1', '2025-08-19 17:00:00', 'NY-SERVER-11'),
('ORD_EXCL001', 1, 'POOL_EXCL001', '0', '2025-08-19 16:30:00', 'NY-SERVER-05');

-- =============================================================================
-- V_TRG_BROKER_DIM ADDITIONS
-- =============================================================================
INSERT INTO V_TRG_BROKER_DIM VALUES
('CLIENT_LN001', 'TNL_LN001', 'BROKER', 1),
('CLIENT_LN002', 'TNL_LN002', 'DEALER', 1),
('CLIENT_LN003', 'TNL_LN003', 'NONBROKER', 1),
('CLIENT_TK001', 'TNL_TK001', 'BROKER', 1),
('CLIENT_TK002', 'TNL_TK002', 'NONBROKER', 1),
('CLIENT_HK001', 'TNL_HK001', 'DEALER', 1),
('CLIENT_HK002', 'TNL_HK002', 'BROKER', 1),
('CLIENT_EXCL001', 'TNL_EXCL001', 'NONBROKER', 1),
('CLIENT_EXCL002', 'TNL_EXCL002', 'BROKER', 1),
('CLIENT_EXCL003', 'TNL_EXCL003', 'DEALER', 1),
('CLIENT_EXCL004', 'TNL_EXCL004', 'NONBROKER', 1),
('CLIENT_SWAP001', 'TNL_SWAP001', 'BROKER', 1),
('CLIENT_POOL001', 'TNL_POOL001', 'DEALER', 1),
('CLIENT_POOL002', 'TNL_POOL002', 'NONBROKER', 1),
('CLIENT_ACT001', 'TNL_ACT001', 'BROKER', 1),
('CLIENT_ACT002', 'TNL_ACT002', 'DEALER', 1),
('CLIENT_ACT003', 'TNL_ACT003', 'NONBROKER', 1);

-- =============================================================================
-- V_APP_DEST_DIRECTED_REF ADDITIONS
-- =============================================================================
INSERT INTO V_APP_DEST_DIRECTED_REF VALUES
('ETPMM', 'LSE', '2024-01-01 00:00:00', 0, 1, 0),
('QSE', 'CHIX', '2024-01-01 00:00:00', 1, 1, 0),
('RAZER', 'TURQUOISE', '2024-01-01 00:00:00', 1, 1, 0),
('IEDALGO', 'SWG', '2024-01-01 00:00:00', 1, 1, 0),
('AR-OC', 'AR-OC', '2024-01-01 00:00:00', 0, 1, 0),
('PASSPORT', 'HKEX', '2024-01-01 00:00:00', 0, 1, 0),
('PASSPORT', 'APT', '2024-01-01 00:00:00', 1, 1, 0),
('PT', 'NYSE', '2024-01-01 00:00:00', 0, 1, 0),
('EH', 'NASDAQ', '2024-01-01 00:00:00', 0, 1, 0),
('CARBON', 'ARCA', '2024-01-01 00:00:00', 0, 1, 0),
('JUPITER', 'BATS', '2024-01-01 00:00:00', 0, 1, 0),
('SWAPS', 'OTC', '2024-01-01 00:00:00', 0, 1, 0),
('CHAGG', 'MSPOOL', '2024-01-01 00:00:00', 0, 1, 0),
('CAGG', 'RPOOL', '2024-01-01 00:00:00', 0, 1, 0);

-- =============================================================================
-- FINAL DATA VERIFICATION
-- =============================================================================

-- Count records in each table after all inserts
SELECT 'FINAL_V_ORDER' as table_name, COUNT(*) as row_count FROM ATHENA.V_ORDER
UNION ALL
SELECT 'FINAL_ORDER_PARENT', COUNT(*) FROM ATHENA.ORDER_PARENT
UNION ALL
SELECT 'FINAL_V_ORDER_PARENT_REGULAR_FO', COUNT(*) FROM ATHENA.V_ORDER_PARENT_REGULAR_FO
UNION ALL
SELECT 'FINAL_V_APP_DEST_DIRECTED_REF', COUNT(*) FROM ATHENA.V_APP_DEST_DIRECTED_REF
UNION ALL
SELECT 'FINAL_ORDER_GROUP_MEMBER_PIVOT', COUNT(*) FROM ATHENA.ORDER_GROUP_MEMBER_PIVOT
UNION ALL
SELECT 'FINAL_ORDER_INST_ALL', COUNT(*) FROM ATHENA.ORDER_INST_ALL
UNION ALL
SELECT 'FINAL_ORDER_FILL', COUNT(*) FROM ATHENA.ORDER_FILL
UNION ALL
SELECT 'FINAL_FILL', COUNT(*) FROM ATHENA.FILL
UNION ALL
SELECT 'FINAL_ORDER_POOL', COUNT(*) FROM ATHENA.ORDER_POOL
UNION ALL
SELECT 'FINAL_V_TRG_BROKER_DIM', COUNT(*) FROM ATHENA.V_TRG_BROKER_DIM;

-- Test query to verify regional data distribution
SELECT 
    REGION,
    COUNT(*) as order_count,
    COUNT(DISTINCT APP_CODE) as distinct_apps,
    COUNT(DISTINCT ACTION_TYPE_CODE) as distinct_actions
FROM ATHENA.V_ORDER 
WHERE DB_UPDATE_TIME >= '2025-08-19 16:00:00.000000' 
AND DB_UPDATE_TIME <= '2025-08-19 20:00:00.000000'
GROUP BY REGION
ORDER BY REGION;

-- Test exclusion scenarios
SELECT 
    APP_CODE,
    ETS_ORDER_SUB_TYPE,
    ACTION_TYPE_CODE,
    COUNT(*) as count
FROM ATHENA.V_ORDER 
WHERE APP_CODE IN ('PT', 'EH', 'CARBON', 'JUPITER', 'CHAGG', 'CAGG')
GROUP BY APP_CODE, ETS_ORDER_SUB_TYPE, ACTION_TYPE_CODE
ORDER BY APP_CODE;

