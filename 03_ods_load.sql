
-- ============================================
-- BFSI DATA WAREHOUSE PROJECT
-- ODS LOAD FROM STAGING
-- ============================================

-- 1. ODS Accounts
INSERT INTO ods_accounts
(
    AccountID, AccountType, Balance, CreditScore,
    Currency, CustomerID, DateOpened, ManagerID, ODLimit,
    load_dt, load_ts
)
SELECT DISTINCT
    AccountID,
    TRIM(AccountType),
    Balance,
    CreditScore,
    UPPER(Currency),
    CustomerID,
    DateOpened,
    ManagerID,
    ODLimit,
    CURRENT_DATE,
    CURRENT_TIMESTAMP
FROM stg_accounts
WHERE AccountID IS NOT NULL;


-- 2. ODS Transactions
INSERT INTO ods_transactions
(
    AccountID, Amount, Currency, Description, EventTs,
    Status, Suspicious, TransactionDate, TransactionFee,
    TransactionID, TransactionType, load_dt, load_ts
)
SELECT
    AccountID,
    Amount,
    Currency,
    Description,
    EventTs,
    Status,
    Suspecious,
    TransactionDate,
    TransactionFee,
    TransactionID,
    TransactionType,
    CURRENT_DATE,
    CURRENT_TIMESTAMP
FROM stg_transactions;


-- 3. ODS Payments
INSERT INTO ods_payments
(
    Amount, AuditTrial, ClearingSystem, Currency,
    CustomerSegment, Description, ExchangeRate, Fee,
    FromAccountID, MerchantName, PaymentDate, PaymentID,
    PaymentType, ToAccountID, load_dt, load_ts
)
SELECT
    Amount, AuditTrial, ClearingSystem, Currency,
    CustomerSegment, Description, ExchangeRate, Fee,
    FromAccountID, MerchantName, PaymentDate, PaymentID,
    PaymentType, ToAccountID,
    CURRENT_DATE, CURRENT_TIMESTAMP
FROM stg_payments;


-- 4. ODS Credit Card
INSERT INTO ods_creditcard
(
    Balance, BillCycle, CardID, CardNumber, CardType,
    CreditLimit, CustomerID, ExpirationDate, InterestRate,
    IssueDate, Status, load_dt, load_ts
)
SELECT
    Balance, BillCycle, CardID, CardNumber, CardType,
    CreditLimit, CustomerID, ExpirationDate, InterestRate,
    IssueDate, Status,
    CURRENT_DATE, CURRENT_TIMESTAMP
FROM stg_creditcard;


-- 5. ODS Loans
INSERT INTO ods_loans
(
    Amount, Collateral, CustomerID, EndDate, InterestRate,
    LoanID, LoanType, PaymentFrequency, StartDate, Status,
    load_dt, load_ts
)
SELECT
    Amount, Collateral, CustomerID, EndDate, InterestRate,
    LoanID, LoanType, PaymentFrequency, StartDate, Status,
    CURRENT_DATE, CURRENT_TIMESTAMP
FROM stg_loans;


-- 6. ODS Customer Profile
INSERT INTO ods_cust_profile
(
    Address, BranchID, CustomerID, DateOfBirth, Email,
    FirstName, LastName, PhoneNumber, load_dt, load_ts
)
SELECT
    Address,
    BranchID,
    CustomerID,
    DateOfBirth,
    Email,
    TRIM(FirstName),
    TRIM(LastName),
    SUBSTRING(PhoneNumber, 1, 20),
    CURRENT_DATE,
    CURRENT_TIMESTAMP
FROM stg_cust_profile;


-- 7. ODS Branches
INSERT INTO ods_branches
(
    Address, BranchID, BranchName, City, State, Zipcode,
    load_dt, load_ts
)
SELECT
    Address, BranchID, BranchName, City, State, Zipcode,
    CURRENT_DATE, CURRENT_TIMESTAMP
FROM stg_branches;


-- 8. ODS Employees
INSERT INTO ods_employees
(
    BranchID, EmployeeID, FirstName, Hiredate,
    LastName, ManagerID, Position, load_dt, load_ts
)
SELECT
    BranchID, EmployeeID, FirstName, Hiredate,
    LastName, ManagerID, Position,
    CURRENT_DATE, CURRENT_TIMESTAMP
FROM stg_employees;

SELECT 'ods_accounts' AS table_name, COUNT(*) AS total_rows FROM ods_accounts
UNION ALL
SELECT 'ods_branches', COUNT(*) FROM ods_branches
UNION ALL
SELECT 'ods_creditcard', COUNT(*) FROM ods_creditcard
UNION ALL
SELECT 'ods_cust_profile', COUNT(*) FROM ods_cust_profile
UNION ALL
SELECT 'ods_employees', COUNT(*) FROM ods_employees
UNION ALL
SELECT 'ods_loans', COUNT(*) FROM ods_loans
UNION ALL
SELECT 'ods_payments', COUNT(*) FROM ods_payments
UNION ALL
SELECT 'ods_transactions', COUNT(*) FROM ods_transactions;
