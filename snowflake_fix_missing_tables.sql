-- =============================================================================
-- FIX SCRIPT FOR MISSING TABLES IN FODO_DBX_LESSTIME NOTEBOOK
-- =============================================================================
-- This script creates the specific table/view names that the notebook expects

USE DATABASE ATHENA_DB;
USE SCHEMA ATHENA;

-- =============================================================================
-- 1. CREATE V_ORDER_FO (The notebook expects this specific name)
-- =============================================================================
-- The notebook references 'athena.v_order_fo' but we created 'V_ORDER'
-- Create a view that maps to our existing V_ORDER table

CREATE OR REPLACE VIEW V_ORDER_FO AS 
SELECT * FROM V_ORDER;

-- =============================================================================
-- 2. CREATE V_ORDER (lowercase) - notebook also references this
-- =============================================================================
-- Some cells reference 'V_order' (mixed case)

CREATE OR REPLACE VIEW V_order AS 
SELECT * FROM V_ORDER;

-- =============================================================================
-- 3. CREATE v_order_fo (all lowercase) - for case sensitivity
-- =============================================================================

CREATE OR REPLACE VIEW v_order_fo AS 
SELECT * FROM V_ORDER;

-- =============================================================================
-- 4. CREATE v_order (all lowercase)
-- =============================================================================

CREATE OR REPLACE VIEW v_order AS 
SELECT * FROM V_ORDER;

-- =============================================================================
-- 5. CREATE v_order_parent_regular_fo (lowercase version)
-- =============================================================================

CREATE OR REPLACE VIEW v_order_parent_regular_fo AS 
SELECT * FROM V_ORDER_PARENT_REGULAR_FO;

-- =============================================================================
-- 6. CREATE v_app_dest_directed_ref (lowercase version)
-- =============================================================================

CREATE OR REPLACE VIEW v_app_dest_directed_ref AS 
SELECT * FROM V_APP_DEST_DIRECTED_REF;

-- =============================================================================
-- 7. CREATE v_trg_broker_dim (lowercase version)
-- =============================================================================

CREATE OR REPLACE VIEW v_trg_broker_dim AS 
SELECT * FROM V_TRG_BROKER_DIM;

-- =============================================================================
-- 8. CREATE order_group_member_pivot (lowercase, no prefix)
-- =============================================================================

CREATE OR REPLACE VIEW order_group_member_pivot AS 
SELECT * FROM ORDER_GROUP_MEMBER_PIVOT;

-- =============================================================================
-- 9. CREATE order_inst_all (lowercase, no prefix)
-- =============================================================================

CREATE OR REPLACE VIEW order_inst_all AS 
SELECT * FROM ORDER_INST_ALL;

-- =============================================================================
-- 10. CREATE order_fill (lowercase, no prefix)
-- =============================================================================

CREATE OR REPLACE VIEW order_fill AS 
SELECT * FROM ORDER_FILL;

-- =============================================================================
-- 11. CREATE fill (lowercase, no prefix)
-- =============================================================================

CREATE OR REPLACE VIEW fill AS 
SELECT * FROM FILL;

-- =============================================================================
-- 12. CREATE order_pool (lowercase, no prefix)
-- =============================================================================

CREATE OR REPLACE VIEW order_pool AS 
SELECT * FROM ORDER_POOL;

-- =============================================================================
-- 13. CREATE order_parent (lowercase, no prefix)
-- =============================================================================

CREATE OR REPLACE VIEW order_parent AS 
SELECT * FROM ORDER_PARENT;

-- =============================================================================
-- VERIFICATION
-- =============================================================================

-- Test that all expected tables/views now exist
SELECT 'v_order_fo' as view_name, COUNT(*) as row_count FROM v_order_fo
UNION ALL
SELECT 'V_order', COUNT(*) FROM V_order  
UNION ALL
SELECT 'order_parent', COUNT(*) FROM order_parent
UNION ALL
SELECT 'v_order_parent_regular_fo', COUNT(*) FROM v_order_parent_regular_fo
UNION ALL
SELECT 'v_app_dest_directed_ref', COUNT(*) FROM v_app_dest_directed_ref
UNION ALL
SELECT 'order_group_member_pivot', COUNT(*) FROM order_group_member_pivot
UNION ALL
SELECT 'order_inst_all', COUNT(*) FROM order_inst_all
UNION ALL
SELECT 'order_fill', COUNT(*) FROM order_fill
UNION ALL
SELECT 'fill', COUNT(*) FROM fill
UNION ALL
SELECT 'order_pool', COUNT(*) FROM order_pool
UNION ALL
SELECT 'v_trg_broker_dim', COUNT(*) FROM v_trg_broker_dim;

-- Test the specific query that was failing
SELECT COUNT(*) as v_order_fo_count
FROM athena.v_order_fo o 
WHERE o.master_source_ind = '1' 
AND o.db_update_time >= '2025-08-19 16:00:00.000000' 
AND o.db_update_time <= '2025-08-19 20:00:00.000000' 
AND UPPER(SUBSTR(o.server_name,1,2)) = 'NY';

SHOW VIEWS;

