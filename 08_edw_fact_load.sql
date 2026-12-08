USE jsubthvs_inceptezlearn;

CREATE INDEX idx_ods_loans_customer
ON ods_loans (CustomerID);

CREATE INDEX idx_dim_customers_customer
ON dim_customers (CustomerID);

CREATE INDEX idx_dim_customers_branch
ON dim_customers (BranchID);

CREATE INDEX idx_dim_branches_branch_current
ON dim_branches (BranchID, is_current);

CREATE TABLE fact_loans_duplicate_backup_20261208 AS
SELECT *
FROM fact_loans
WHERE load_ts IN (
    '2026-12-08 01:44:42',
    '2026-12-08 01:46:14'
);

SELECT COUNT(*) AS backup_records
FROM fact_loans_duplicate_backup_20261208;

-- Load fact_loan_summary

USE jsubthvs_inceptezlearn;

INSERT INTO fact_loan_summary (
    BranchID,
    RiskIndicator,
    LoanCount,
    TotalLoanAmount,
    AverageLoanAmount,
    MaximumLoanAmount,
    MinimumLoanAmount,
    HighValueLoanCount,
    HighValueLoanAmount,
    ActiveLoanCount,
    ClosedLoanCount,
    AverageInterestRate,
    AverageLoanDurationMonths,
    load_dt,
    load_ts
)
SELECT
    BranchID,
    RiskIndicator,
    COUNT(*) AS LoanCount,
    SUM(Amount) AS TotalLoanAmount,
    AVG(Amount) AS AverageLoanAmount,
    MAX(Amount) AS MaximumLoanAmount,
    MIN(Amount) AS MinimumLoanAmount,
    SUM(HighValueFlag = 'Y') AS HighValueLoanCount,
    SUM(CASE
        WHEN HighValueFlag = 'Y' THEN Amount
        ELSE 0
    END) AS HighValueLoanAmount,
    SUM(Status = 'Active') AS ActiveLoanCount,
    SUM(Status = 'Closed') AS ClosedLoanCount,
    AVG(InterestRate) AS AverageInterestRate,
    AVG(LoanDurationMonths) AS AverageLoanDurationMonths,
    CURRENT_DATE,
    CURRENT_TIMESTAMP
FROM fact_loans
GROUP BY BranchID, RiskIndicator;


