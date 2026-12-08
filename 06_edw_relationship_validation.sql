SELECT COUNT(*) AS total_customers
FROM dim_customers;

SELECT COUNT(*) AS total_loans
FROM ods_loans;

SELECT
    COUNT(*) AS checked_loans,
    SUM(c.CustomerID IS NULL) AS unmatched_customers
FROM (
    SELECT CustomerID
    FROM ods_loans
    LIMIT 1000
) o
LEFT JOIN dim_customers c
    ON o.CustomerID = c.CustomerID;
    
SELECT
    COUNT(*) AS checked_loans,
    SUM(c.CustomerID IS NULL) AS unmatched_customers
FROM (
    SELECT CustomerID
    FROM ods_loans
    LIMIT 9000 OFFSET 1000
) o
LEFT JOIN dim_customers c
    ON o.CustomerID = c.CustomerID;
    
SELECT
    COUNT(*) AS checked_customers,
    SUM(b.BranchID IS NULL) AS unmatched_branches
FROM (
    SELECT BranchID
    FROM dim_customers
    LIMIT 1000
) c
LEFT JOIN dim_branches b
    ON c.BranchID = b.BranchID
    AND b.is_current = 1;
    
SELECT
    COUNT(*) AS checked_customers,
    SUM(b.BranchID IS NULL) AS unmatched_branches
FROM (
    SELECT BranchID
    FROM dim_customers
    LIMIT 49001 OFFSET 1000
) c
LEFT JOIN dim_branches b
    ON c.BranchID = b.BranchID
    AND b.is_current = 1;
    
SELECT
    MIN(LoanID) AS min_loan_id,
    MAX(LoanID) AS max_loan_id,
    MIN(CustomerID) AS min_customer_id,
    MAX(CustomerID) AS max_customer_id
FROM ods_loans;

SELECT
    MIN(BranchID) AS min_branch_id,
    MAX(BranchID) AS max_branch_id
FROM dim_branches;

SELECT
    COUNT(*) AS non_numeric_branch_ids
FROM dim_branches
WHERE BranchID NOT REGEXP '^[0-9]+$';