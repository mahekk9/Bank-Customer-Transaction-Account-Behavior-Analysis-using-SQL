--Data loaded correctly
SELECT COUNT(*) AS total_rows
FROM banktransactions;

--Data look
SELECT *
FROM banktransactions
LIMIT 5;

--Total Customers
SELECT COUNT(DISTINCT CustomerID) AS total_customers
FROM banktransactions;

--Total Accounts by Type
SELECT AccountType, COUNT(*) AS total_accounts
FROM banktransactions
GROUP BY AccountType;

--Transaction Type Distribution
SELECT TransactionType, COUNT(*) AS total_transactions
FROM banktransactions
GROUP BY TransactionType
ORDER BY total_transactions DESC;

--Average Transaction Amount
SELECT TransactionType,
       ROUND(AVG(TransactionAmount), 2) AS avg_amount
FROM banktransactions
GROUP BY TransactionType;

--Customers with Low Balance (Risk Group)
SELECT CustomerID, AccountBalance
FROM banktransactions
WHERE AccountBalance < 1000
ORDER BY AccountBalance ASC;

--High-Value Customers
SELECT CustomerID, AccountBalance
FROM banktransactions
ORDER BY AccountBalance DESC
LIMIT 10;

--ANOMALY / FRAUD SIGNAL
SELECT COUNT(*) AS anomaly_cases
FROM banktransactions
WHERE Anomaly = 'Yes';

SELECT TransactionType,
       COUNT(*) AS anomaly_count
FROM banktransactions
WHERE Anomaly = 'Yes'
GROUP BY TransactionType;

--Loan Approval vs Rejection
SELECT LoanStatus, COUNT(*) AS total_loans
FROM banktransactions
GROUP BY LoanStatus;

--Average Loan Amount by Type
SELECT LoanType,
       ROUND(AVG(LoanAmount), 2) AS avg_loan_amount
FROM banktransactions
GROUP BY LoanType;
