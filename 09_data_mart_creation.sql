
USE jsubthvs_inceptezlearn;

-- 1. High Value Loans Mart
CREATE TABLE loans_mart_fact_high_value_loans (
    LoanID BIGINT,
    CustomerID INT,
    BranchID INT,
    Amount DECIMAL(18,2),
    InterestRate DECIMAL(10,2),
    StartDate DATE,
    EndDate DATE,
    PaymentFrequency VARCHAR(50),
    Status VARCHAR(50),
    OutstandingBalance DECIMAL(18,2),
    LoanDurationMonths INT,
    RiskIndicator VARCHAR(20),
    HighValueFlag CHAR(1),
    LoanCategory VARCHAR(30),
    load_dt DATE,
    load_ts TIMESTAMP
);

-- 2. Transaction Fact Mart
CREATE TABLE trans_mart_fact_transactions (
    AccountID VARCHAR(50),
    Amount DECIMAL(18,2),
    Currency VARCHAR(10),
    Description TEXT,
    EventTs TIMESTAMP,
    Status VARCHAR(50),
    Suspicious BOOLEAN,
    TransactionDate DATE,
    TransactionFee DECIMAL(18,2),
    TransactionID VARCHAR(50),
    TransactionType VARCHAR(50),
    load_dt DATE,
    load_ts TIMESTAMP,
    transaction_flag VARCHAR(10)
);

-- 3. Branch Transaction Summary Mart
CREATE TABLE trans_mart_agg_branch_trans_summary (
    BranchID INT NOT NULL,
    BranchName VARCHAR(100),
    Total_Customers INT DEFAULT 0,
    Total_Accounts INT DEFAULT 0,
    Total_Balance DECIMAL(18,2) DEFAULT 0.00,
    Total_Transactions DECIMAL(18,2) DEFAULT 0.00,
    load_dt DATE,
    load_ts TIMESTAMP
);

-- 4. Payment Fact Mart
CREATE TABLE payment_mart_fact_payments (
    Amount DECIMAL(18,2),
    AuditTrial TEXT,
    ClearingSystem VARCHAR(50),
    Currency VARCHAR(10),
    CustomerSegment VARCHAR(50),
    Description TEXT,
    ExchangeRate DECIMAL(10,4),
    Fee DECIMAL(18,2),
    FromAccountID VARCHAR(50),
    MerchantName VARCHAR(100),
    PaymentDate DATE,
    PaymentID VARCHAR(50),
    PaymentType VARCHAR(50),
    ToAccountID VARCHAR(50),
    load_dt DATE,
    load_ts TIMESTAMP,
    AmountInBaseCurrency DECIMAL(18,2)
);

-- 5. Credit Card Fact Mart
CREATE TABLE cc_mart_fact_creditcard (
    fact_creditcard_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    customerid INT,
    loanid BIGINT,
    employeeid INT,
    firstname VARCHAR(100),
    phonenumber VARCHAR(20),
    cardid BIGINT,
    cardtype VARCHAR(50),
    balance DECIMAL(15,2),
    creditlimit DECIMAL(15,2),
    billcycle VARCHAR(20),
    issuedate DATE,
    utilization_percent DECIMAL(5,2),
    load_dt DATE,
    load_ts TIMESTAMP
);

SHOW TABLES LIKE '%_mart_%';
