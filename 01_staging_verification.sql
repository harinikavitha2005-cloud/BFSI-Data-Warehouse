SELECT 'stg_accounts' AS table_name, COUNT(*) AS total_rows FROM stg_accounts
UNION ALL
SELECT 'stg_branches', COUNT(*) FROM stg_branches
UNION ALL
SELECT 'stg_creditcard', COUNT(*) FROM stg_creditcard
UNION ALL
SELECT 'stg_cust_profile', COUNT(*) FROM stg_cust_profile
UNION ALL
SELECT 'stg_employees', COUNT(*) FROM stg_employees
UNION ALL
SELECT 'stg_loans', COUNT(*) FROM stg_loans
UNION ALL
SELECT 'stg_payments', COUNT(*) FROM stg_payments
UNION ALL
SELECT 'stg_transactions', COUNT(*) FROM stg_transactions;