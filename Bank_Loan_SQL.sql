create database bank_loan_database;

drop database bank_loan_database;

use bank_loan_database;

CREATE TABLE financial_loan (
  id BIGINT UNSIGNED NOT NULL,
  address_state VARCHAR(5),
  application_type VARCHAR(20),
  emp_length VARCHAR(20),
  emp_title VARCHAR(255),
  grade CHAR(2),
  home_ownership VARCHAR(20),
  issue_date DATE,
  last_credit_pull_date DATE,
  last_payment_date DATE,
  loan_status VARCHAR(30),
  next_payment_date DATE,
  member_id BIGINT UNSIGNED,
  purpose VARCHAR(50),
  sub_grade VARCHAR(3),
  term VARCHAR(20),
  verification_status VARCHAR(30),
  annual_income DECIMAL(15,2),
  dti DECIMAL(10,4),
  installment DECIMAL(12,2),
  int_rate DECIMAL(8,4),
  loan_amount DECIMAL(15,2),
  total_acc INT,
  total_payment DECIMAL(15,2),
  PRIMARY KEY (id)
);

load data local infile '/Users/vishalchaudhary/Documents/Projects/Bank/Bank Loan Project/financial_loan.csv'
into table financial_loan
fields terminated by  ','
optionally enclosed by  '"'
lines terminated by  '\n'
ignore 1 lines;



-- -- -- BANK LOAN REPORT | SUMMARY -- -- -- 
select count(*) from financial_loan;
select * from financial_loan;


-- Total Number of Applications (Month-to-Date (MTD) and Month-Over-Month (MOM))

SELECT count(id) AS Total_Loan_Applications FROM financial_loan;

	-- MTD 
SELECT COUNT(id) AS MTD_Total_Applications 
FROM financial_loan 
WHERE YEAR(issue_date) = (SELECT YEAR(MAX(issue_date)) FROM financial_loan)
AND MONTH(issue_date) = (SELECT MONTH(MAX(issue_date)) FROM financial_loan) ;

	-- PMTD
SELECT COUNT(id) AS PMTD_Total_Applications 
FROM financial_loan 
WHERE YEAR(issue_date) = (SELECT YEAR(MAX(issue_date)) FROM financial_loan)
AND MONTH(issue_date) = 
	(SELECT MONTH(DATE_SUB(MAX(issue_date), INTERVAL 1 MONTH)) FROM financial_loan) ;

	-- YOY 
SELECT COUNT(id) AS QUARTERLY_APPLICATIONS, QUARTER(issue_date)
FROM financial_loan 
GROUP BY QUARTER(issue_date)
ORDER BY  QUARTER(issue_date) DESC
;

WITH latest_year AS (
	SELECT YEAR(MAX(issue_date)) AS yr FROM financial_loan
    )
SELECT QUARTER(issue_date) AS quarter_no, YEAR(issue_date) AS year_no,
	COUNT(id) as quartely_applications
FROM financial_loan f
JOIN latest_year ly
ON YEAR(f.issue_date) in (ly.yr, ly.yr -1)
GROUP BY YEAR(issue_date), QUARTER(issue_date)
ORDER BY YEAR(issue_date), QUARTER(issue_date)
;

-- TOTAL FUND AMOUNT (Month-to-Date (MTD) and Month-Over-Month (MOM))

SELECT * FROM FINANCIAL_LOAN;

SELECT SUM(loan_amount) AS total_fund_amount 
FROM financial_loan
;

	-- MTD 
SELECT SUM(loan_amount) AS MTD_total_fund_amount 
FROM financial_loan 
WHERE YEAR(issue_date) = (SELECT YEAR(MAX(issue_date)) FROM financial_loan)
AND MONTH(issue_date) = (SELECT MONTH(MAX(issue_date)) FROM financial_loan);

	-- PMTD
SELECT SUM(loan_amount) AS MTD_total_fund_amount
FROM financial_loan 
WHERE YEAR(issue_date) = (SELECT YEAR(MAX(issue_date)) FROM financial_loan)
AND MONTH(issue_date) = (
	SELECT MONTH(DATE_SUB(MAX(issue_date), INTERVAL 1 MONTH)) FROM financial_loan)
;
	-- YOY 
WITH latest_year AS (
	SELECT YEAR(MAX(issue_date)) AS yr FROM financial_loan
    )
SELECT QUARTER(issue_date) AS quarter_no,
	YEAR(issue_date) AS year_no,
	SUM(loan_amount) AS quartely_amount
FROM financial_loan f
JOIN latest_year ly
ON YEAR(f.issue_date) IN (ly.yr, ly.yr -1)
GROUP BY QUARTER(issue_date), YEAR(issue_date)
ORDER BY QUARTER(issue_date), YEAR(issue_date);
    
    
    
-- TOTAL AMOUNT RECIEVED (MTD, MOM)
SELECT * FROM financial_loan;

SELECT SUM(total_payment) AS total_amount_recieved 
FROM financial_loan
;

	-- MTD 
SELECT SUM(total_payment) AS MTD_total_fund_amount 
FROM financial_loan 
WHERE YEAR(issue_date) = (SELECT YEAR(MAX(issue_date)) FROM financial_loan)
AND MONTH(issue_date) = (SELECT MONTH(MAX(issue_date)) FROM financial_loan);

	-- PMTD
SELECT SUM(total_payment) AS MTD_total_fund_amount
FROM financial_loan 
WHERE YEAR(issue_date) = (SELECT YEAR(MAX(issue_date)) FROM financial_loan)
AND MONTH(issue_date) = (
	SELECT MONTH(DATE_SUB(MAX(issue_date), INTERVAL 1 MONTH)) FROM financial_loan)
;
	-- YOY 
WITH latest_year AS (
	SELECT YEAR(MAX(issue_date)) AS yr FROM financial_loan
    )
SELECT QUARTER(issue_date) AS quarter_no,
	YEAR(issue_date) AS year_no,
	SUM(total_payment) AS quartely_amount
FROM financial_loan f
JOIN latest_year ly
ON YEAR(f.issue_date) IN (ly.yr, ly.yr -1)
GROUP BY QUARTER(issue_date), YEAR(issue_date)
ORDER BY QUARTER(issue_date), YEAR(issue_date);
    


-- AVERAGE INTEREST RATE (MTD AND MOM)

SELECT ROUND(AVG(int_rate * 100), 2) 
FROM financial_loan;
    
  -- MTD
SELECT ROUND(AVG(int_rate * 100), 2) AS average_intrest_rate
FROM financial_loan
WHERE MONTH(issue_date) = (
	SELECT MONTH(MAX(issue_date)) FROM financial_loan
    )
AND YEAR(issue_date) = (
SELECT YEAR(MAX(issue_date)) FROM financial_loan
	);
    
	-- PMTD
SELECT ROUND(AVG(int_rate * 100), 2) AS previous_month_average_intrest_rate
FROM financial_loan
WHERE MONTH(issue_date) = (
	SELECT MONTH(DATE_SUB(MAX(issue_date), INTERVAL 1 MONTH)) FROM financial_loan
    )
AND YEAR(issue_date) = (
SELECT YEAR(MAX(issue_date)) FROM financial_loan
	); 

	-- YOY 
WITH latest_year AS (
	SELECT YEAR(MAX(issue_date)) as yr FROM financial_loan
    )
SELECT ROUND(AVG(int_rate), 2) AS quarterly_int_rate, 
QUARTER(issue_date) AS quarterly_no, 
YEAR(issue_date) as yearly
FROM financial_loan F
JOIN latest_year ly 
ON YEAR(issue_date) IN (ly.yr, ly.yr - 1)
GROUP BY quarterly_no, yearly
ORDER BY quarterly_no, yearly
;

SELECT ROUND(AVG(int_rate), 2) AS quarterly_int, QUARTER(issue_date) AS QUARTER_No FROM financial_loan
GROUP BY QUARTER_NO
ORDER BY QUARTER_NO;


-- Average DTI (MTD & MOM)

SELECT ROUND(AVG(dti * 100), 2) 
FROM financial_loan;
    
  -- MTD
SELECT ROUND(AVG(dti * 100), 2) AS average_intrest_rate
FROM financial_loan
WHERE MONTH(issue_date) = (
	SELECT MONTH(MAX(issue_date)) FROM financial_loan
    )
AND YEAR(issue_date) = (
SELECT YEAR(MAX(issue_date)) FROM financial_loan
	);
    
	-- PMTD
SELECT ROUND(AVG(dti * 100), 2) AS previous_month_average_intrest_rate
FROM financial_loan
WHERE MONTH(issue_date) = (
	SELECT MONTH(DATE_SUB(MAX(issue_date), INTERVAL 1 MONTH)) FROM financial_loan
    )
AND YEAR(issue_date) = (
SELECT YEAR(MAX(issue_date)) FROM financial_loan
	); 

	-- YOY 
WITH latest_year AS (
	SELECT YEAR(MAX(issue_date)) as yr FROM financial_loan
    )
SELECT ROUND(AVG(int_rate), 2) AS quarterly_int_rate, 
QUARTER(issue_date) AS quarterly_no, 
YEAR(dti) as yearly
FROM financial_loan F
JOIN latest_year ly 
ON YEAR(issue_date) IN (ly.yr, ly.yr - 1)
GROUP BY quarterly_no, yearly
ORDER BY quarterly_no, yearly
;

SELECT ROUND(AVG(dti * 100), 2) AS quarterly_int, QUARTER(issue_date) AS QUARTER_No FROM financial_loan
GROUP BY QUARTER_NO
ORDER BY QUARTER_NO;


-- -- GOOD LOANS VS BAD LOANS KPIs

	-- Good Loan Applications Percentage

SELECT * FROM financial_loan;

WITH Good_loan AS (
	SELECT COUNT(id) AS good_loans FROM financial_loan 
    WHERE loan_status IN ('Fully Paid','Current')
    )
SELECT (good_loans / total_loans) * 100 AS good_loan_percentage 
FROM Good_loan,
(SELECT COUNT(id) AS total_loans FROM financial_loan) AS t
;

	-- Good Loan Applications
SELECT COUNT(id) AS good_loan_applications FROM financial_loan
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';

	-- Good Loan Funded Amount
SELECT SUM(loan_amount) AS good_loan_fund FROM financial_loan
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';

	-- Total Recieved Amount
SELECT SUM(total_payment) AS total_payment FROM financial_loan
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current';


-- Bad Loan Applications

 -- Bad Loan Applications Percentage 

WITH bad_loans AS (
	SELECT COUNT(id) AS bad_loan_applications FROM financial_loan
    WHERE loan_status IN ('Charged Off')
)
SELECT (bad_loan_applications / total_bad_loans) * 100 AS bad_loans_percentage
FROM bad_loans, (
	SELECT COUNT(id) AS total_bad_loans FROM financial_loan 
    ) AS x;

	-- Bad Loan Applications
SELECT COUNT(id) AS bad_loans FROM financial_loan
WHERE loan_status = 'Charged Off' ;

	-- Good Loan Funded Amount
SELECT SUM(loan_amount) AS bad_loan_fund FROM financial_loan
WHERE loan_status = 'Charged Off';

	-- Total Recieved Amount
SELECT SUM(total_payment) AS total_bad_payment FROM financial_loan
WHERE loan_status = 'Charged Off';

-- LOAN STATUS 
SELECT 
	loan_status,
	COUNT(id) as Loan_Count,
	SUM(loan_amount) AS Total_Fund_Amount,
	SUM(total_payment) AS Total_Amount_Recieved,
	AVG(int_rate * 100) AS Interest_Rate,
	AVG(dti * 100) AS debt_to_income_ratio
FROM financial_loan
GROUP BY loan_status;

SELECT 
	loan_status, 
    SUM(total_payment) AS MTD_Total_Amount_Received,
    SUM(loan_amount) AS MTD_Total_Fund_Amount
FROM financial_loan
WHERE MONTH(issue_date) = 12
GROUP BY loan_status;


-- -- -- BANK LOAN REPORT | OVERVIEW -- -- -- 

 -- MONTH WISE
SELECT 
	MONTH(issue_date) AS Monthly_Number, 
	DATE_FORMAT(issue_date, '%M') AS Month_name, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
GROUP BY MONTH(issue_date), DATE_FORMAT(issue_date, '%M')
ORDER BY MONTH(issue_date);

	-- STATE WISE
SELECT 
	address_state AS State, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
GROUP BY address_state
ORDER BY address_state;

-- TERM WISE
SELECT 
	term AS term, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
GROUP BY term
ORDER BY term;

-- EMPLOYEE LENGTH

SELECT 
	emp_length AS Employee_Length, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
GROUP BY emp_length
ORDER BY emp_length;


-- PURPOSE 
SELECT 
	purpose AS PURPOSE, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
GROUP BY purpose
ORDER BY purpose;


-- HOME OWNERSHIP
SELECT 
	home_ownership AS Home_Ownership, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
GROUP BY home_ownership
ORDER BY home_ownership;

SELECT 
	purpose AS PURPOSE, 
	COUNT(id) AS Total_Loan_Applications,
	SUM(loan_amount) AS Total_Funded_Amount,
	SUM(total_payment) AS Total_Amount_Received
FROM financial_loan
WHERE grade = 'A'
GROUP BY purpose
ORDER BY purpose;



