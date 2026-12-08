-- Exploration: Check AccountType values and lengths

SELECT DISTINCT
    LENGTH(AccountType) AS account_type_length,
    AccountType
FROM stg_accounts;

-- CTAS: Rejection Strategy
-- Create a rejection table for records with missing AccountID

CREATE TABLE stg_accounts_reject AS
SELECT *
FROM stg_accounts
WHERE AccountID IS NULL;
SELECT * FROM stg_accounts_reject;

-- Verify rejected record count

SELECT COUNT(*) AS rejected_records
FROM stg_accounts_reject;