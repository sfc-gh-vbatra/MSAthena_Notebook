# Quick Start Guide - FODO_DBX_LESSTIME Sample Data

## 🚀 Get Started in 4 Steps

### Step 1: Setup Snowflake Database (2 minutes)
```sql
-- Copy and paste this entire script into your Snowflake worksheet
-- File: snowflake_sample_data_setup.sql

-- Creates: ATHENA_DB database, ATHENA and STAGING schemas
-- Loads: 5 core orders + reference data for basic testing
```

### Step 2: Fix Missing Table Names (30 seconds) - Required
```sql
-- Copy and paste this script to create expected table/view names
-- File: snowflake_fix_missing_tables.sql

-- Creates: Views with exact names the notebook expects (v_order_fo, etc.)
-- Fixes: "TABLE_OR_VIEW_NOT_FOUND" errors
```

### Step 3: Add Extended Test Data (1 minute) - Optional but Recommended
```sql
-- Copy and paste this script for comprehensive testing
-- File: snowflake_extended_test_data.sql

-- Adds: 17 additional orders covering all regions and business scenarios
-- Total: 22 orders across NY, LN, TK, HK regions
```

### Step 4: Update Notebook Configuration
```python
# In cell 0 of FODO_DBX_LESSTIME.ipynb, ensure:
session.use_database('ATHENA_DB')
# session.use_schema('ATHENA')  # This line should be commented as shown
```

## ✅ Verification

Run this query to verify setup:
```sql
SELECT 'Setup Complete!' as status, COUNT(*) as total_orders 
FROM ATHENA_DB.ATHENA.V_ORDER;
-- Expected: 22 orders (5 basic + 17 extended)
```

## 🎯 Quick Test

Run the notebook cells 1-6 to test basic functionality:
- Cell 1: Should return count of orders in date range
- Cell 6: Should return count > 0

## 📊 Sample Data Summary

| Region | Orders | Description |
|--------|--------|-------------|
| NY | 12 | US market scenarios + exclusion testing |
| LN | 3 | European market rules |
| TK | 2 | Japan market rules |
| HK | 2 | Hong Kong market rules |
| **Total** | **22** | **All business scenarios covered** |

## 🔧 Expected Results

After running the complete notebook:
- **Processing Time**: ~2-5 minutes
- **Final Count**: 22 processed orders
- **Output Tables**: 4 staging tables created in `STAGING` schema
- **Derived Fields**: All 11 business rules tested

## 🚨 Common Issues

1. **"TABLE_OR_VIEW_NOT_FOUND: athena.v_order_fo"** → Run the fix script (`snowflake_fix_missing_tables.sql`)
2. **"Table not found"** → Run setup scripts first
3. **"Permission denied"** → Ensure you have CREATE privileges on Snowflake
4. **"No data returned"** → Check date filters match sample data dates (2025-08-19)

## 💡 Next Steps

After successful setup:
1. Explore the `README.md` for detailed documentation
2. Modify date ranges to test different scenarios
3. Add your own test data following the same schema patterns

---
**Need Help?** Check the full `README.md` for troubleshooting and advanced scenarios.
