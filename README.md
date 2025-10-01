# FODO_DBX_LESSTIME Notebook - Sample Datasets for Snowflake

## Overview

This repository contains comprehensive sample datasets designed to test the `FODO_DBX_LESSTIME.ipynb` notebook with Snowflake as the data source. The notebook performs complex financial trading data analysis with derived field calculations across multiple regions and business scenarios.

## Files Included

1. **`FODO_DBX_LESSTIME.ipynb`** - The main notebook that processes order data
2. **`snowflake_sample_data_setup.sql`** - Core sample data setup script
3. **`snowflake_extended_test_data.sql`** - Extended test data for comprehensive testing
4. **`README.md`** - This documentation file

## Prerequisites

- Snowflake account with appropriate permissions
- Python environment with required packages:
  - `snowflake-snowpark-python`
  - `pyspark`
  - Standard data analysis libraries

## Setup Instructions

### 1. Database Setup

Execute the SQL scripts in the following order:

```sql
-- Step 1: Run the core setup
-- This creates the database, schemas, and basic sample data
@snowflake_sample_data_setup.sql

-- Step 2: Run the extended test data (optional but recommended)
-- This adds more comprehensive test scenarios
@snowflake_extended_test_data.sql
```

### 2. Snowflake Configuration

Update your Snowflake connection parameters in the notebook:
- Database: `ATHENA_DB`
- Schemas: `ATHENA` (for source data), `STAGING` (for output tables)

### 3. Notebook Configuration

Ensure the following environment variables and configurations are set:
- Snowpark session properly configured
- Java environment variables set correctly
- Spark Connect mode enabled

## Sample Data Overview

### Core Tables

| Table Name | Records | Description |
|------------|---------|-------------|
| `V_ORDER` | 22 | Main order data with various order types and regions |
| `ORDER_PARENT` | 22 | Order hierarchy and parent-child relationships |
| `ORDER_FILL` | 13 | Order execution/fill data |
| `FILL` | 13 | Fill details including quantities and markets |
| `ORDER_INST_ALL` | 22 | Order instructions and routing details |
| `ORDER_GROUP_MEMBER_PIVOT` | 22 | Order grouping and aggregation data |
| `ORDER_POOL` | 11 | Order pool membership data |
| `V_TRG_BROKER_DIM` | 22 | Broker dimension data for client classification |
| `V_APP_DEST_DIRECTED_REF` | 19 | Application destination reference data |
| `V_ORDER_PARENT_REGULAR_FO` | 9 | Parent order reference data |

### Regional Coverage

The sample data includes orders from multiple regions to test region-specific business logic:

- **NY (New York)**: 12 orders - Tests US market rules and exclusions
- **LN (London)**: 3 orders - Tests European market rules
- **TK (Tokyo)**: 2 orders - Tests Asian market rules (Japan)
- **HK (Hong Kong)**: 2 orders - Tests Asian market rules (Hong Kong)

### Business Scenario Coverage

#### 1. Order Types and Actions
- Market orders, Limit orders, Stop orders
- Various action types: New (0), Cancel (5), Replace (4), Fill (E), etc.
- Exclusion scenarios with action types 7, 8, 9, C, G, H, U, V, W

#### 2. Application Codes
- **ETPMM**, **QSE** - Electronic trading platforms
- **RAZER** - Algorithmic trading system
- **APT** - Automated trading platform
- **PT**, **EH**, **CARBON** - Test exclusion rules (Rule 2)
- **JUPITER** - Test exclusion rules (Rule 8)
- **CHAGG**, **CAGG** - Aggregation systems
- **PASSPORT** - Cross-regional trading

#### 3. Exclusion Rules Testing
The data includes scenarios to test all 11 exclusion rules (RULE_2 through RULE_11):
- Error orders from specific applications
- Sales and multi-leg orders
- Swaps and synthetic instruments
- Pool orders and aggregated orders
- Journal and swing trades

#### 4. Client/Firm Classification
- Various order capacity codes (A, B, C, D, E, F, G, H, I, J, K, M, N, P, R, etc.)
- Different customer types (0=Client, 1=Firm)
- Broker dealer classifications

#### 5. Fill and Execution Data
- Partial fills and complete fills
- Multiple fills per order
- Different fill action types
- Trade message versioning

## Key Derived Fields Tested

The notebook calculates several derived fields that are tested with this sample data:

1. **`deriv_client_firm`** - Client vs Firm classification
2. **`deriv_exclusion_606`** - Rule 606 exclusion flags (RULE_2 through RULE_11)
3. **`deriv_is_directed`** - Directed vs non-directed order classification
4. **`deriv_is_root`** - Root order identification
5. **`deriv_is_hedge`** - Hedge order identification
6. **`deriv_filled_qty`** - Calculated filled quantities
7. **`deriv_is_journal`** - Journal trade identification
8. **`deriv_is_swing`** - Swing trade identification
9. **`deriv_is_leaf_606`** - Leaf order identification for Rule 606
10. **`deriv_is_brokerdealer`** - Broker-dealer classification
11. **`deriv_liquidity_duration`** - Liquidity duration calculations

## Testing Scenarios

### Basic Functionality Test
```sql
-- Verify basic order processing
SELECT COUNT(*) FROM ATHENA.V_ORDER 
WHERE DB_UPDATE_TIME >= '2025-08-19 16:00:00.000000' 
AND DB_UPDATE_TIME <= '2025-08-19 20:00:00.000000';
```

### Regional Distribution Test
```sql
-- Test regional data distribution
SELECT REGION, COUNT(*) 
FROM ATHENA.V_ORDER 
GROUP BY REGION;
```

### Exclusion Rules Test
```sql
-- Test exclusion scenarios
SELECT APP_CODE, ETS_ORDER_SUB_TYPE, COUNT(*) 
FROM ATHENA.V_ORDER 
WHERE APP_CODE IN ('PT', 'EH', 'CARBON', 'JUPITER')
GROUP BY APP_CODE, ETS_ORDER_SUB_TYPE;
```

## Expected Outputs

After running the notebook, you should see:

1. **Staging Tables Populated**:
   - `STAGING.ATHENA_ORDER_FODO_INTERIM_ALL_DERIVED_FIELDS_TEST_SF_SPARK`
   - `STAGING.ATHENA_ORDER_FODO_INTERIM_ALL_DERIVED_FIELDS_TEST_SF_SPARK_2`
   - `STAGING.ORDER_ID_VID_SF_SPARK`
   - `STAGING.ORDER_ID_SF_SPARK`

2. **Derived Field Values**:
   - Client/Firm classifications based on regional rules
   - Exclusion flags for various business scenarios
   - Correctly calculated fill quantities
   - Proper parent-child relationship handling

## Troubleshooting

### Common Issues

1. **Connection Issues**
   - Verify Snowflake credentials and permissions
   - Ensure the `ATHENA_DB` database exists and is accessible

2. **Schema Issues**
   - Confirm both `ATHENA` and `STAGING` schemas are created
   - Verify table structures match expected formats

3. **Data Issues**
   - Check that all reference data is properly loaded
   - Verify date ranges match the notebook's filter conditions

4. **Performance Issues**
   - Consider partitioning large datasets by date
   - Adjust Spark configuration parameters as needed

### Validation Queries

```sql
-- Check data completeness
SELECT 
    'V_ORDER' as table_name, COUNT(*) as records 
FROM ATHENA.V_ORDER
UNION ALL
SELECT 'ORDER_PARENT', COUNT(*) FROM ATHENA.ORDER_PARENT
UNION ALL
SELECT 'ORDER_FILL', COUNT(*) FROM ATHENA.ORDER_FILL;

-- Verify staging table creation
SELECT COUNT(*) FROM STAGING.ATHENA_ORDER_FODO_INTERIM_ALL_DERIVED_FIELDS_TEST_SF_SPARK_2;
```

## Data Model Relationships

```
V_ORDER (main table)
├── ORDER_PARENT (1:1 on order_id, order_vid)
├── ORDER_FILL (1:N on order_id, order_vid) 
│   └── FILL (1:1 on fill_id, fill_vid)
├── ORDER_INST_ALL (1:1 on order_id, order_vid)
├── ORDER_GROUP_MEMBER_PIVOT (1:1 on order_id, order_vid)
├── ORDER_POOL (1:1 on order_id, order_vid)
├── V_APP_DEST_DIRECTED_REF (N:1 on app_code=application, dest_id=destination_id)
└── V_TRG_BROKER_DIM (N:1 on client_id=clientid)
```

## Advanced Testing

For comprehensive testing, modify the date ranges in the notebook to use different time windows:

```python
# Test different date ranges
start_time_str = "2025-08-19 16:00:00"
end_time_str = "2025-08-19 20:00:00"
```

The sample data is designed to fall within this time range, but you can adjust as needed for your testing scenarios.

## Support

For issues with:
- **Sample Data**: Check the SQL scripts and verify all inserts completed successfully
- **Notebook Execution**: Review Snowpark configuration and connection settings
- **Business Logic**: Refer to the derived field calculation logic in the notebook cells

This sample dataset provides comprehensive coverage of the business scenarios and edge cases handled by the FODO_DBX_LESSTIME notebook, enabling thorough testing and validation of the data processing pipeline.

