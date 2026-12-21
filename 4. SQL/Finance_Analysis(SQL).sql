Create database finance_analytics;
use finance_analytics;

CREATE TABLE Financial_Transactions (
    transaction_id VARCHAR(50),
    transaction_date DATE,
    amount DECIMAL(15,2),
    account_type VARCHAR(50),
    category VARCHAR(100),
    business_unit VARCHAR(100),
    region VARCHAR(50),
    customer_id VARCHAR(50),
    vendor_id VARCHAR(50),
    description TEXT
);

CREATE TABLE Customers (
    customer_id VARCHAR(50),
    customer_name VARCHAR(150),
    segment VARCHAR(50),
    join_date DATE,
    region VARCHAR(50),
    status VARCHAR(30)
);

CREATE TABLE vendors (
    vendor_id VARCHAR(50),
    vendor_name VARCHAR(150),
    category VARCHAR(100),
    region VARCHAR(50),
    active CHAR(1)
);

CREATE TABLE budget (
    year INT,
    month INT,
    business_unit VARCHAR(100),
    budgeted_revenue DECIMAL(15,2),
    budgeted_expense DECIMAL(15,2)
);

CREATE TABLE headcount (
    employee_id VARCHAR(50),
    employee_name VARCHAR(150),
    business_unit VARCHAR(100),
    join_date DATE,
    status VARCHAR(30),
    region VARCHAR(50),
    cost_to_company DECIMAL(15,2)
);
    
select count(*) from financial_transactions;
select count(*) from budget;
select count(*) from customers;
select count(*) from headcount;
select count(*) from vendors;


-- Missing Values:- 

SELECT
    COUNT(*) AS total_records,
    SUM(transaction_id IS NULL) AS missing_transaction_id,
    SUM(transaction_date IS NULL) AS missing_date,
    SUM(amount IS NULL) AS missing_amount,
    SUM(account_type IS NULL) AS missing_account_type,
    SUM(category IS NULL) AS missing_category,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(vendor_id IS NULL) AS missing_vendor_id
FROM financial_transactions;

SELECT
    SUM(customer_id IS NULL OR TRIM(customer_id) = '') AS customer_id_missing,
    SUM(customer_name IS NULL OR TRIM(customer_name) = '') AS customer_name_missing,
    SUM(segment IS NULL OR TRIM(segment) = '') AS segment_missing,
    SUM(join_date IS NULL) AS join_date_missing,
    SUM(region IS NULL OR TRIM(region) = '') AS region_missing,
    SUM(status IS NULL OR TRIM(status) = '') AS status_missing
FROM customers;

SELECT
    SUM(vendor_id IS NULL OR TRIM(vendor_id) = '') AS vendor_id_missing,
    SUM(vendor_name IS NULL OR TRIM(vendor_name) = '') AS vendor_name_missing,
    SUM(category IS NULL OR TRIM(category) = '') AS category_missing,
    SUM(region IS NULL OR TRIM(region) = '') AS region_missing,
    SUM(active IS NULL OR TRIM(active) = '') AS active_missing
FROM vendors;

SELECT
    SUM(year IS NULL) AS year_missing,
    SUM(month IS NULL) AS month_missing,
    SUM(business_unit IS NULL OR TRIM(business_unit) = '') AS business_unit_missing,
    SUM(budgeted_revenue IS NULL) AS revenue_missing,
    SUM(budgeted_expense IS NULL) AS expense_missing
FROM budget;

SELECT
    SUM(employee_id IS NULL OR TRIM(employee_id) = '') AS employee_id_missing,
    SUM(employee_name IS NULL OR TRIM(employee_name) = '') AS employee_name_missing,
    SUM(business_unit IS NULL OR TRIM(business_unit) = '') AS business_unit_missing,
    SUM(join_date IS NULL) AS join_date_missing,
    SUM(status IS NULL OR TRIM(status) = '') AS status_missing,
    SUM(region IS NULL OR TRIM(region) = '') AS region_missing,
    SUM(cost_to_company IS NULL) AS cost_to_company_missing
FROM headcount;


-- Duplicate Records:-

SELECT
    transaction_id,
    COUNT(*) AS duplicate_count
FROM financial_transactions
GROUP BY transaction_id
HAVING COUNT(*) > 1;

SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT
    year,
    month,
    business_unit,
    COUNT(*) AS duplicate_count
FROM budget
GROUP BY year, month, business_unit
HAVING COUNT(*) > 1;

SELECT
    vendor_id,
    COUNT(*) AS total
FROM vendors
GROUP BY vendor_id
HAVING COUNT(*) > 1;

SELECT
    employee_id,
    COUNT(*) AS total
FROM headcount
GROUP BY employee_id
HAVING COUNT(*) > 1;

SET SQL_SAFE_UPDATES = 0;

describe financial_transactions;
describe budget;
describe customers;
describe headcount;
describe vendors;

-- Checking unnecessary spaces:-
 
UPDATE financial_transactions
SET
    account_type = TRIM(account_type),
    category = TRIM(category),
    business_unit = TRIM(business_unit),
    region = TRIM(region);
    

SELECT COUNT(*) AS records_with_extra_spaces
FROM financial_transactions
WHERE account_type <> TRIM(account_type)
   OR category <> TRIM(category)
   OR business_unit <> TRIM(business_unit)
   OR region <> TRIM(region);
   

UPDATE customers
SET
    customer_id = TRIM(customer_id),
    customer_name = TRIM(customer_name),
    segment = TRIM(segment),
    region = TRIM(region),
    status = TRIM(status);
    
SELECT COUNT(*) AS extra_spaces
FROM customers
WHERE customer_id <> TRIM(customer_id)
   OR customer_name <> TRIM(customer_name)
   OR segment <> TRIM(segment)
   OR region <> TRIM(region)
   OR status <> TRIM(status);

UPDATE vendors
SET
    vendor_id = TRIM(vendor_id),
    vendor_name = TRIM(vendor_name),
    category = TRIM(category),
    region = TRIM(region),
    active = TRIM(active);

SELECT COUNT(*) AS extra_spaces
FROM vendors
WHERE vendor_id <> TRIM(vendor_id)
   OR vendor_name <> TRIM(vendor_name)
   OR category <> TRIM(category)
   OR region <> TRIM(region)
   OR active <> TRIM(active);


UPDATE budget
SET
    business_unit = TRIM(business_unit);
    
SELECT COUNT(*) AS extra_spaces
FROM budget
WHERE business_unit <> TRIM(business_unit);
    

UPDATE headcount
SET
    employee_id = TRIM(employee_id),
    employee_name = TRIM(employee_name),
    business_unit = TRIM(business_unit),
    status = TRIM(status),
    region = TRIM(region);
    
SELECT COUNT(*) AS extra_spaces
FROM headcount
WHERE employee_id <> TRIM(employee_id)
   OR employee_name <> TRIM(employee_name)
   OR business_unit <> TRIM(business_unit)
   OR status <> TRIM(status)
   OR region <> TRIM(region);
 
 
--  Handle invalid values
 
SET SQL_SAFE_UPDATES = 1;

SELECT *
FROM financial_transactions
WHERE
    amount IS NULL
    OR transaction_date IS NULL
    OR account_type NOT IN
    ('Asset', 'Equity', 'Expense',
     'Liability', 'Revenue');
     

SELECT *
FROM financial_transactions
WHERE transaction_date IS NULL
   OR transaction_date > CURDATE();
   
SELECT DISTINCT account_type
FROM financial_transactions
ORDER BY account_type;

SELECT DISTINCT category
FROM financial_transactions
ORDER BY category; 

SELECT DISTINCT business_unit
FROM financial_transactions
ORDER BY business_unit;

SELECT *
FROM customers
WHERE join_date IS NULL
   OR join_date > CURDATE();
   
SELECT DISTINCT segment
FROM customers
ORDER BY segment;

SELECT DISTINCT status
FROM customers
ORDER BY status;

SELECT DISTINCT category
FROM vendors
ORDER BY category;

SELECT DISTINCT active
FROM vendors
ORDER BY active;

SELECT DISTINCT region
FROM vendors
ORDER BY region;

SELECT *
FROM budget
WHERE month NOT BETWEEN 1 AND 12;

SELECT *
FROM budget
WHERE year <= 0;

SELECT DISTINCT business_unit
FROM budget
ORDER BY business_unit;

SELECT *
FROM headcount
WHERE join_date IS NULL
   OR join_date > CURDATE();
   
SELECT DISTINCT status
FROM headcount
ORDER BY status;

SELECT DISTINCT business_unit
FROM headcount
ORDER BY business_unit;

SELECT DISTINCT region
FROM headcount
ORDER BY region;


-- Identifying outliers
SELECT
    MIN(amount) AS minimum_amount,
    MAX(amount) AS maximum_amount,
    AVG(amount) AS average_amount
FROM financial_transactions;

SELECT
    MIN(budgeted_revenue) AS minimum_revenue,
    MAX(budgeted_revenue) AS maximum_revenue,
    AVG(budgeted_revenue) AS average_revenue,
    MIN(budgeted_expense) AS minimum_expense,
    MAX(budgeted_expense) AS maximum_expense,
    AVG(budgeted_expense) AS average_expense
FROM budget;

SELECT
    MIN(cost_to_company) AS minimum_ctc,
    MAX(cost_to_company) AS maximum_ctc,
    AVG(cost_to_company) AS average_ctc
FROM headcount;



-- Realtionships:-

-- Financial Transactions → Customers 
SELECT ft.customer_id
FROM financial_transactions ft
LEFT JOIN customers c
ON ft.customer_id = c.customer_id
WHERE ft.customer_id IS NOT NULL
AND c.customer_id IS NULL;


-- Financial Transactions → Vendors
SELECT ft.vendor_id
FROM financial_transactions ft
LEFT JOIN vendors v
ON ft.vendor_id = v.vendor_id
WHERE ft.vendor_id IS NOT NULL
AND v.vendor_id IS NULL;


-- Financial Transactions → Budget 
SELECT DISTINCT ft.business_unit
FROM financial_transactions ft
LEFT JOIN budget b
ON ft.business_unit = b.business_unit
WHERE b.business_unit IS NULL;


-- Budget → Headcount
SELECT DISTINCT b.business_unit
FROM budget b
LEFT JOIN headcount h
ON b.business_unit = h.business_unit
WHERE h.business_unit IS NULL;


-- Financial Transactions → Headcount
SELECT DISTINCT ft.business_unit
FROM financial_transactions ft
LEFT JOIN headcount h
ON ft.business_unit = h.business_unit
WHERE h.business_unit IS NULL;




-- Analysis 1 - Overall financial performance
SELECT
    SUM(CASE
        WHEN account_type = 'Revenue'
        THEN amount ELSE 0
    END) AS total_revenue,
    SUM(CASE
        WHEN account_type = 'Expense'
        THEN ABS(amount) ELSE 0
    END) AS total_expense,
    SUM(CASE
        WHEN account_type = 'Revenue'
        THEN amount
        WHEN account_type = 'Expense'
        THEN amount
        ELSE 0
    END) AS net_operating_profit
FROM financial_transactions; 





-- Analysis 2 - Business unit performance
SELECT
    business_unit,
    SUM(CASE
        WHEN account_type = 'Revenue'
        THEN amount ELSE 0
    END) AS revenue,
    SUM(CASE
        WHEN account_type = 'Expense'
        THEN ABS(amount) ELSE 0
    END) AS expenses
FROM financial_transactions
GROUP BY business_unit
ORDER BY revenue DESC;






-- Analysis 3 - Monthly financial performance
SELECT
    YEAR(transaction_date) AS year,
    MONTH(transaction_date) AS month,
    SUM(CASE
        WHEN account_type = 'Revenue'
        THEN amount ELSE 0
    END) AS monthly_revenue,
    SUM(CASE
        WHEN account_type = 'Expense'
        THEN ABS(amount) ELSE 0
    END) AS monthly_expense
FROM financial_transactions
GROUP BY
    YEAR(transaction_date),
    MONTH(transaction_date)
ORDER BY year, month;

 





-- Analysis 4 - Budget vs Actual Analysis
 WITH actual_finance AS (
    SELECT
        YEAR(transaction_date) AS year,
        MONTH(transaction_date) AS month,
        business_unit,
        SUM(CASE
            WHEN account_type = 'Revenue'
            THEN amount ELSE 0
        END) AS actual_revenue,
        SUM(CASE
            WHEN account_type = 'Expense'
            THEN ABS(amount) ELSE 0
        END) AS actual_expense
    FROM financial_transactions
    GROUP BY
        YEAR(transaction_date),
        MONTH(transaction_date),
        business_unit
)
SELECT
    b.year,
    b.month,
    b.business_unit,
    b.budgeted_revenue,
    a.actual_revenue,
    a.actual_revenue - b.budgeted_revenue
        AS revenue_variance,
    b.budgeted_expense,
    a.actual_expense,
    a.actual_expense - b.budgeted_expense
        AS expense_variance
FROM budget b
LEFT JOIN actual_finance a
ON b.year = a.year
AND b.month = a.month
AND b.business_unit = a.business_unit;





-- Analysis 5 - Month-over-month revenue growth
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(transaction_date, '%Y-%m')
        AS month,
        SUM(amount) AS revenue
    FROM financial_transactions
    WHERE account_type = 'Revenue'
    GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
),
revenue_comparison AS (
    SELECT
        month,
        revenue,
        LAG(revenue) OVER (
            ORDER BY month
        ) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT
    month,
    revenue,
    previous_month_revenue,
    ROUND(
        (revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0) * 100,
        2
    ) AS growth_percentage
FROM revenue_comparison;







-- Analysis 6 - Rank business units by revenue
 WITH unit_revenue AS (
    SELECT
        business_unit,
        SUM(amount) AS total_revenue

    FROM financial_transactions
    WHERE account_type = 'Revenue'
    GROUP BY business_unit
)
SELECT
    business_unit,
    total_revenue,
    DENSE_RANK() OVER (
        ORDER BY total_revenue DESC
    ) AS revenue_rank
FROM unit_revenue;





-- Analysis 7 - top five customers by revenue
WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(amount) AS total_revenue
    FROM financial_transactions
    WHERE account_type = 'Revenue'
    AND customer_id IS NOT NULL
    GROUP BY customer_id
),
ranked_customers AS (
    SELECT
        customer_id,
        total_revenue,
        DENSE_RANK() OVER (
            ORDER BY total_revenue DESC
        ) AS customer_rank
    FROM customer_revenue
)
SELECT *
FROM ranked_customers
WHERE customer_rank <= 5;





-- Analysis 8- total of monthly revenue 
WITH monthly_revenue AS (
      SELECT
        DATE_FORMAT(transaction_date, '%Y-%m')
        AS month,
        SUM(amount) AS revenue
    FROM financial_transactions
    WHERE account_type = 'Revenue'
    GROUP BY DATE_FORMAT(transaction_date, '%Y-%m')
)
SELECT
    month,
    revenue,
    SUM(revenue) OVER (
        ORDER BY month
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_revenue
FROM monthly_revenue;





-- Analysis 9 - Expense Analysis
SELECT
    category,
    SUM(ABS(amount)) AS total_expense,
    COUNT(*) AS transaction_count,
    AVG(ABS(amount)) AS average_expense
FROM financial_transactions
WHERE account_type = 'Expense'
GROUP BY category
ORDER BY total_expense DESC;






-- Analysis 10 - Workforce Cost Analysis
SELECT
    business_unit,
    COUNT(employee_id) AS total_employees,
    SUM(cost_to_company) AS total_workforce_cost,
    AVG(cost_to_company) AS average_employee_cost
FROM headcount
GROUP BY business_unit
ORDER BY total_workforce_cost DESC;







-- Anlysis 11 - Vendor Analysis
SELECT
    v.vendor_id,
    v.vendor_name,
    v.category,
    v.region,
    COUNT(ft.transaction_id) AS total_transactions,
    SUM(ABS(ft.amount)) AS total_spending
FROM vendors v
JOIN financial_transactions ft
ON v.vendor_id = ft.vendor_id
WHERE ft.account_type = 'Expense'
GROUP BY
    v.vendor_id,
    v.vendor_name,
    v.category,
    v.region
ORDER BY total_spending DESC;




