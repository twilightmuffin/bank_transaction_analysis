========================================
Bank Customer Transaction Analysis
Data Quality Checks
========================================

-- Checks the number of transaction records
SELECT COUNT(*)
FROM public.bank_transactions_raw;


----------------------------------------
-- Transaction ID
----------------------------------------

-- For Transaction ID
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE transactionid IS NULL;

-- Checks the number of unique transaction IDs
SELECT COUNT(DISTINCT transactionid)
FROM public.bank_transactions_raw;

-----------------------------------------
-- Customer ID
-----------------------------------------

-- Checks for missing customer IDs
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE customerid IS NULL;

-- Checks the number of unique customers
SELECT COUNT(DISTINCT customerid)
FROM public.bank_transactions_raw;

------------------------------------------
-- Customerdob
------------------------------------------

-- Check for missing dates of birth
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE customerdob IS NULL;

-- Identify DOB values that contain a four-digit year
SELECT DISTINCT customerdob
FROM public.bank_transactions_raw
WHERE LENGTH(SPLIT_PART(customerdob, '/', 3)) = 4;

-- Count records containing a four-digit birth year
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE LENGTH(SPLIT_PART(customerdob, '/', 3)) = 4;

-- Count records using 1/1/1800 as the DOB
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE customerdob = '1/1/1800';

------------------------------------------
-- Customer Gender
------------------------------------------

-- Check for missing gender values
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE custgender IS NULL;

-- Identify all unique gender values
SELECT DISTINCT custgender
FROM public.bank_transactions_raw;

-- Count records containing the unexpected value 'T'
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE custgender = 'T';

-- Gives the record containing the unexpected value 'T'
SELECT *
FROM public.bank_transactions_raw
WHERE custgender = 'T';

------------------------------------------
-- Customer Location
------------------------------------------

-- Check for missing location values
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE custlocation IS NULL;

-- Check for blank or whitespace-only 
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE TRIM(custlocation) = '';

------------------------------------------
-- Customer Account Balance
------------------------------------------

-- Check for missing account balance values
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE custaccountbalance IS NULL;

-- Identify the minimum and maximum account balances
SELECT
    MIN(custaccountbalance) AS minimum_balance,
    MAX(custaccountbalance) AS maximum_balance
FROM public.bank_transactions_raw;

-- Gives the 10 highest account balances
SELECT customerid, custaccountbalance
FROM public.bank_transactions_raw
ORDER BY custaccountbalance DESC NULLS LAST
LIMIT 10;

-- Count records containing the maximum account balance
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE custaccountbalance = 115035495.1;

-- Gives the next 10 highest unique balances below the maximum
SELECT DISTINCT custaccountbalance
FROM public.bank_transactions_raw
WHERE custaccountbalance < 115035495.1
ORDER BY custaccountbalance DESC
LIMIT 10;

------------------------------------------
-- Transaction Amounts
------------------------------------------

-- Check for missing transaction amounts
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE transactionamount IS NULL;

-- Identify the minimum and maximum transaction amounts
SELECT
    MIN(transactionamount) AS minimum_transaction,
    MAX(transactionamount) AS maximum_transaction
FROM public.bank_transactions_raw;

-- Count transactions with an amount of zero
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE transactionamount = 0;

-- Examines a sample of zero-amount transactions
SELECT *
FROM public.bank_transactions_raw
WHERE transactionamount = 0
LIMIT 10;

-- Gives the 10 highest transaction amounts
SELECT transactionid, customerid, transactionamount
FROM public.bank_transactions_raw
ORDER BY transactionamount DESC
LIMIT 10;

------------------------------------------
-- Transaction Dates
------------------------------------------

-- Check for missing transaction dates
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE transactiondate IS NULL;

-- Count the number of unique transaction dates
SELECT COUNT(DISTINCT transactiondate)
FROM public.bank_transactions_raw;

-- Gives all unique transaction date values
SELECT DISTINCT transactiondate
FROM public.bank_transactions_raw
ORDER BY transactiondate;

------------------------------------------
-- Transaction Time
------------------------------------------

-- Check for missing transaction times
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE transactiontime IS NULL;

-- Identify the minimum and maximum transaction time values
SELECT
    MIN(transactiontime::INTEGER) AS minimum_time,
    MAX(transactiontime::INTEGER) AS maximum_time
FROM public.bank_transactions_raw;

-- Extract hour, minute, and second components from HHMMSS values
SELECT
    transactiontime,
    (transactiontime::INTEGER / 10000) AS hour,
    (transactiontime::INTEGER / 100 % 100) AS minute,
    (transactiontime::INTEGER % 100) AS second
FROM public.bank_transactions_raw
LIMIT 10;

-- Check for invalid hour, minute, or second values
SELECT COUNT(*)
FROM public.bank_transactions_raw
WHERE
    (transactiontime::INTEGER / 10000) > 23
    OR (transactiontime::INTEGER / 100 % 100) > 59
    OR (transactiontime::INTEGER % 100) > 59;
