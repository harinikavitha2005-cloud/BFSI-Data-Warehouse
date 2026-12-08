
USE jsubthvs_inceptezlearn;

-- =====================================================
-- 1. HIGH VALUE LOANS MART
-- =====================================================

INSERT INTO loans_mart_fact_high_value_loans (
    LoanID,
    CustomerID,
    BranchID,
    Amount,
    InterestRate,
    StartDate,
    EndDate,
    PaymentFrequency,
    Status,
    OutstandingBalance,
    LoanDurationMonths,
    RiskIndicator,
    HighValueFlag,
    LoanCategory,
    load_dt,
    load_ts
)
SELECT
    LoanID,
    CustomerID,
    BranchID,
    Amount,
    InterestRate,
    StartDate,
    EndDate,
    PaymentFrequency,
    Status,
    OutstandingBalance,
    LoanDurationMonths,
    RiskIndicator,
    HighValueFlag,
    CASE
        WHEN RiskIndicator = 'HIGH'
            THEN 'HIGH_VALUE_HIGH_RISK'
        WHEN RiskIndicator = 'MEDIUM'
            THEN 'HIGH_VALUE_MEDIUM_RISK'
        ELSE 'HIGH_VALUE_LOW_RISK'
    END,
    CURRENT_DATE,
    CURRENT_TIMESTAMP
FROM fact_loans
WHERE HighValueFlag = 'Y';


-- =====================================================
-- 2. TRANSACTION FACT MART
-- =====================================================

INSERT INTO trans_mart_fact_transactions (
    AccountID,
    Amount,
    Currency,
    Description,
    EventTs,
    Status,
    Suspicious,
    TransactionDate,
    TransactionFee,
    TransactionID,
    TransactionType,
    transaction_flag
)
SELECT
    AccountID,
    Amount,
    Currency,
    Description,
    EventTs,
    Status,
    Suspicious,
    TransactionDate,
    TransactionFee,
    TransactionID,
    TransactionType,
    CASE
        WHEN Suspicious THEN 'FLAGGED'
        ELSE 'NORMAL'
    END
FROM ods_transactions;

USE jsubthvs_inceptezlearn;

CREATE INDEX idx_ods_accounts_customer
ON ods_accounts (CustomerID);

CREATE INDEX idx_trans_mart_account
ON trans_mart_fact_transactions (AccountID);
-- =====================================================
-- 3. BRANCH TRANSACTION SUMMARY MART
-- =====================================================

USE jsubthvs_inceptezlearn;

INSERT INTO trans_mart_agg_branch_trans_summary (
    BranchID,
    BranchName,
    Total_Customers,
    Total_Accounts,
    Total_Balance,
    Total_Transactions,
    load_dt,
    load_ts
)
SELECT
    b.BranchID,
    b.BranchName,
    COALESCE(c.CustomerCount, 0),
    COALESCE(a.AccountCount, 0),
    COALESCE(a.TotalBalance, 0),
    COALESCE(t.TotalTransactions, 0),
    CURRENT_DATE,
    CURRENT_TIMESTAMP
FROM dim_branches b

LEFT JOIN (
    SELECT
        BranchID,
        COUNT(DISTINCT CustomerID) AS CustomerCount
    FROM dim_customers
    GROUP BY BranchID
) c ON c.BranchID = b.BranchID

LEFT JOIN (
    SELECT
        dc.BranchID,
        COUNT(DISTINCT oa.AccountID) AS AccountCount,
        SUM(oa.Balance) AS TotalBalance
    FROM dim_customers dc
    INNER JOIN ods_accounts oa
        ON oa.CustomerID = dc.CustomerID
    GROUP BY dc.BranchID
) a ON a.BranchID = b.BranchID

LEFT JOIN (
    SELECT
        dc.BranchID,
        SUM(t.Amount) AS TotalTransactions
    FROM dim_customers dc
    INNER JOIN ods_accounts oa
        ON oa.CustomerID = dc.CustomerID
    INNER JOIN trans_mart_fact_transactions t
        ON t.AccountID = oa.AccountID
    GROUP BY dc.BranchID
) t ON t.BranchID = b.BranchID;
-- =====================================================
-- 4. PAYMENT FACT MART
-- =====================================================

INSERT INTO payment_mart_fact_payments (
    Amount,
    AuditTrial,
    ClearingSystem,
    Currency,
    CustomerSegment,
    Description,
    ExchangeRate,
    Fee,
    FromAccountID,
    MerchantName,
    PaymentDate,
    PaymentID,
    PaymentType,
    ToAccountID,
    load_dt,
    load_ts,
    AmountInBaseCurrency
)
SELECT
    Amount,
    AuditTrial,
    ClearingSystem,
    Currency,
    CustomerSegment,
    Description,
    ExchangeRate,
    Fee,
    FromAccountID,
    MerchantName,
    PaymentDate,
    PaymentID,
    PaymentType,
    ToAccountID,
    CURRENT_DATE,
    CURRENT_TIMESTAMP,
    CAST(Amount * ExchangeRate AS DECIMAL(18,2))
FROM ods_payments;


-- =====================================================
-- 5. CREDIT CARD FACT MART
-- Execute only after checking source data types.
-- =====================================================

USE jsubthvs_inceptezlearn;

INSERT INTO cc_mart_fact_creditcard (
    customerid,
    loanid,
    employeeid,
    firstname,
    phonenumber,
    cardid,
    cardtype,
    balance,
    creditlimit,
    billcycle,
    issuedate,
    utilization_percent,
    load_dt,
    load_ts
)
SELECT
    CAST(oc.CustomerID AS UNSIGNED),
    NULL,
    NULL,
    dcu.FirstName,
    dcu.PhoneNumber,
    CAST(oc.CardID AS UNSIGNED),
    oc.CardType,
    oc.Balance,
    oc.CreditLimit,
    oc.BillCycle,
    oc.IssueDate,
    CASE
        WHEN oc.CreditLimit IS NULL
             OR oc.CreditLimit = 0
        THEN NULL
        ELSE ROUND(
            (oc.Balance / oc.CreditLimit) * 100, 2
        )
    END,
    oc.load_dt,
    oc.load_ts
FROM ods_creditcard oc
LEFT JOIN dim_customers dcu
    ON oc.CustomerID = dcu.CustomerID
WHERE oc.load_dt = (
    SELECT MAX(load_dt)
    FROM ods_creditcard
);