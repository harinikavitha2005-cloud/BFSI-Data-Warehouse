
-- 1. SCD Type 1 - Customer Dimension

TRUNCATE TABLE dim_customers;

INSERT INTO dim_customers (
    CustomerID,
    FirstName,
    LastName,
    Email,
    PhoneNumber,
    Address,
    DateOfBirth,
    BranchID,
    effective_date
)
SELECT DISTINCT
    CustomerID,
    FirstName,
    LastName,
    Email,
    PhoneNumber,
    Address,
    DateOfBirth,
    BranchID,
    CURRENT_DATE
FROM ods_cust_profile;


-- 2. SCD Type 2 - Branch Dimension

SET SQL_SAFE_UPDATES = 0;

UPDATE dim_branches d
JOIN ods_branches o
    ON d.BranchID = o.BranchID
SET
    d.end_date = CURRENT_DATE - INTERVAL 1 DAY,
    d.is_current = 0
WHERE
    d.is_current = 1
    AND (
        d.Address <> o.Address
        OR d.BranchName <> o.BranchName
        OR d.City <> o.City
        OR d.State <> o.State
        OR d.Zipcode <> o.Zipcode
    );

INSERT INTO dim_branches (
    Address,
    BranchID,
    BranchName,
    City,
    State,
    Zipcode,
    start_date,
    end_date,
    is_current
)
SELECT
    o.Address,
    o.BranchID,
    o.BranchName,
    o.City,
    o.State,
    o.Zipcode,
    CURRENT_DATE,
    NULL,
    1
FROM ods_branches o
LEFT JOIN dim_branches d
    ON o.BranchID = d.BranchID
    AND d.is_current = 1
WHERE
    d.BranchID IS NULL
    OR d.Address <> o.Address
    OR d.BranchName <> o.BranchName
    OR d.City <> o.City
    OR d.State <> o.State
    OR d.Zipcode <> o.Zipcode;


-- 3. Employee Dimension

INSERT INTO dim_employees (
    BranchID,
    EmployeeID,
    FirstName,
    Hiredate,
    LastName,
    ManagerID,
    Position
)
SELECT DISTINCT
    BranchID,
    EmployeeID,
    FirstName,
    Hiredate,
    LastName,
    ManagerID,
    Position
FROM ods_employees;


-- 4. Loan Dimension

INSERT INTO dim_loans (
    Amount,
    Collateral,
    CustomerID,
    EndDate,
    InterestRate,
    LoanID,
    LoanType,
    PaymentFrequency,
    StartDate,
    Status
)
SELECT DISTINCT
    Amount,
    Collateral,
    CustomerID,
    EndDate,
    InterestRate,
    LoanID,
    LoanType,
    PaymentFrequency,
    StartDate,
    Status
FROM ods_loans;

    
