-- sqlite challenge --
-- tools used: sqlite3 (version 3.40.1) --
-- Validation method: Each query was executed directly against
--   bais_sqlite_lab.db and results were inspected for correctness
--   before submission. Row counts and spot-checks were performed
--   against raw table data to confirm accuracy.
-- ============================================================

-- ============================================================
--Task 1 - Top 5 customers by Total Spend
-- ============================================================

SELECT 
    c.first_name || ' ' || c.last_name AS customer_name,
    ROUND (SUM(oi.quantity * oi.unit_price), 2) AS total_spend
    FROM customers c
    JOIN orders o ON o.customer_id = c.id
    JOIN order_items oi ON oi.order_id = o.id
    GROUP BY c.id
    ORDER BY total_spend DESC
    LIMIT 5;

-- ============================================================
-- TASK 2 — Total Revenue by Product Category (all orders)
-- ============================================================
-- Line total derived at item level: quantity × unit_price.
-- All order statuses are included in this primary version.
-- ============================================================
 
SELECT
    p.category,
    ROUND(SUM(oi.quantity * oi.unit_price), 2) AS revenue
FROM order_items oi
JOIN products p ON p.id = oi.product_id
GROUP BY p.category
ORDER BY revenue DESC;

-- ============================================================
-- TASK 3 — Employees with Salary Above Department Average
-- Approach: self-join employees to itself on department_id so
-- that AVG(e2.salary) produces the average for every member of
-- the same department. HAVING then compares the individual
-- employee salary to that computed average.
-- ============================================================

SELECT
    e.first_name,
    e.last_name,
    d.name                        AS department_name,
    e.salary                      AS employee_salary,
    ROUND(AVG(e2.salary), 2)      AS dept_avg_salary
FROM employees   e
JOIN departments d   ON d.id          = e.department_id
JOIN employees   e2  ON e2.department_id = e.department_id
GROUP BY e.id
HAVING e.salary > dept_avg_salary
ORDER BY d.name ASC, e.salary DESC;

-- ============================================================
-- TASK 4 — Cities with the Most Gold Loyalty Customers
-- ============================================================
 
SELECT
    city,
    COUNT(*) AS gold_customer_count
FROM customers
WHERE loyalty_level = 'Gold'
GROUP BY city
ORDER BY gold_customer_count DESC, city ASC;
 
-- ============================================================
-- TASK 4 (Extension) — Full Loyalty Distribution by City
-- ============================================================
-- Shows Gold / Silver / Bronze counts per city side by side
-- to reveal geographic loyalty patterns.
-- ============================================================
 
SELECT
    city,
    SUM(CASE WHEN loyalty_level = 'Gold'   THEN 1 ELSE 0 END) AS gold,
    SUM(CASE WHEN loyalty_level = 'Silver' THEN 1 ELSE 0 END) AS silver,
    SUM(CASE WHEN loyalty_level = 'Bronze' THEN 1 ELSE 0 END) AS bronze,
    COUNT(*) AS total_customers
FROM customers
GROUP BY city
ORDER BY gold DESC, city ASC;