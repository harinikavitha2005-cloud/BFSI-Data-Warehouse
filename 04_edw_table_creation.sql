
-- EDW TABLE CREATION
-- Database: jsubthvs_inceptezlearn

-- 1. Customer Dimension (SCD Type 1)
CREATE TABLE IF NOT EXISTS dim_customers (
    CustomerID VARCHAR(50),
    FirstName VARCHAR(100),
    LastName VARCHAR(100),
    Email VARCHAR(100),
    PhoneNumber VARCHAR(20),
    Address TEXT,
    DateOfBirth DATE,
    BranchID VARCHAR(50),
    load_dt DATE,
    load_ts TIMESTAMP,
    effective_date DATE
);

-- 2. Branch Dimension (SCD Type 2)
CREATE TABLE IF NOT EXISTS dim_branches (
    Address TEXT,
    BranchID VARCHAR(50),
    BranchName VARCHAR(100),
    City VARCHAR(100),
    State VARCHAR(100),
    Zipcode VARCHAR(20),
    load_dt DATE,
    load_ts TIMESTAMP,
    start_date DATE,
    end_date DATE,
    is_current TINYINT
);

-- 3. Employee Dimension
CREATE TABLE IF NOT EXISTS dim_employees (
    BranchID VARCHAR(50),
    EmployeeID VARCHAR(50),
    FirstName VARCHAR(100),
    Hiredate DATE,
    LastName VARCHAR(100),
    ManagerID VARCHAR(50),
    Position VARCHAR(100),
    load_dt DATE,
    load_ts TIMESTAMP
);

-- 4. Loan Dimension
CREATE TABLE IF NOT EXISTS dim_loans (
    Amount DECIMAL(18,2),
    Collateral VARCHAR(100),
    CustomerID VARCHAR(50),
    EndDate DATE,
    InterestRate DECIMAL(5,2),
    LoanID VARCHAR(50),
    LoanType VARCHAR(50),
    PaymentFrequency VARCHAR(20),
    StartDate DATE,
    Status VARCHAR(20),
    load_dt DATE,
    load_ts TIMESTAMP
);

-- 5. Loan Fact Table
CREATE TABLE IF NOT EXISTS fact_loans (
    LoanID BIGINT NOT NULL,
    CustomerID INT NOT NULL,
    BranchID INT NOT NULL,
    Amount DECIMAL(18,2) NOT NULL,
    InterestRate DECIMAL(5,2) NOT NULL,
    StartDate DATE NOT NULL,
    EndDate DATE NOT NULL,
    PaymentFrequency VARCHAR(20),
    Status VARCHAR(20),
    OutstandingBalance DECIMAL(18,2),
    LoanDurationMonths INT,
    RiskIndicator VARCHAR(10),
    HighValueFlag CHAR(1),
    load_dt DATE NOT NULL,
    load_ts TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 6. Loan Summary Fact Table
CREATE TABLE IF NOT EXISTS fact_loan_summary (
    BranchID INT,
    RiskIndicator VARCHAR(20),
    LoanCount INT,
    TotalLoanAmount DECIMAL(18,2),
    AverageLoanAmount DECIMAL(18,2),
    MaximumLoanAmount DECIMAL(18,2),
    MinimumLoanAmount DECIMAL(18,2),
    HighValueLoanCount INT,
    HighValueLoanAmount DECIMAL(18,2),
    ActiveLoanCount INT,
    ClosedLoanCount INT,
    AverageInterestRate DECIMAL(10,2),
    AverageLoanDurationMonths DECIMAL(10,2),
    load_dt DATE,
    load_ts TIMESTAMP
);

SHOW TABLES LIKE 'dim_%';
SHOW TABLES LIKE 'fact_%';
