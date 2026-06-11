1. Top 5 Funds by Investment
SELECT scheme_code, SUM(amount) AS total_investment
FROM fact_transactions
GROUP BY scheme_code
ORDER BY total_investment DESC
LIMIT 5;

2. Monthly Average NAV
SELECT strftime('%Y-%m', date) AS month, AVG(nav) AS avg_nav
FROM fact_nav
GROUP BY month;

3. -- Transactions by State
SELECT state,
COUNT(*) AS total_transactions,
SUM(amount) AS total_amount
FROM fact_transactions
GROUP BY state
ORDER BY total_amount DESC;

4. Funds with Low Expense Ratio
SELECT scheme_code, expense_ratio
FROM fact_performance
WHERE expense_ratio < 1;

5. Total Investment per Fund
SELECT scheme_code, SUM(amount) AS total
FROM fact_transactions
GROUP BY scheme_code;

6. Max NAV per Fund
SELECT scheme_code, MAX(nav) AS max_nav
FROM fact_nav
GROUP BY scheme_code;

7. Year-wise Transactions
SELECT strftime('%Y', date) AS year, SUM(amount) AS total
FROM fact_transactions
GROUP BY year;

8. Count of KYC Status
SELECT kyc_status, COUNT(*) 
FROM fact_transactions
GROUP BY kyc_status;

9. Average Returns
SELECT AVG(return_1yr), AVG(return_3yr), AVG(return_5yr)
FROM fact_performance;

10. Total Transactions Count
SELECT COUNT(*) FROM fact_transactions;