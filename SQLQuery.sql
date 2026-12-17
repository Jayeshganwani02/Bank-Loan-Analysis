SELECT * 
FROM bank_loan_data

---------------------------SUMMARY---------------------------------


--KPIs
-- Total loan application
SELECT 
COUNT(id) AS Total_Loan_Applications 
FROM bank_loan_data

-- MTD loan application
SELECT 
COUNT(id) AS MTD_Total_Application 
from bank_loan_data 
WHERE MONTH(issue_date) = 12 

-- PMTD loan application
SELECT 
COUNT(id) AS PMTD_Total_Application 
from bank_loan_data 
WHERE MONTH(issue_date) = 11 

---------------------------------------------------------------------

-- Total Funded Amount
SELECT 
SUM(loan_amount) as Total_Funded_Amount
from bank_loan_data 

-- MTD Total Funded Amount
SELECT 
SUM(loan_amount) as MTD_Total_Funded_Amount
from bank_loan_data 
WHERE MONTH(issue_date) = 12 

-- PMTD Total Funded Amount
SELECT 
SUM(loan_amount) as PMTD_Total_Funded_Amount
from bank_loan_data 
WHERE MONTH(issue_date) = 11

---------------------------------------------------------------------
-- Total Amount Recived
SELECT 
SUM(total_payment) as Total_Amount_Recived
from bank_loan_data 

-- MTD Total Amount Recived
SELECT 
SUM(total_payment) as MTD_Total_Amount_Recived
from bank_loan_data 
WHERE MONTH(issue_date) = 12

-- PMTD Total Amount Recived
SELECT 
SUM(total_payment) as PMTD_Total_Amount_Recived
from bank_loan_data 
WHERE MONTH(issue_date) = 11

---------------------------------------------------------------------

-- Average Intrest Rate
SELECT 
ROUND(AVG(int_rate)*100,2) as Avg_Intrest_Rate
from bank_loan_data 

-- MTD Average Intrest Rate
SELECT 
ROUND(AVG(int_rate)*100,2) as MTD_Avg_Intrest_Rate
from bank_loan_data 
WHERE MONTH(issue_date) = 12

-- PMTD Average Intrest Rate
SELECT 
ROUND(AVG(int_rate)*100,2) as PMTD_Avg_Intrest_Rate
from bank_loan_data 
WHERE MONTH(issue_date) = 11

---------------------------------------------------------------------

-- AVG DTI
SELECT 
ROUND(AVG(dti)*100,2) as Avg_DTI
from bank_loan_data 

 -- MTD AVG DTI
SELECT 
ROUND(AVG(dti)*100,2) as MTD_Avg_DTI
from bank_loan_data 
WHERE MONTH(issue_date) = 12

-- PMTD AVG DTI
SELECT 
ROUND(AVG(dti)*100,2) as PMTD_Avg_DTI
from bank_loan_data 
WHERE MONTH(issue_date) = 11

---------------------------------------------------------------------
---------------------------------------------------------------------

SELECT * 
FROM bank_loan_data

--GOOD LOAN ISSUED

--Good Loan Percentage
SELECT 
(COUNT( CASE WHEN loan_status = 'Fully Paid' OR loan_status = 'Current' THEN id
         END)*100.0)/ 
         COUNT(id) AS Good_Loan_percentage
FROM bank_loan_data

--Good Loan Application
SELECT 
COUNT(id) AS Good_Loan_Application
FROM bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

--Good Loan Funded Amount
SELECT 
SUM(loan_amount) AS Good_Loan_Funded_Amount
FROM bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

--Good Loan Revived Amount
SELECT 
SUM(total_payment) AS Good_Loan_Recived_Amount
FROM bank_loan_data
WHERE loan_status = 'Fully Paid' OR loan_status = 'Current'

---------------------------------------------------------------------

--BAD LOAN ISSUED
--Bad Loan Percentage
SELECT 
(COUNT( CASE WHEN loan_status = 'Charged off' THEN id
         END)*100.0)/ 
         COUNT(id) AS Bad_Loan_percentage
FROM bank_loan_data

--Bad Loan Application
SELECT 
COUNT(id) AS Bad_Loan_Application
FROM bank_loan_data
WHERE loan_status = 'Charged off'

--Bad Loan Funded Amount
SELECT 
SUM(loan_amount) AS Bad_Loan_Funded_Amount
FROM bank_loan_data
WHERE loan_status = 'Charged off'

--Bad Loan Revived Amount
SELECT 
SUM(total_payment) AS Bad_Loan_Recived_Amount
FROM bank_loan_data
WHERE loan_status = 'Charged off'

---------------------------------------------------------------------
---------------------------------------------------------------------

--LOAN STATUS

SELECT
loan_status,
COUNT(id) AS LoanCount,
SUM(total_payment) AS Total_Amount_Received,
SUM(loan_amount) AS Total_Funded_Amount,
AVG(int_rate * 100) AS Interest_Rate,
AVG(dti * 100) AS DTI
FROM bank_loan_data
GROUP BY loan_status

--MTD Funded and Recived Amount
SELECT
loan_status,
SUM(total_payment) AS MTDTotal_Amount_Received,
SUM(loan_amount) AS MTDTotal_Funded_Amount
FROM bank_loan_data
WHERE MONTH(issue_date) = 12
GROUP BY loan_status


-------------------------------OVERVIEW------------------------------

--MONTH
SELECT 
MONTH(issue_date) AS Month_Number,
DATENAME(MONTH,issue_date) AS month_Name,
COUNT(id) AS Total_Loan_Application,
SUM(loan_amount) AS Total_Funded_Amount,
SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY MONTH(issue_date) , DATENAME(MONTH,issue_date)
ORDER BY MONTH(issue_date)

--STATE
SELECT 
address_state AS State, 
COUNT(id) AS Total_Loan_Applications,
SUM(loan_amount) AS Total_Funded_Amount,
SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY address_state


--TERM
SELECT 
term AS Term, 
COUNT(id) AS Total_Loan_Applications,
SUM(loan_amount) AS Total_Funded_Amount,
SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY term
ORDER BY term


--EMPLOYEE LENGTH
SELECT 
emp_length AS Employee_Length, 
COUNT(id) AS Total_Loan_Applications,
SUM(loan_amount) AS Total_Funded_Amount,
SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY emp_length
ORDER BY emp_length


--PURPOSE
SELECT 
purpose AS PURPOSE, 
COUNT(id) AS Total_Loan_Applications,
SUM(loan_amount) AS Total_Funded_Amount,
SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY purpose
ORDER BY purpose


--HOME OWNERSHIP
SELECT 
home_ownership AS Home_Ownership, 
COUNT(id) AS Total_Loan_Applications,
SUM(loan_amount) AS Total_Funded_Amount,
SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
GROUP BY home_ownership
ORDER BY home_ownership

-- For Grade
SELECT 
purpose AS PURPOSE, 
COUNT(id) AS Total_Loan_Applications,
SUM(loan_amount) AS Total_Funded_Amount,
SUM(total_payment) AS Total_Amount_Received
FROM bank_loan_data
WHERE grade = 'A'
GROUP BY purpose
ORDER BY purpose

