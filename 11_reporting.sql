
USE jsubthvs_inceptezlearn;

-- =====================================================
-- REPORT 1: HIGH VALUE LOAN ANALYSIS
-- Purpose: Analyze high-value loans by risk category
-- =====================================================

SELECT
    LoanCategory,
    RiskIndicator,
    COUNT(*) AS Total_Loans,
    SUM(Amount) AS Total_Loan_Amount,
    AVG(Amount) AS Average_Loan_Amount,
    AVG(InterestRate) AS Average_Interest_Rate
FROM loans_mart_fact_high_value_loans
GROUP BY LoanCategory, RiskIndicator
ORDER BY Total_Loan_Amount DESC;


-- =====================================================
-- REPORT 2: BRANCH PERFORMANCE ANALYSIS
-- Purpose: Compare customers, accounts and balances
-- =====================================================

SELECT
    BranchID,
    BranchName,
    Total_Customers,
    Total_Accounts,
    Total_Balance,
    Total_Transactions
FROM trans_mart_agg_branch_trans_summary
ORDER BY Total_Balance DESC;


-- =====================================================
-- REPORT 3: TRANSACTION ANALYSIS
-- Purpose: Compare flagged and normal transactions
-- =====================================================

SELECT
    transaction_flag,
    COUNT(*) AS Total_Transactions,
    SUM(Amount) AS Total_Transaction_Amount,
    AVG(Amount) AS Average_Transaction_Amount,
    SUM(TransactionFee) AS Total_Transaction_Fees
FROM trans_mart_fact_transactions
GROUP BY transaction_flag
ORDER BY Total_Transactions DESC;


-- =====================================================
-- REPORT 4: PAYMENT ANALYSIS
-- Purpose: Analyze payments by type and currency
-- =====================================================

SELECT
    PaymentType,
    Currency,
    COUNT(*) AS Total_Payments,
    SUM(Amount) AS Total_Payment_Amount,
    SUM(AmountInBaseCurrency) AS Total_Base_Currency_Amount,
    SUM(Fee) AS Total_Payment_Fees
FROM payment_mart_fact_payments
GROUP BY PaymentType, Currency
ORDER BY Total_Base_Currency_Amount DESC;


-- =====================================================
-- REPORT 5: CREDIT CARD UTILIZATION ANALYSIS
-- Purpose: Analyze credit card usage and utilization
-- =====================================================

SELECT
    CASE
        WHEN utilization_percent IS NULL
            THEN 'NOT AVAILABLE'
        WHEN utilization_percent < 30
            THEN 'LOW UTILIZATION'
        WHEN utilization_percent < 70
            THEN 'MODERATE UTILIZATION'
        WHEN utilization_percent <= 100
            THEN 'HIGH UTILIZATION'
        ELSE 'OVER LIMIT'
    END AS Utilization_Category,

    COUNT(*) AS Total_Cards,
    AVG(utilization_percent) AS Average_Utilization,
    SUM(balance) AS Total_Balance,
    SUM(creditlimit) AS Total_Credit_Limit

FROM cc_mart_fact_creditcard
GROUP BY Utilization_Category
ORDER BY Total_Cards DESC;
