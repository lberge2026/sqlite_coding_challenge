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
