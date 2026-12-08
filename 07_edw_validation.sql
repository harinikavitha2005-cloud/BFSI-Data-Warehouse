SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND (
      TABLE_NAME LIKE 'dim_%'
      OR TABLE_NAME LIKE 'fact_%'
  )
ORDER BY TABLE_NAME;

-- 1. Verify EDW dimension and fact tables

SELECT TABLE_NAME
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = DATABASE()
  AND (
      TABLE_NAME LIKE 'dim_%'
      OR TABLE_NAME LIKE 'fact_%'
  )
ORDER BY TABLE_NAME;

SELECT
    COUNT(*) AS total_loans,
    SUM(c.CustomerID IS NULL) AS unmatched_customers
FROM ods_loans o
LEFT JOIN dim_customers c
    ON o.CustomerID = c.CustomerID;
    
SELECT COUNT(*) AS total_customers
FROM dim_customers;


-- Verify customer dimension
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT CustomerID) AS unique_customers
FROM dim_customers;

-- Verify branch dimension
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT BranchID) AS unique_branches,
    SUM(is_current = 1) AS current_branches
FROM dim_branches;

-- Verify employee dimension
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT EmployeeID) AS unique_employees
FROM dim_employees;

-- Verify loan dimension
SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT LoanID) AS unique_loans
FROM dim_loans;

-- Verify loan-customer relationship
SELECT
    COUNT(*) AS total_loans,
    SUM(c.CustomerID IS NULL) AS unmatched_customers
FROM ods_loans o
LEFT JOIN dim_customers c
    ON o.CustomerID = c.CustomerID;
    
SELECT
    COUNT(*) AS total_loans,
    SUM(StartDate IS NULL) AS null_start_dates,
    SUM(EndDate IS NULL) AS null_end_dates,
    SUM(StartDate > EndDate) AS invalid_date_ranges
FROM ods_loans;

USE jsubthvs_inceptezlearn;

SELECT
    TABLE_NAME,
    INDEX_NAME,
    COLUMN_NAME
FROM INFORMATION_SCHEMA.STATISTICS
WHERE TABLE_SCHEMA = DATABASE()
  AND TABLE_NAME IN (
      'ods_loans',
      'dim_customers',
      'dim_branches'
  )
ORDER BY TABLE_NAME, INDEX_NAME, SEQ_IN_INDEX;

SELECT
    occurrence_count,
    COUNT(*) AS number_of_loan_ids
FROM (
    SELECT
        LoanID,
        COUNT(*) AS occurrence_count
    FROM fact_loans
    GROUP BY LoanID
) AS loan_counts
GROUP BY occurrence_count
ORDER BY occurrence_count;

SELECT
    load_ts,
    COUNT(*) AS records_inserted
FROM fact_loans
GROUP BY load_ts
ORDER BY load_ts;

SELECT
    load_ts,
    COUNT(*) AS total_records,
    COUNT(DISTINCT LoanID) AS unique_loans
FROM fact_loans
GROUP BY load_ts
ORDER BY load_ts;

SELECT
    load_ts,
    COUNT(*) AS records_to_remove,
    COUNT(DISTINCT LoanID) AS unique_loan_ids
FROM fact_loans
WHERE load_ts IN (
    '2026-12-08 01:44:42',
    '2026-12-08 01:46:14'
)
GROUP BY load_ts
ORDER BY load_ts;

CREATE TABLE fact_loans_duplicate_backup_20261208 AS
SELECT *
FROM fact_loans
WHERE load_ts IN (
    '2026-12-08 01:44:42',
    '2026-12-08 01:46:14'
);

SELECT COUNT(*) AS backup_records
FROM fact_loans_duplicate_backup_20261208;
